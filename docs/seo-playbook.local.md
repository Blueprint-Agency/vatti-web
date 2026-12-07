# SEO playbook: Vatti

This client's facts, overrides and open gaps against the agency playbook,
`docs/seo-playbook.md`. That file is a managed copy: don't edit it here. This one belongs to this
repo: edit it here, and the installer never overwrites it.

Precedence: the law and the client's written instructions come first, then this file and the
repo's own rule docs, then the playbook.

Last checked: 2026-12-07

## Client facts

| | |
|---|---|
| Site | vattimalaysia.com (trailing slashes on every URL) |
| Languages | English with bare URLs, Malay under `/ms/` with Malay slugs, Chinese under `/zh/` with English slugs |
| Conversion | WhatsApp: every conversion path ends there by the owner's decision (`src/lib/site.ts`) |
| Who stands behind the content | VATTI, the brand. There is no individual author; the expertise is VATTI's own published specs and drawings for each model |
| Regulator and banned claims | No regulator. Client rules: no other brand named; no prices, running costs or installation copy; no figure that VATTI doesn't publish for that model |
| AI training crawlers | No decision recorded. The live robots.txt on 2026-12-07 allows everything (`User-Agent: *`). Record the decision here |
| Schedule file | `docs/content-schedule-2026-q4.md` |

## Where this repo's detailed rules live

- `CLAUDE.md`: the URL contract, languages, and "Writing a scheduled piece" (the two checks and
  the review list).
- `docs/REBUILD-PLAN.md`: the URL contract and the duplicate category families.
- `docs/i18n.md`: the language rollout and keyword-led translation.
- Checks: `pnpm urls:check`, `pnpm i18n:check` (hreflang reciprocity, `<html lang>`), and
  `db:check` (translations, FAQ links).

## Overrides

- **Results-page notes go in the commit message body**, because this repo has no PRs (playbook
  section 2 allows this).
- **No author or reviewer bylines.** The brand is the author (playbook section 5 allows this for
  product brands).
- **Product schema has no `offers` and no `aggregateRating`**: there is no price on the site, and
  the reviews are self-serving.
- **The `-in-malaysia` category pages are canonical.** Both URL families stay live.
- **Google reviews, dealer names and model codes are not translated.**

## Open gaps against the playbook

Checked against `origin/main` on 2026-12-07.

- `src/app/robots.ts` doesn't name the AI retrieval agents in their own allow group. They are
  allowed through `*` today, so this is a Should.
- Confirm, outside the repo: the GA4 key event for WhatsApp, the GA4 AI assistants channel
  group, Bing Webmaster Tools with IndexNow, and the monthly AI prompt log.
