"use client";

import Image from "next/image";
import Link from "next/link";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";

import { t, type Locale } from "@/i18n";
import type { Finish, Model, Shot, VisualiserData } from "@/lib/queries/visualiser";
import { whatsappLink } from "@/lib/site";

import { NoiseCheck } from "./NoiseCheck";

/**
 * One kitchen, every hood. The renders are the same scene with only the hood
 * changed, pixel for pixel, which is what makes two things here work: the
 * crossfade reads as the hood changing rather than the page reloading, and the
 * compare divider can lay one render over another with no seam.
 *
 * Selection lives in the URL (?k=&v=&m=&f=&c=), so a dealer can send the exact
 * view to a customer, the WhatsApp message carries it to the sales team, and a
 * product page can link straight to its own model. The static HTML renders the
 * default view, so the page works and is crawlable before this hydrates.
 *
 * Not every combination exists (Warm Beige has no side view yet). A control
 * for a missing render is disabled with a reason, and choosing a model that
 * lacks the current view moves to the nearest view it has and says so, rather
 * than showing a hole.
 */

type State = { kitchen: string; angle: string; model: string; finish: string; compare: string | null };

const SIZES = "(min-width: 1152px) 1088px, 100vw";

export function KitchenVisualiser({
  locale,
  data,
  origin,
  path,
}: {
  locale: Locale;
  data: VisualiserData;
  /** https://vattimalaysia.com, for the link the WhatsApp message carries. */
  origin: string;
  /** This edition's path, '/kitchen-visualiser/'. */
  path: string;
}) {
  const x = t(locale).visualiser;
  const { kitchens, angles, models } = data;
  const initial: State = {
    kitchen: kitchens[0].slug,
    angle: angles[0].slug,
    model: models[0].id,
    finish: models[0].finishes[0].id,
    compare: null,
  };
  const [state, setState] = useState<State>(initial);
  const [notice, setNotice] = useState("");

  const model = models.find((m) => m.id === state.model) ?? models[0];
  const finish = model.finishes.find((f) => f.id === state.finish) ?? model.finishes[0];
  const key = `${state.kitchen}/${state.angle}`;
  const shot = finish.shots[key] ?? Object.values(finish.shots)[0];
  const kitchenName = (slug: string) => kitchens.find((k) => k.slug === slug)?.name ?? slug;
  const angleName = (slug: string) => angles.find((a) => a.slug === slug)?.name ?? slug;

  const other = state.compare ? models.find((m) => m.id === state.compare) : undefined;
  const otherShot = other ? firstFinishWith(other, key)?.shots[key] : undefined;

  /**
   * Move to `next`, keeping the kitchen and view if the chosen render has them,
   * else the same kitchen at another view, else any kitchen. Says what moved.
   */
  const go = useCallback(
    (next: Partial<State>) => {
      setState((prev) => {
        const s = { ...prev, ...next };
        const m = models.find((mm) => mm.id === s.model) ?? models[0];
        const f = m.finishes.find((ff) => ff.id === s.finish) ?? m.finishes[0];
        s.finish = f.id;
        let msg = "";
        if (!f.shots[`${s.kitchen}/${s.angle}`]) {
          const sameKitchen = angles.find((a) => f.shots[`${s.kitchen}/${a.slug}`]);
          if (sameKitchen) {
            msg = x.fallbackAngle(m.code, angleName(s.angle), sameKitchen.name);
            s.angle = sameKitchen.slug;
          } else {
            const [k, a] = Object.keys(f.shots)[0].split("/");
            msg = x.fallbackKitchen(m.code, kitchenName(s.kitchen), kitchenName(k));
            s.kitchen = k;
            s.angle = a;
          }
        }
        if (s.compare === s.model) s.compare = null;
        setNotice(msg);
        return s;
      });
    },
    [models, angles, kitchens, locale]
  );

  // Read the share link once, after hydration. Not useSearchParams: that would
  // make the whole page client-rendered, and its static HTML is the point.
  useEffect(() => {
    const q = new URLSearchParams(window.location.search);
    const m = models.find((mm) => mm.id === q.get("m"));
    if (!q.size) return;
    go({
      kitchen: kitchens.some((k) => k.slug === q.get("k")) ? q.get("k")! : initial.kitchen,
      angle: angles.some((a) => a.slug === q.get("v")) ? q.get("v")! : initial.angle,
      model: m?.id ?? initial.model,
      finish: m?.finishes.find((f) => f.id === q.get("f"))?.id ?? m?.finishes[0].id ?? initial.finish,
      compare: models.some((mm) => mm.id === q.get("c")) ? q.get("c") : null,
    });
  }, []);

  const query = useMemo(() => {
    const q = new URLSearchParams({ k: state.kitchen, v: state.angle, m: model.id });
    if (model.finishes.length > 1) q.set("f", finish.id);
    if (other) q.set("c", other.id);
    return `?${q}`;
  }, [state.kitchen, state.angle, model, finish, other]);

  const mounted = useRef(false);
  useEffect(() => {
    if (!mounted.current) {
      mounted.current = true;
      return;
    }
    window.history.replaceState(null, "", `${path}${query}`);
  }, [path, query]);

  const shareUrl = `${origin}${path}${query}`;
  const [copied, setCopied] = useState(false);
  async function share() {
    try {
      if (navigator.share) await navigator.share({ url: shareUrl, title: document.title });
      else {
        await navigator.clipboard.writeText(shareUrl);
        setCopied(true);
        setTimeout(() => setCopied(false), 2000);
      }
    } catch {
      // The visitor closed the share sheet; nothing to report.
    }
  }

  // Exhibition mode: the stage alone, full screen, arrows to walk the range.
  const stage = useRef<HTMLDivElement>(null);
  const [full, setFull] = useState(false);
  useEffect(() => {
    const on = () => setFull(document.fullscreenElement === stage.current);
    document.addEventListener("fullscreenchange", on);
    return () => document.removeEventListener("fullscreenchange", on);
  }, []);
  function toggleFull() {
    if (document.fullscreenElement) void document.exitFullscreen();
    else void stage.current?.requestFullscreen?.();
  }

  const step = (dir: 1 | -1) => {
    const i = models.findIndex((m) => m.id === model.id);
    const next = models[(i + dir + models.length) % models.length];
    go({ model: next.id, finish: next.finishes[0].id });
  };

  // Warm the next picture on intent: hovering or focusing a model card loads
  // its render at the stage's size into the browser cache, so the click swaps
  // instantly. Costs nothing for a visitor who never reaches for a card.
  const [warm, setWarm] = useState<string[]>([]);
  const prefetch = (m: Model) => {
    const s = firstFinishWith(m, key)?.shots[key];
    if (s && !warm.includes(s.url)) setWarm((w) => [...w.slice(-5), s.url]);
  };

  const [split, setSplit] = useState(50);
  const alt = x.alt(model.name, finish.label, kitchenName(state.kitchen), angleName(state.angle));
  const fitHref = `${model.href}#dimensions`;

  return (
    <div>
      {/* ---- stage ---- */}
      <div
        ref={stage}
        className={`relative overflow-hidden bg-black ${full ? "flex items-center" : "rounded-sm border border-line"}`}
        onKeyDown={(e) => {
          if (!full || other) return;
          if (e.key === "ArrowRight") step(1);
          if (e.key === "ArrowLeft") step(-1);
        }}
        tabIndex={full ? 0 : -1}
      >
        <div className="relative aspect-[2688/1520] w-full">
          {/* isolate: the two crossfade layers order themselves with z-index,
              which must not lift them over the overlays painted after them. */}
          <div className="absolute inset-0 isolate">
            <Crossfade shot={shot} alt={alt} />
          </div>
          {other && otherShot && (
            <>
              {/* The second hood fills the right of the divider. Same scene,
                  so clipping one render over the other leaves no seam. */}
              <div className="absolute inset-0" style={{ clipPath: `inset(0 0 0 ${split}%)` }}>
                <Image
                  src={otherShot.url}
                  alt={x.alt(other.name, null, kitchenName(state.kitchen), angleName(state.angle))}
                  fill
                  sizes={SIZES}
                  className="object-cover"
                />
              </div>
              <div
                aria-hidden
                className="pointer-events-none absolute inset-y-0 w-0.5 bg-white shadow-[0_0_0_1px_rgb(0_0_0/0.25)]"
                style={{ left: `${split}%` }}
              >
                <span className="absolute left-1/2 top-1/2 grid size-9 -translate-x-1/2 -translate-y-1/2 place-items-center rounded-full bg-white text-sm font-semibold text-black shadow">
                  ⇆
                </span>
              </div>
              <Tag side="left">{model.code}</Tag>
              <Tag side="right">{other.code}</Tag>
              <input
                type="range"
                min={0}
                max={100}
                step={1}
                value={split}
                onChange={(e) => setSplit(Number(e.target.value))}
                aria-label={x.divider(model.code, other.code)}
                className="absolute inset-0 h-full w-full cursor-ew-resize opacity-0"
              />
            </>
          )}
        </div>

        {!other && (
          <>
            <StageButton side="left" label={x.prev} onClick={() => step(-1)}>
              ‹
            </StageButton>
            <StageButton side="right" label={x.next} onClick={() => step(1)}>
              ›
            </StageButton>
          </>
        )}

        <button
          type="button"
          onClick={toggleFull}
          className="glass absolute bottom-3 right-3 rounded-sm px-3 py-1.5 text-xs font-medium text-ink"
        >
          {full ? x.exitFullscreen : x.fullscreen}
        </button>
        {full && (
          <p className="glass absolute bottom-3 left-3 rounded-sm px-3 py-1.5 text-sm text-ink">
            <span className="font-semibold">{model.code}</span>
            {finish.label && <span className="text-ink-muted"> · {finish.label}</span>}
            <span className="text-ink-muted"> · {kitchenName(state.kitchen)}</span>
          </p>
        )}

        {/* Intent prefetch: same `sizes`, so the browser picks the same
            candidate the stage will ask for. */}
        <div aria-hidden className="pointer-events-none absolute left-0 top-0 h-px w-px overflow-hidden opacity-0">
          {warm.map((url) => (
            <Image key={url} src={url} alt="" width={2688} height={1520} sizes={SIZES} loading="eager" />
          ))}
        </div>
      </div>

      <p aria-live="polite" className="min-h-6 pt-2 text-sm text-ink-muted">
        {notice}
      </p>

      {/* ---- kitchen, view, compare, share ---- */}
      <div className="flex flex-wrap items-end gap-x-8 gap-y-5">
        <Group label={x.kitchen}>
          {kitchens.map((k) => {
            const has = Object.keys(finish.shots).some((s) => s.startsWith(`${k.slug}/`));
            return (
              <Chip
                key={k.slug}
                active={state.kitchen === k.slug}
                disabled={!has}
                title={has ? undefined : x.notRendered}
                onClick={() => go({ kitchen: k.slug })}
              >
                <span
                  aria-hidden
                  className="size-4 shrink-0 rounded-full border border-line-strong"
                  style={{ background: `linear-gradient(${k.upper} 50%, ${k.lower} 50%)` }}
                />
                {k.name}
              </Chip>
            );
          })}
        </Group>

        <Group label={x.view}>
          {angles.map((a) => {
            const has = Boolean(finish.shots[`${state.kitchen}/${a.slug}`]);
            return (
              <Chip
                key={a.slug}
                active={state.angle === a.slug}
                disabled={!has}
                title={has ? undefined : x.notRendered}
                onClick={() => go({ angle: a.slug })}
              >
                {a.name}
              </Chip>
            );
          })}
        </Group>

        {model.finishes.length > 1 && (
          <Group label={x.finish}>
            {model.finishes.map((f) => (
              <Chip
                key={f.id}
                active={finish.id === f.id}
                disabled={!f.shots[key]}
                title={f.shots[key] ? undefined : x.notRendered}
                onClick={() => go({ finish: f.id })}
              >
                {f.label}
              </Chip>
            ))}
          </Group>
        )}

        <div className="flex flex-wrap items-end gap-3 sm:ml-auto">
          <label className="flex flex-col gap-2">
            <span className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
              {x.compareWith}
            </span>
            <select
              value={other?.id ?? ""}
              onChange={(e) => go({ compare: e.target.value || null })}
              className="min-h-11 rounded-sm border border-line-strong bg-surface px-3 text-sm text-ink"
            >
              <option value="">—</option>
              {models
                .filter((m) => m.id !== model.id)
                .map((m) => (
                  <option key={m.id} value={m.id} disabled={!firstFinishWith(m, key)}>
                    {m.code}
                    {firstFinishWith(m, key) ? "" : ` (${x.notRendered})`}
                  </option>
                ))}
            </select>
          </label>
          {other && (
            <button
              type="button"
              onClick={() => go({ compare: null })}
              className="min-h-11 rounded-sm border border-line-strong px-4 text-sm text-ink hover:bg-raised"
            >
              {x.compareOff}
            </button>
          )}
          <button
            type="button"
            onClick={share}
            className="min-h-11 rounded-sm border border-line-strong px-4 text-sm text-ink hover:bg-raised"
          >
            {copied ? x.copied : x.share}
          </button>
        </div>
      </div>

      {/* ---- model strip ---- */}
      {/* min-w-0: a fieldset defaults to min-width: min-content, which lets the
          scrolling strip widen the whole page on a phone. */}
      <fieldset className="mt-8 min-w-0">
        <legend className="mb-3 text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
          {x.model}
        </legend>
        <ul className="-mx-5 flex snap-x gap-2 overflow-x-auto px-5 pb-2 sm:mx-0 sm:grid sm:grid-cols-[repeat(auto-fill,minmax(7.5rem,1fr))] sm:overflow-visible sm:px-0">
          {models.map((m) => {
            const active = m.id === model.id;
            const compared = m.id === other?.id;
            return (
              <li key={m.id} className="w-28 shrink-0 snap-start sm:w-auto">
                <button
                  type="button"
                  aria-pressed={active}
                  onClick={() => go({ model: m.id, finish: m.finishes[0].id })}
                  onPointerEnter={() => prefetch(m)}
                  onFocus={() => prefetch(m)}
                  className={`relative flex w-full flex-col items-center gap-1.5 rounded-sm border p-2 text-center transition-colors ${
                    active ? "border-teal bg-raised" : "border-line hover:border-line-strong hover:bg-surface"
                  }`}
                >
                  <span className="relative block aspect-[4/3] w-full rounded-[2px] bg-white">
                    {m.thumb && (
                      <Image src={m.thumb.url} alt="" fill sizes="120px" className="object-contain p-1" />
                    )}
                  </span>
                  <span className={`text-sm font-semibold ${active ? "text-teal" : "text-ink"}`}>{m.code}</span>
                  {compared && (
                    <span className="absolute right-1 top-1 rounded-[2px] bg-ink px-1 text-[0.625rem] font-semibold text-void">
                      ⇆
                    </span>
                  )}
                </button>
              </li>
            );
          })}
        </ul>
      </fieldset>

      {/* ---- the chosen model ---- */}
      <div className="mt-10 grid gap-8 border-t border-line pt-8 md:grid-cols-[1fr_auto] md:items-end">
        <div>
          <h2 className="text-2xl font-semibold tracking-[-0.025em] sm:text-3xl">{model.name}</h2>
          {model.bestFor && (
            <p className="mt-2 text-ink-muted">
              {x.bestFor}: {model.bestFor}
            </p>
          )}
          {model.facets.length > 0 && (
            <dl className="mt-6 flex flex-wrap gap-x-10 gap-y-4">
              {model.facets.map((f) => (
                <div key={f.facet}>
                  <dt className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
                    {f.label}
                  </dt>
                  <dd className="mt-1 flex items-baseline gap-1.5">
                    <span className="readout text-2xl font-semibold leading-none text-teal">
                      {Number.isInteger(f.value) ? f.value.toLocaleString("en-MY") : f.value}
                    </span>
                    <span className="readout text-sm text-ink-muted">{f.unit}</span>
                  </dd>
                </div>
              ))}
            </dl>
          )}
        </div>
        <div className="flex flex-wrap gap-3">
          <Link
            href={model.href}
            className="inline-flex min-h-11 items-center rounded-sm border border-line-strong px-5 text-sm font-medium text-ink hover:bg-raised"
          >
            {x.viewProduct(model.code)}
          </Link>
          {model.fits && (
            <Link
              href={fitHref}
              className="inline-flex min-h-11 items-center rounded-sm border border-line-strong px-5 text-sm font-medium text-ink hover:bg-raised"
            >
              {x.checkFit}
            </Link>
          )}
          <a
            href={whatsappLink(x.whatsappMessage(model.code, finish.label, kitchenName(state.kitchen), shareUrl))}
            target="_blank"
            rel="noopener"
            className="inline-flex min-h-11 items-center rounded-sm bg-teal px-5 text-sm font-semibold text-void hover:opacity-90"
          >
            {x.whatsapp(model.code)}
          </a>
        </div>
      </div>

      {/* Hear the hood: the model on screen, and the compared one beside it. */}
      {model.noise !== null && (
        <NoiseCheck
          locale={locale}
          models={[model, other]
            .filter((m): m is Model => !!m && m.noise !== null)
            .map((m) => ({ id: m.id, label: m.code, db: m.noise! }))}
        />
      )}
    </div>
  );
}

