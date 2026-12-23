"use client";

import { useEffect, useRef, useState } from "react";

import { t, type Locale } from "@/i18n";

/**
 * Hear how loud a hood is, honestly.
 *
 * A web page cannot know how loud a device plays: it can neither read nor set
 * the system volume, and every speaker and headphone renders the same signal
 * at a different sound pressure. So this never claims an absolute level. What
 * it can make true on any device is the GAP between two sounds, because both
 * go through the same volume knob. Every hood plays the SAME sound, offset by
 * the difference between its published noise figure and a reference, so the
 * V929 at 46.5 dB plays exactly 7.5 dB below the V931 at 54 dB wherever it is
 * heard.
 *
 * The reference is normal conversation, 60 dBA, and the second anchor a
 * refrigerator hum, 40 dBA (both from the CDC's "What Noises Cause Hearing
 * Loss?", the most cited public list). The visitor sets their volume once so
 * the reference sounds like someone talking across a table, which puts the
 * whole scale near real-world loudness: approximate, but the best a browser can
 * do without a calibrated microphone, and phone microphones are not that.
 *
 * The sound is synthesised, not recorded: pink noise shaped into a broadband
 * airflow hush. It says how LOUD each model is, not how it sounds — a real
 * hood has its own motor tone — and the page labels it simulated. One sound for
 * every source also keeps the comparison clean: two different spectra at equal
 * dB do not sound equally loud, one spectrum at two levels does. When VATTI has
 * recordings, they replace the buffer below and are still scaled to the
 * published figure, never to the level they were recorded at.
 *
 * The panel is one row per sound, loudest first: tap to play, tap another and
 * the level glides to it without a gap, tap the playing one to stop. The bar is
 * how loud it SOUNDS against conversation, not the raw dB: about +10 dB is
 * heard as twice as loud, so a 50 dB hood draws half the bar of a 60 dB
 * conversation and the gap reads at a glance. The volume step is the
 * conversation row itself; the method sits behind "How this works".
 *
 * Nothing loads or plays until the visitor presses a button (browsers require
 * a gesture before audio, and a page that hums on arrival is hostile).
 */

/** The level that plays at unity gain. Everything else is relative to it. */
const REFERENCE_DB = 60;
const FRIDGE_DB = 40;

export type Source = { id: string; label: string; db: number };

export function NoiseCheck({
  locale,
  models,
}: {
  locale: Locale;
  /** The hood on screen, and the compared hood if there is one. */
  models: Source[];
}) {
  const x = t(locale).visualiser.sound;
  const conversation: Source = { id: "conversation", label: x.conversation, db: REFERENCE_DB };
  const fridge: Source = { id: "fridge", label: x.fridge, db: FRIDGE_DB };
  const audio = useRef<{ ctx: AudioContext; gain: GainNode; src: AudioBufferSourceNode } | null>(null);
  const [playing, setPlaying] = useState<string | null>(null);

  // What is playing follows the model it was started on: switch hoods in the
  // visualiser while the sound runs and the level moves with it.
  const sources = [conversation, ...models, fridge];
  // A hood that leaves the panel (model switched, compare cleared) hands over
  // to the hood on screen in the same render, so the level glides from one to
  // the other instead of dipping to silence for a frame.
  const active = playing && !sources.some((s) => s.id === playing) ? (models[0]?.id ?? null) : playing;
  const current = sources.find((s) => s.id === active);
  const rows = [...sources].sort((a, b) => b.db - a.db);
  const hoods = new Set(models.map((m) => m.id));

  useEffect(() => {
    const a = audio.current;
    if (!a) return;
    const target = current ? level(current.db) : 0;
    a.gain.gain.setTargetAtTime(target, a.ctx.currentTime, 0.06);
  }, [current]);

  useEffect(() => () => void audio.current?.ctx.close(), []);

  function start(id: string) {
    if (!audio.current) {
      const ctx = new AudioContext();
      const gain = ctx.createGain();
      gain.gain.value = 0;
      const src = ctx.createBufferSource();
      src.buffer = airflow(ctx);
      src.loop = true;
      // Shape the hiss into a hood's hush: no sub-bass rumble a phone cannot
      // play anyway, and the top rolled off so it is not a radio between stations.
      const high = new BiquadFilterNode(ctx, { type: "highpass", frequency: 70 });
      const low = new BiquadFilterNode(ctx, { type: "lowpass", frequency: 2200, Q: 0.6 });
      src.connect(high).connect(low).connect(gain).connect(ctx.destination);
      src.start();
      audio.current = { ctx, gain, src };
    }
    void audio.current.ctx.resume();
    setPlaying(id);
  }

  return (
    <section aria-labelledby="noise-check" className="mt-8 rounded-sm border border-line bg-surface p-4 sm:p-6">
      <div className="flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1">
        <h3 id="noise-check" className="text-xl font-semibold tracking-[-0.02em]">
          {x.heading(models.map((m) => m.label))}
        </h3>
        <span className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
          {x.simulated}
        </span>
      </div>
      <p className="mt-1.5 text-sm text-ink-muted">{x.hint}</p>

      <ul className="mt-4 space-y-1.5">
        {rows.map((s) => {
          const on = active === s.id;
          const hood = hoods.has(s.id);
          const ink = hood ? "text-teal" : "text-ink";
          return (
            <li key={s.id}>
              <button
                type="button"
                aria-pressed={on}
                onClick={() => (on ? setPlaying(null) : start(s.id))}
                className={`grid w-full grid-cols-[2.75rem_minmax(0,1fr)] items-center gap-x-3 gap-y-2 rounded-sm border p-2.5 text-left transition-colors lg:grid-cols-[2.75rem_13rem_minmax(0,1fr)_5rem_19rem] lg:gap-x-5 lg:pr-4 ${
                  on ? "border-teal bg-raised" : "border-transparent bg-void/40 hover:bg-raised"
                }`}
              >
                <span
                  aria-hidden
                  className={`row-span-2 grid size-11 place-items-center rounded-full lg:row-span-1 ${
                    on ? "bg-teal text-void" : "bg-line text-ink"
                  }`}
                >
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                    <path d={on ? "M7 7h10v10H7z" : "M8 5v14l11-7z"} />
                  </svg>
                </span>
                <span className="flex items-center gap-2.5">
                  <span className={`font-semibold ${ink}`}>{s.label}</span>
                  {on && <Playing />}
                  <span className={`readout ml-auto text-sm font-semibold lg:hidden ${ink}`}>{s.db} dB</span>
                </span>
                <span aria-hidden className="block h-2 overflow-hidden rounded-full bg-raised lg:h-2.5">
                  <span
                    className={`block h-full rounded-full ${hood ? "bg-teal" : "bg-line-strong"}`}
                    style={{ width: `${Math.round(loudness(s.db) * 100)}%` }}
                  />
                </span>
                <span className={`readout hidden text-right font-semibold lg:block ${ink}`}>{s.db} dB</span>
                <span className="col-start-2 text-[0.8125rem] text-ink-muted lg:col-start-auto lg:text-sm">
                  {s.id === "conversation" ? x.startHere : x.relative(nearest(loudness(s.db)))}
                </span>
              </button>
            </li>
          );
        })}
      </ul>

      <p className="mt-4 text-xs text-ink-muted">{x.tip}</p>
      <details className="mt-1 text-sm">
        <summary className="inline-flex min-h-10 cursor-pointer list-none items-center text-teal underline underline-offset-4 [&::-webkit-details-marker]:hidden">
          {x.how}
        </summary>
        <p className="max-w-[72ch] text-xs leading-relaxed text-ink-muted">{x.note}</p>
      </details>
    </section>
  );
}

