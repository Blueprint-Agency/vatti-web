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
 * Nothing loads or plays until the visitor presses a button (browsers require
 * a gesture before audio, and a page that hums on arrival is hostile).
 */

/** The level that plays at unity gain. Everything else is relative to it. */
const REFERENCE_DB = 60;
const FRIDGE_DB = 40;
/** The scale drawn under the buttons. */
const SCALE = { min: 35, max: 62 };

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
  const anchors: Source[] = [
    { id: "conversation", label: x.conversation, db: REFERENCE_DB },
    { id: "fridge", label: x.fridge, db: FRIDGE_DB },
  ];
  const audio = useRef<{ ctx: AudioContext; gain: GainNode; src: AudioBufferSourceNode } | null>(null);
  const [playing, setPlaying] = useState<string | null>(null);

  // What is playing follows the model it was started on: switch hoods in the
  // visualiser while the sound runs and the level moves with it.
  const sources = [...models, ...anchors];
  // A hood that leaves the panel (model switched, compare cleared) hands over
  // to the hood on screen in the same render, so the level glides from one to
  // the other instead of dipping to silence for a frame.
  const active = playing && !sources.some((s) => s.id === playing) ? (models[0]?.id ?? null) : playing;
  const current = sources.find((s) => s.id === active);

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

  function stop() {
    setPlaying(null);
  }

  const pos = (db: number) => `${((clamp(db) - SCALE.min) / (SCALE.max - SCALE.min)) * 100}%`;

  return (
    <section aria-labelledby="noise-check" className="mt-8 rounded-sm border border-line bg-surface p-5 sm:p-6">
      <div className="flex flex-wrap items-baseline justify-between gap-2">
        <h3 id="noise-check" className="text-base font-semibold">
          {x.heading}
        </h3>
        <span className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
          {x.simulated}
        </span>
      </div>

      <div className="mt-4 flex flex-col gap-3 sm:flex-row sm:items-center">
        <Play active={active === "conversation"} onClick={() => (active === "conversation" ? stop() : start("conversation"))}>
          {x.calibrate}
        </Play>
        <p className="max-w-[60ch] text-sm text-ink-muted">{x.calibrateHint}</p>
      </div>

      <div className="mt-4 flex flex-wrap gap-2">
        {[...models, anchors[1]].map((s) => (
          <Play key={s.id} active={active === s.id} onClick={() => (active === s.id ? stop() : start(s.id))}>
            {s.label}
            <span className="readout text-xs text-ink-muted">{s.db} dB</span>
          </Play>
        ))}
        {active && (
          <button
            type="button"
            onClick={stop}
            className="min-h-11 rounded-sm border border-line-strong px-4 text-sm text-ink hover:bg-raised"
          >
            {x.stop}
          </button>
        )}
      </div>

      {/* Where each sound sits, so the gap is seen as well as heard. */}
      <div role="img" aria-label={x.scaleLabel(sources.map((s) => `${s.label} ${s.db} dB`).join(", "))} className="mt-8 pb-10">
        <div className="relative h-px bg-line-strong">
          {sources.map((s, i) => {
            const hood = i < models.length;
            return (
              <span
                key={s.id}
                className="absolute top-0 -translate-x-1/2"
                style={{ left: pos(s.db) }}
              >
                <span
                  className={`mx-auto block w-px ${hood ? "h-3 -translate-y-1.5 bg-teal" : "h-2 -translate-y-1 bg-ink-muted"} ${
                    active === s.id ? "outline outline-2 outline-teal" : ""
                  }`}
                />
                <span
                  className={`absolute left-1/2 -translate-x-1/2 whitespace-nowrap text-xs ${
                    hood ? "top-3 font-semibold text-teal" : "top-3 text-ink-muted"
                  } ${hood && i === 1 ? "top-7" : ""}`}
                >
                  {hood ? s.label : `${s.label} ${s.db}`}
                </span>
              </span>
            );
          })}
        </div>
      </div>

      <p className="text-xs leading-relaxed text-ink-muted">{x.note}</p>
    </section>
  );
}

function Play({ active, onClick, children }: { active: boolean; onClick: () => void; children: React.ReactNode }) {
  return (
    <button
      type="button"
      aria-pressed={active}
      onClick={onClick}
      className={`inline-flex min-h-11 shrink-0 items-center gap-2 rounded-sm border px-4 text-sm transition-colors ${
        active ? "border-teal bg-raised font-semibold text-ink" : "border-line-strong text-ink hover:bg-raised"
      }`}
    >
      <span aria-hidden className={active ? "text-teal" : "text-ink-muted"}>
        {active ? "■" : "▶"}
      </span>
      {children}
    </button>
  );
}

/** dB relative to the reference, as a linear gain. 10 dB down is about a third. */
function level(db: number): number {
  return 10 ** ((db - REFERENCE_DB) / 20);
}

function clamp(db: number): number {
  return Math.min(SCALE.max, Math.max(SCALE.min, db));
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