function firstFinishWith(m: Model, key: string): Finish | undefined {
  return m.finishes.find((f) => f.shots[key]);
}

/**
 * The previous render stays underneath until the next one has loaded, then the
 * next fades in over it. Never a blank frame between two hoods. The first
 * render is the LCP image: priority, no fade.
 *
 * Opacity is derived from which render has finished loading, not set in an
 * effect, so a new picture is never painted opaque for a frame before its fade.
 * Layers are keyed by URL so the outgoing picture keeps its element (and its
 * decoded bitmap) as it moves underneath.
 */
function Crossfade({ shot, alt }: { shot: Shot; alt: string }) {
  const [ready, setReady] = useState<Shot>(shot);
  const [leaving, setLeaving] = useState<Shot | null>(null);
  const first = useRef(true);
  const pending = ready.url !== shot.url;
  const below = pending ? ready : leaving;
  const layers = [below, shot].filter((l, i, all): l is Shot => !!l && all.findIndex((o) => o?.url === l.url) === i);

  return (
    <>
      {layers.map((l) => {
        const top = l.url === shot.url;
        return (
          <Image
            key={l.url}
            src={l.url}
            alt={top ? alt : ""}
            aria-hidden={top ? undefined : true}
            fill
            sizes={SIZES}
            priority={first.current && top}
            onLoad={() => {
              if (!top || l.url === ready.url) return;
              first.current = false;
              setLeaving(ready);
              setReady(l);
              setTimeout(() => setLeaving((cur) => (cur?.url === ready.url ? null : cur)), 320);
            }}
            className={`object-cover transition-opacity duration-300 ease-[var(--ease-out-quart)] motion-reduce:transition-none ${
              top ? (pending ? "z-[1] opacity-0" : "z-[1] opacity-100") : "z-0"
            }`}
          />
        );
      })}
    </>
  );
}