/** Three bars moving while a sound plays. Still under reduced motion. */
function Playing() {
  return (
    <span aria-hidden className="inline-flex h-3.5 items-end gap-0.5">
      {[0, -0.3, -0.6].map((d) => (
        <span
          key={d}
          className="block h-full w-[3px] origin-bottom rounded-full bg-teal motion-safe:animate-[noise-eq_0.9s_ease-in-out_infinite]"
          style={{ animationDelay: `${d}s` }}
        />
      ))}
    </span>
  );
}

/** How loud a level sounds against conversation: +10 dB is heard as about twice as loud. */
function loudness(db: number): number {
  return 2 ** ((db - REFERENCE_DB) / 10);
}

/** The plain fraction nearest a loudness ratio, for the sentence beside the bar. */
export type Fraction = "twoThirds" | "half" | "third" | "quarter";
const FRACTIONS: [Fraction, number][] = [
  ["twoThirds", 2 / 3],
  ["half", 1 / 2],
  ["third", 1 / 3],
  ["quarter", 1 / 4],
];
function nearest(r: number): Fraction {
  return FRACTIONS.reduce((best, f) => (Math.abs(f[1] - r) < Math.abs(best[1] - r) ? f : best))[0];
}

/** dB relative to the reference, as a linear gain. 10 dB down is about a third. */
function level(db: number): number {
  return 10 ** ((db - REFERENCE_DB) / 20);
}

/**
 * Eight seconds of pink noise (Paul Kellet's filter), the last quarter-second
 * crossfaded into the first so the loop has no seam to tick on. Normalised to
 * an RMS of about -18 dBFS: room above for the peaks, and the reference plays
 * at a comfortable level before the visitor touches their volume.
 */
function airflow(ctx: AudioContext): AudioBuffer {
  const rate = ctx.sampleRate;
  const n = rate * 8;
  const fade = Math.floor(rate / 4);
  const raw = new Float32Array(n + fade);
  let b0 = 0, b1 = 0, b2 = 0;
  for (let i = 0; i < raw.length; i++) {
    const w = Math.random() * 2 - 1;
    b0 = 0.99765 * b0 + w * 0.099046;
    b1 = 0.963 * b1 + w * 0.2965164;
    b2 = 0.57 * b2 + w * 1.0526913;
    raw[i] = b0 + b1 + b2 + w * 0.1848;
  }
  for (let i = 0; i < fade; i++) {
    const k = i / fade;
    raw[i] = raw[i] * k + raw[n + i] * (1 - k);
  }
  const out = raw.subarray(0, n);
  const rms = Math.sqrt(out.reduce((s, v) => s + v * v, 0) / n);
  const scale = 0.125 / rms;
  const buffer = ctx.createBuffer(1, n, rate);
  const ch = buffer.getChannelData(0);
  for (let i = 0; i < n; i++) ch[i] = out[i] * scale;
  return buffer;
}
