"use client";

import Image from "next/image";
import Link from "next/link";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";

import { t, type Locale } from "@/i18n";
import type { Finish, Model, Shot, VisualiserData } from "@/lib/queries/visualiser";
import { whatsappLink } from "@/lib/site";

import { CtaBar } from "./CtaBar";
import { NoiseCheck } from "./NoiseCheck";

/**
 * One kitchen, every hood, from above every hob, and at the oven column every
 * combi oven. The renders are the same scene with only the appliance changed,
 * pixel for pixel, which is what makes two things here work: the crossfade
 * reads as the appliance changing rather than the page reloading, and the
 * compare divider can lay one render over another with no seam.
 *
 * Each view shows one category (the front and side views hoods, the hob view
 * hobs, the three oven views ovens). The product picker chooses the category,
 * and the views and the model list are that category's. Changing it brings
 * its list, opened on the model last chosen there; the kitchen stays. Compare
 * and the arrows stay within the list.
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

/** The stage beside the rail from lg; full width below. */
const SIZES = "(min-width: 1408px) 968px, (min-width: 1024px) calc(100vw - 25rem), 100vw";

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
  /** Category -> the model and finish last on screen there, for coming back. */
  const last = useRef<Record<string, { model: string; finish: string }>>({});
  const categoryOf = (angle: string) => angles.find((a) => a.slug === angle)?.category;

  const model = models.find((m) => m.id === state.model) ?? models[0];
  const rail = models.filter((m) => m.category === model.category);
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
        // A view of another category brings that category's model: the one
        // last chosen there, else its first with a render in this kitchen.
        // (A link naming both a view and a model keeps the model instead, and
        // the view falls back below.)
        const want = categoryOf(s.angle);
        const was = models.find((mm) => mm.id === prev.model);
        if (next.angle && !next.model && was && want && was.category !== want) {
          last.current[was.category] = { model: prev.model, finish: prev.finish };
          const back = last.current[want];
          const there = models.filter((mm) => mm.category === want);
          const pickM =
            there.find((mm) => mm.id === back?.model) ??
            there.find((mm) => firstFinishWith(mm, `${s.kitchen}/${s.angle}`)) ??
            there[0];
          if (pickM) {
            s.model = pickM.id;
            s.finish = back?.model === pickM.id ? back.finish : pickM.finishes[0].id;
          }
        }
        const m = models.find((mm) => mm.id === s.model) ?? models[0];
        const f = m.finishes.find((ff) => ff.id === s.finish) ?? m.finishes[0];
        s.finish = f.id;
        let msg = "";
        if (!f.shots[`${s.kitchen}/${s.angle}`]) {
          const sameKitchen = angles.find((a) => f.shots[`${s.kitchen}/${a.slug}`]);
          if (sameKitchen) {
            // "No front view yet" is for a hood missing one; a hob never has
            // one, so a link pairing it with a hood view just moves.
            if (categoryOf(s.angle) === m.category) msg = x.fallbackAngle(m.code, angleName(s.angle), sameKitchen.name);
            s.angle = sameKitchen.slug;
          } else {
            const [k, a] = Object.keys(f.shots)[0].split("/");
            msg = x.fallbackKitchen(m.code, kitchenName(s.kitchen), kitchenName(k));
            s.kitchen = k;
            s.angle = a;
          }
        }
        if (s.compare === s.model || models.find((mm) => mm.id === s.compare)?.category !== m.category) s.compare = null;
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
    const i = rail.findIndex((m) => m.id === model.id);
    const next = rail[(i + dir + rail.length) % rail.length];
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
  const whatsappHref = whatsappLink(x.whatsappMessage(model.code, finish.label, kitchenName(state.kitchen), shareUrl));
  const pick = (m: Model) => go({ model: m.id, finish: m.finishes[0].id });

  // The product picker chooses a category; the views are that category's own,
  // each needing this model's render in this kitchen. A category is offered
  // where any of its models has a render in this kitchen, and opens on its
  // first view that has one.
  const views = angles
    .filter((a) => a.category === model.category)
    .map((a) => ({ a, has: Boolean(finish.shots[`${state.kitchen}/${a.slug}`]) }));
  const products = [...new Set(angles.map((a) => a.category))].map((c) => {
    const there = angles.filter((a) => a.category === c);
    const open = there.find((a) => models.some((m) => m.category === c && firstFinishWith(m, `${state.kitchen}/${a.slug}`)));
    return { category: c, angle: open?.slug ?? there[0].slug, has: Boolean(open) };
  });
  const listName = x.model[model.category];

  return (
    <div>
      {/* Two layouts from one DOM. Phone: the model strip sits directly under
          the picture, so a thumb never leaves the result to change it. From
          lg: the hood list is a rail beside the picture and scrolls on its
          own; the picture never moves. Either way, choosing a hood and seeing
          it happen share one screen. */}
      <div className="lg:grid lg:grid-cols-[minmax(0,1fr)_18rem] lg:gap-6 xl:grid-cols-[minmax(0,1fr)_22rem]">
        <div className="min-w-0">
          {/* ---- stage ---- */}
          <div
            ref={stage}
            className={`relative overflow-hidden bg-black ${full ? "flex items-center" : "-mx-5 sm:mx-0 sm:rounded-sm sm:border sm:border-line"}`}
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
                <StageButton side="left" label={x.prev[model.category]} onClick={() => step(-1)}>
                  ‹
                </StageButton>
                <StageButton side="right" label={x.next[model.category]} onClick={() => step(1)}>
                  ›
                </StageButton>
              </>
            )}

            {/* The view, on the picture on a phone, where a row of its own
                would push the model strip away from the picture. */}
            {!other && !full && views.length > 1 && (
              <div role="group" aria-label={x.view} className="glass absolute right-2 top-2 flex rounded-sm p-0.5 lg:hidden">
                {views.map(({ a, has }) => (
                  <button
                    key={a.slug}
                    type="button"
                    aria-pressed={state.angle === a.slug}
                    disabled={!has}
                    title={has ? undefined : x.notRendered}
                    onClick={() => go({ angle: a.slug })}
                    className={`min-h-9 rounded-[2px] px-3 text-[0.8125rem] text-ink disabled:opacity-40 ${
                      state.angle === a.slug ? "bg-raised font-semibold" : ""
                    }`}
                  >
                    {a.name}
                  </button>
                ))}
              </div>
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

          {/* ---- model strip, phone: straight under the picture ---- */}
          <fieldset className="-mx-5 min-w-0 border-b border-line bg-surface sm:mx-0 lg:hidden">
            <legend className="sr-only">{listName}</legend>
            {/* min-w-0 on the fieldset: it defaults to min-width: min-content,
                which lets the scrolling strip widen the whole page. */}
            <ul className="flex snap-x gap-2 overflow-x-auto px-5 py-2.5 sm:px-3">
              {rail.map((m) => (
                <li key={m.id} className="w-20 shrink-0 snap-start">
                  <ModelTile
                    model={m}
                    active={m.id === model.id}
                    compared={m.id === other?.id}
                    onPick={() => pick(m)}
                    onWarm={() => prefetch(m)}
                  />
                </li>
              ))}
            </ul>
          </fieldset>

          <p aria-live="polite" className="min-h-6 pt-2 text-sm text-ink-muted">
            {notice}
          </p>

          {/* ---- the chosen model, phone ---- */}
          <div className="lg:hidden">
            <h2 className="text-xl font-semibold leading-tight tracking-[-0.02em]">{model.name}</h2>
            {model.facets.length > 0 && (
              <p className="readout mt-1.5 text-sm text-ink-muted">
                {model.facets.map((f, i) => (
                  <span key={f.facet}>
                    {i > 0 && " · "}
                    <span className="font-semibold text-teal">{fmt(f.value)}</span> {unitOf(f)}
                  </span>
                ))}
              </p>
            )}
            <div className="mt-4 flex flex-wrap gap-2">
              <Link
                href={model.href}
                className="inline-flex min-h-11 items-center rounded-sm border border-line-strong px-4 text-sm font-medium text-ink hover:bg-raised"
              >
                {x.viewProduct(model.code)}
              </Link>
              {model.fits && (
                <Link
                  href={fitHref}
                  className="inline-flex min-h-11 items-center rounded-sm border border-line-strong px-4 text-sm font-medium text-ink hover:bg-raised"
                >
                  {x.checkFit}
                </Link>
              )}
            </div>
          </div>

          {/* ---- kitchen, view, finish, compare, share ---- */}
          <div className="mt-6 flex flex-wrap items-end gap-x-6 gap-y-5 lg:mt-0">
            <Group label={x.product}>
              {products.map((p) => (
                <Chip
                  key={p.category}
                  active={model.category === p.category}
                  disabled={!p.has}
                  title={p.has ? undefined : x.notRendered}
                  onClick={() => model.category !== p.category && go({ angle: p.angle })}
                >
                  {x.model[p.category]}
                </Chip>
              ))}
            </Group>

            <Group label={x.kitchen}>
              {kitchens.map((k) => {
                const has = Object.keys(finish.shots).some((s) => s.startsWith(`${k.slug}/`));
                const active = state.kitchen === k.slug;
                return (
                  <Chip
                    key={k.slug}
                    active={active}
                    disabled={!has}
                    title={has ? k.name : x.notRendered}
                    onClick={() => go({ kitchen: k.slug })}
                  >
                    <span
                      aria-hidden
                      className="size-4 shrink-0 rounded-full border border-line-strong"
                      style={{ background: `linear-gradient(${k.upper} 50%, ${k.lower} 50%)` }}
                    />
                    {/* Below 1400px only the chosen kitchen is named, so the
                        whole row fits beside the rail (and on one phone row);
                        the others keep their name for a reader and a tooltip. */}
                    <span className={active ? undefined : "sr-only min-[1400px]:not-sr-only"}>{k.name}</span>
                  </Chip>
                );
              })}
            </Group>

            <div className={views.length > 1 ? "hidden lg:block" : "hidden"}>
              <Group label={x.view}>
                {views.map(({ a, has }) => (
                  <Chip
                    key={a.slug}
                    active={state.angle === a.slug}
                    disabled={!has}
                    title={has ? undefined : x.notRendered}
                    onClick={() => go({ angle: a.slug })}
                  >
                    {a.name}
                  </Chip>
                ))}
              </Group>
            </div>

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
                  {rail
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
        </div>

        {/* ---- model rail, desktop ---- */}
        {/* The rail takes the left column's height and scrolls inside it: the
            absolute inner box keeps a 13-row list from stretching the row. */}
        <aside className="relative hidden lg:block">
          <div className="absolute inset-0 flex flex-col rounded-sm border border-line bg-surface">
            <div role="group" aria-label={listName} className="flex min-h-0 flex-1 flex-col">
              <p
                aria-hidden
                className="flex items-baseline justify-between border-b border-line px-4 pb-2.5 pt-3.5 text-[0.9375rem] font-semibold"
              >
                {listName}
                <span className="text-xs font-normal text-ink-muted">
                  {rail[0].facets
                    .filter((f) => RAIL_FACETS.includes(f.facet))
                    .map((f) => f.label)
                    .join(" · ")}
                </span>
              </p>
              <ul className="min-h-0 flex-1 [scrollbar-color:var(--color-line-strong)_transparent] [scrollbar-width:thin] space-y-0.5 overflow-y-auto overscroll-contain p-1.5">
                {rail.map((m) => {
                  const active = m.id === model.id;
                  return (
                    <li key={m.id}>
                      <button
                        type="button"
                        aria-pressed={active}
                        onClick={() => pick(m)}
                        onPointerEnter={() => prefetch(m)}
                        onFocus={() => prefetch(m)}
                        className={`relative grid w-full grid-cols-[4rem_1fr_auto] items-center gap-3 rounded-sm border py-1.5 pl-1.5 pr-2.5 text-left transition-colors ${
                          active ? "border-teal bg-raised" : "border-transparent hover:bg-raised"
                        }`}
                      >
                        <span className="relative block h-11 w-16 rounded-[2px] bg-white">
                          {m.thumb && (
                            <Image src={m.thumb.url} alt="" fill sizes="64px" className="object-contain p-[3px]" />
                          )}
                        </span>
                        <span className={`text-[0.9375rem] font-semibold ${active ? "text-teal" : "text-ink"}`}>
                          {m.code}
                          {m.id === other?.id && <span className="ml-1.5 text-xs text-ink-muted">⇆</span>}
                        </span>
                        <span className="readout text-right text-xs leading-snug text-ink-muted">
                          {m.facets
                            .filter((f) => RAIL_FACETS.includes(f.facet))
                            .map((f) => (
                              <span key={f.facet} className="block">
                                {fmt(f.value)} {unitOf(f)}
                              </span>
                            ))}
                        </span>
                      </button>
                    </li>
                  );
                })}
              </ul>
            </div>
            <div className="space-y-3 border-t border-line px-4 pb-4 pt-3.5">
              <div>
                <h2 className="font-semibold leading-snug">{model.name}</h2>
                {model.bestFor && (
                  <p className="mt-1 text-[0.8125rem] text-ink-muted">
                    {x.bestFor}: {model.bestFor}
                  </p>
                )}
              </div>
              {model.facets.length > 0 && (
                <dl className="flex flex-wrap gap-x-6 gap-y-2">
                  {model.facets.map((f) => (
                    <div key={f.facet}>
                      <dt className="text-[0.625rem] font-semibold uppercase tracking-[0.14em] text-ink-muted">
                        {f.label}
                      </dt>
                      <dd className="mt-0.5 flex items-baseline gap-1">
                        <span className="readout text-lg font-semibold leading-none text-teal">{fmt(f.value)}</span>
                        <span className="readout text-xs text-ink-muted">{f.unit}</span>
                      </dd>
                    </div>
                  ))}
                </dl>
              )}
              <div className="flex flex-col gap-2 xl:flex-row">
                <Link
                  href={model.href}
                  className="inline-flex min-h-11 flex-1 items-center justify-center rounded-sm border border-line-strong px-3 text-sm font-medium text-ink hover:bg-raised"
                >
                  {x.viewProduct(model.code)}
                </Link>
                <a
                  href={whatsappHref}
                  target="_blank"
                  rel="noopener"
                  className="inline-flex min-h-11 flex-[1.3] items-center justify-center rounded-sm bg-teal px-3 text-sm font-semibold text-void hover:opacity-90"
                >
                  {x.whatsapp(model.code)}
                </a>
              </div>
              {model.fits && (
                <Link href={fitHref} className="block text-sm text-teal underline-offset-4 hover:underline">
                  {x.checkFit}
                </Link>
              )}
            </div>
          </div>
        </aside>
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

      {/* The phone's sales line names the hood on screen and carries this
          exact view, rather than the site-wide "Let us help you now". */}
      <CtaBar href={whatsappHref} label={x.whatsapp(model.code)} />
    </div>
  );
}

/** The facets a rail row has room for: a hood's, a hob's or an oven's. */
const RAIL_FACETS = ["airflow", "noise", "power", "burners", "capacity", "functions"];

/** A count has no unit; where the facet's name is not printed beside it, say what it counts. */
function unitOf(f: { unit: string; label: string }): string {
  return f.unit || f.label.toLowerCase();
}

function fmt(v: number): string {
  return Number.isInteger(v) ? v.toLocaleString("en-MY") : String(v);
}

function ModelTile({
  model: m,
  active,
  compared,
  onPick,
  onWarm,
}: {
  model: Model;
  active: boolean;
  compared: boolean;
  onPick: () => void;
  onWarm: () => void;
}) {
  return (
    <button
      type="button"
      aria-pressed={active}
      onClick={onPick}
      onPointerEnter={onWarm}
      onFocus={onWarm}
      className={`relative flex w-full flex-col items-center gap-1 rounded-sm border p-1 text-center transition-colors ${
        active ? "border-teal bg-raised" : "border-line hover:border-line-strong"
      }`}
    >
      <span className="relative block aspect-[4/3] w-full rounded-[2px] bg-white">
        {m.thumb && <Image src={m.thumb.url} alt="" fill sizes="80px" className="object-contain p-0.5" />}
      </span>
      <span className={`text-[0.8125rem] font-semibold ${active ? "text-teal" : "text-ink"}`}>{m.code}</span>
      {compared && (
        <span className="absolute right-1 top-1 rounded-[2px] bg-ink px-1 text-[0.625rem] font-semibold text-void">
          ⇆
        </span>
      )}
    </button>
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