function Group({ label, children }: { label: string; children: React.ReactNode }) {
  return (
    <div role="group" aria-label={label} className="flex flex-col gap-2">
      <span aria-hidden className="text-[0.6875rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
        {label}
      </span>
      <div className="flex flex-wrap gap-2">{children}</div>
    </div>
  );
}

function Chip({
  active,
  disabled,
  title,
  onClick,
  children,
}: {
  active: boolean;
  disabled?: boolean;
  title?: string;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      aria-pressed={active}
      disabled={disabled}
      title={title}
      onClick={onClick}
      className={`inline-flex min-h-11 items-center gap-2 rounded-sm border px-4 text-sm transition-colors disabled:cursor-not-allowed disabled:opacity-40 ${
        active ? "border-teal bg-raised font-semibold text-ink" : "border-line-strong text-ink hover:bg-raised"
      }`}
    >
      {children}
    </button>
  );
}

function StageButton({
  side,
  label,
  onClick,
  children,
}: {
  side: "left" | "right";
  label: string;
  onClick: () => void;
  children: React.ReactNode;
}) {
  return (
    <button
      type="button"
      aria-label={label}
      onClick={onClick}
      className={`glass absolute top-1/2 grid size-11 -translate-y-1/2 place-items-center rounded-full text-2xl leading-none text-ink ${
        side === "left" ? "left-3" : "right-3"
      }`}
    >
      {children}
    </button>
  );
}

function Tag({ side, children }: { side: "left" | "right"; children: React.ReactNode }) {
  return (
    <span
      className={`glass pointer-events-none absolute top-3 rounded-sm px-2.5 py-1 text-sm font-semibold text-ink ${
        side === "left" ? "left-3" : "right-3"
      }`}
    >
      {children}
    </span>
  );
}
