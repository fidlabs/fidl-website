# fidl.tech — FIDL website

Static Jekyll site for Filecoin Incentive Design Labs, published at
`www.fidl.tech`. This rebuild replaced a previous Google Sites instance
(which centered on Filecoin Plus / DataCap tooling) with content reflecting
FIDL's current work: the PoRep Market / Filecoin Cold Storage Service,
SLA/QoS verification, Solstice (FIP-0118) infrastructure, and transparency
dashboards. Old Fil+-era news posts were preserved under News → "Filecoin
Plus era archive" rather than deleted.

**Just here to fix a typo or add a news post?** Jump to [Editing
content](#editing-content) — you don't need to build the site locally for
that; GitHub's web editor and a pull request are enough, and Pages rebuilds
automatically on merge.

## Quick start

To preview changes locally before pushing:

```bash
docker run --rm -it \
  -v "$PWD":/srv/jekyll \
  -p 4000:4000 \
  jekyll/jekyll:latest \
  bash -c "bundle install && bundle exec jekyll serve --host 0.0.0.0 --no-watch"
```

Open `http://localhost:4000`. No local Ruby needed — just Docker. The
`--no-watch` is required (see [Local development](#local-development) for
why); re-run the same command after each change instead of relying on
auto-reload.

Prefer a native setup with live-reload? See [Local
development](#local-development) below.

## Repository structure

- `_config.yml` — site config, nav, contact info, and the `fcss:` map of
  FCSS app URLs (see below).
- `_layouts/` — `default` (header/footer shell), `prose` (markdown content
  pages), `news-post` (individual news items).
- `_includes/` — header, footer, head partials.
- `_news/` — news collection (one file per post; `era: "Fil+ archive"` front
  matter marks the old posts so they render under the archive section instead
  of the main feed).
- `index.html`, `what-we-do.html`, `products.html`, `docs.md`, `news/index.html`
  — the main pages.
- `fcss/` — the Filecoin Cold Storage Service hub (`/fcss/`) and the two
  journeys, `/fcss/store/` (clients) and `/fcss/provide/` (storage providers).
  They hand off to the three FCSS apps, whose URLs are set once under `fcss:`
  in `_config.yml`.
- `tools/fcss/` — legacy URLs only: `index.html` redirects to `/fcss/store/`,
  and `AGENT_PROMPT.md` tells agents to use the client app's copy.
- `assets/` — CSS and the FIDL logo/favicon (pulled from the previous site).
- `vendor/ruby32_taint_compat/` — a tiny local gem (not a build artifact —
  committed on purpose). See [Local development](#local-development) for why
  it exists.

**FCSS scripts and agent prompt:** this site does not host copies. The client
app (`clients.fcss.fidl.tech`) serves `AGENT_PROMPT.md`,
`prepare-filecoin-dataset.sh` and `propose-filecoin-deal.sh`, pinned to the
tooling revision it supports, and every page here links there. Don't add copies
back: they drift, and an older copy of the prompt auto-confirmed transactions.

### How the FCSS apps fit together

| Role | Where they start | Where they go next |
| --- | --- | --- |
| Client | `/fcss/store/` | Client app: sign up, quote, approve deals, dashboard, repair |
| Storage provider | `/fcss/provide/` | SP registration and directory, then the PoRep Market CLI |
| Anyone | `/fcss/` | Status dashboard: datasets, deals, provider proof health |

The apps are separate deployments with their own backends, so they stay on
their own subdomains. This site is the front door that links them into one
flow. Every link to them reads its URL from `site.fcss.*` in `_config.yml` —
change an app's URL once there, not on every page that links to it.

## Editing content

For wording/copy changes, you don't need a local build at all:

1. Edit the relevant file directly on GitHub (pages are plain HTML with
   Liquid tags, or Markdown for `docs.md` and `_news/*.md`) and open a pull
   request, or branch and edit locally if you prefer.
2. Merging to `main` triggers GitHub Pages' own build — no local preview
   required for small changes, though it's safer to preview first for
   anything touching layout or new pages (see [Quick start](#quick-start)).

Common tasks:

- **Add a news post** — add a new file under `_news/`, following the front
  matter in an existing one (`title`, `date`; omit `era` for current posts,
  set `era: "Fil+ archive"` to file it under the archive instead of the main
  feed). It appears automatically on `/news/` — no other file needs editing.
- **Change an FCSS app URL** (client app, SP app, status dashboard, docs,
  CLI, agent skill, FWSS, Fil One) — edit the single `fcss:` map in
  `_config.yml`. Every page that links to that app picks it up automatically.
- **Add/edit a product or card** — the card markup pattern (`<div
  class="card">...<div class="links">...</div></div>`) is reused across
  `index.html`, `products.html`, and the `fcss/` pages; copy an existing one
  as a template. The CSS stretches every card in a row to match its tallest
  sibling and pins the `.links` row to the bottom automatically, so cards in
  the same row don't need matching amounts of body text to stay visually
  aligned.
- **Change the color palette, spacing, or any shared component** — everything
  lives in the one file, `assets/css/style.css`.

## Local development

### Quick start, repeated

```bash
docker run --rm -it \
  -v "$PWD":/srv/jekyll \
  -p 4000:4000 \
  jekyll/jekyll:latest \
  bash -c "bundle install && bundle exec jekyll serve --host 0.0.0.0 --no-watch"
```

**`--no-watch` is required inside this Docker image specifically** — Jekyll's
file-watcher does a platform check that reads `/proc/version` (to detect
"bash on Windows"), and the old `pathutil` gem this stack depends on crashes
with `TypeError: no implicit conversion of Hash into Integer` on Linux's
`/proc/version` under a modern Ruby's `IO.read` keyword-argument handling.
It's **Linux/Docker-only** — doesn't affect a native macOS run — but means
no auto-reload in Docker: re-run the command above after each change.

### Native, with a real Ruby (Homebrew)

Only worth it over Docker if you want live-reload (`jekyll serve` without
`--no-watch`, which does work natively on macOS):

```bash
brew install ruby
echo 'export PATH="/opt/homebrew/opt/ruby/bin:$PATH"' >> ~/.zshrc   # Apple Silicon; use /usr/local on Intel
exec zsh   # reload the shell, or open a new terminal
ruby -v    # confirm it's now 3.x, not macOS's system 2.6.10
bundle install
bundle exec jekyll serve
```

`Gemfile.lock` is committed (deliberately, unlike most Jekyll starter
templates) so `bundle install` resolves the same gem versions on every
machine; it already covers macOS (Intel and Apple Silicon) and Linux.

<details>
<summary><strong>Troubleshooting: if `bundle install` ever goes sideways</strong> (click to expand — background on why this Gemfile/lockfile looks the way it does)</summary>

This stack (`github-pages` pinning Jekyll 3.x) predates modern Ruby by
several major versions, so getting it running on a current Ruby took a few
rounds of real debugging. Documented here so nobody has to re-derive it:

**If `bundle install` reports things like `jekyll was resolved to 1.4.3`,
`github-pages was resolved to 15`, a bunch of `(was X.X.X)` downgrades, or
native-extension compile errors in gems that have nothing to do with this
site (`posix-spawn`, `yajl-ruby`, ...): the lockfile has gone stale relative
to your Bundler/Ruby and needs regenerating — don't try to fix it gem by
gem.** This happened twice while building this repo: once from a `BUNDLED
WITH` version older than the Bundler actually running (Bundler
auto-reinstalls and re-execs under the older one to force a deterministic
resolve, and if that older Bundler predates recent `github-pages` releases,
it can't satisfy them and falls all the way back to ancient ones instead);
and once from the lockfile having been generated inside Docker rather than
natively, which didn't reliably carry over to a real machine's resolution
even though the recorded platform list nominally included it. **Regenerate
natively, not via Docker** — on whatever machine and Ruby/Bundler you
actually run:

```bash
rm Gemfile.lock
bundle install     # resolves + writes a fresh Gemfile.lock for your exact Bundler/Ruby
bundle exec jekyll serve   # confirm it actually serves before committing the new lockfile
```

**Why a modern Ruby alone isn't enough** — the fixes already in this repo,
for context:

1. **`csv` / `logger` / `base64` / `bigdecimal` / `webrick` gems in the
   Gemfile.** `github-pages` pins Jekyll 3.x, which bare-`require`s these as
   if they were still default gems (and, depending on exactly which Jekyll
   3.x patch version gets resolved, doesn't always declare all of them as
   real gem dependencies either — `webrick` specifically, needed only by
   `jekyll serve`, not `jekyll build`). Ruby 3.4+ unbundled these from the
   default set, so without these lines `jekyll serve` dies with a
   `LoadError` on the first one, then the next, one `bundle install` cycle
   at a time.
2. **The `vendor/ruby32_taint_compat` gem.** Liquid 4.0.x (pulled in by
   Jekyll 3.x) calls `String#tainted?`, a method Ruby fully removed in 3.2.
   Without this, `jekyll build`/`serve` crashes with
   `NoMethodError: undefined method 'tainted?'` the moment it renders the
   first template. This can't be a plain `_plugins/*.rb` file — `github-pages`
   forces Jekyll's "safe mode" on by default for local builds (to mirror
   GitHub's own production sandbox), and safe mode disables everything in
   `_plugins/`, regardless of Ruby version. It has to be a real gem in the
   `:jekyll_plugins` Bundler group (same group `github-pages` itself is in,
   in the Gemfile) — that group loads unconditionally, safe mode or not.
3. **The Docker `--watch` crash** described above, under "Native, with a
   real Ruby" — Linux-only, unrelated to Ruby version; just pass `--no-watch`
   in Docker.

All three are already wired up; you shouldn't need to do anything beyond
`bundle install` for them. They're documented here only so the next person
debugging a Jekyll error on this repo doesn't have to re-derive this from
scratch.

</details>

## Deploying

This repo is a plain Jekyll site with only GitHub Pages' supported plugins
(`jekyll-sitemap`, `jekyll-feed`), so GitHub Pages can build it natively —
no custom Actions workflow needed.

1. In the repo's **Settings → Pages**, set the source to the `main` branch
   (root).
2. **Custom domain:** a `CNAME` file in this repo already points Pages at
   `www.fidl.tech`. For it to actually serve traffic there, add/confirm these
   DNS records at your DNS provider:
   - `www.fidl.tech` → `CNAME` → `<github-username-or-org>.github.io`
   - apex `fidl.tech` → keep its current redirect to `www.fidl.tech` (or point
     it at GitHub's apex A records if you'd rather GitHub serve the apex
     directly — see [GitHub's custom domain docs](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site)).
3. Once DNS resolves, tick **Enforce HTTPS** in the same Pages settings page.

Until the DNS/Pages switch is flipped, this repo doesn't affect the live
`www.fidl.tech` site at all — it's safe to merge, review, and iterate on
first.

## Maintenance notes

- Every factual claim about current products (PoRep Market V2, FCSS, Solstice
  Watchtower/Cranker, SLA/SLI tooling, Filecoin Tempo, TOADS) is grounded in
  the corresponding `fidlabs` GitHub repo's own README/description as of
  December 2026 — re-check those repos if something here goes stale.
- Specific dates on the three new `_news` posts are the date this rebuild was
  written, not verified launch dates — update them if you know the real ones.
- The "Filecoin Plus tooling (legacy)" section on `/products/` and the news
  archive are deliberately kept, not deleted, so existing links/SEO/history
  aren't lost — but they're clearly secondary to the current work.
