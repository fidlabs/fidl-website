# fidl.tech — FIDL website

Static Jekyll site for Filecoin Incentive Design Labs, built to replace the
previous Google Sites instance (which centered on Filecoin Plus / DataCap
tooling) with content reflecting FIDL's current work: the PoRep Market /
Filecoin Cold Storage Service, SLA/QoS verification, Solstice (FIP-0118)
infrastructure, and transparency dashboards. Old Fil+-era news posts were
preserved under News → "Filecoin Plus era archive" rather than deleted.

## Structure

- `_config.yml` — site config, nav, contact info.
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

**FCSS scripts and agent prompt:** this site does not host copies. The client
app (`clients.fcss.fidl.tech`) serves `AGENT_PROMPT.md`,
`prepare-filecoin-dataset.sh` and `propose-filecoin-deal.sh`, pinned to the
tooling revision it supports, and every page here links there. Don't add copies
back: they drift, and an older copy of the prompt auto-confirmed transactions.

## How the FCSS apps fit together

| Role | Where they start | Where they go next |
| --- | --- | --- |
| Client | `/fcss/store/` | Client app: sign up, quote, approve deals, dashboard, repair |
| Storage provider | `/fcss/provide/` | SP registration and directory, then the PoRep Market CLI |
| Anyone | `/fcss/` | Status dashboard: datasets, deals, provider proof health |

The apps are separate deployments with their own backends, so they stay on
their own subdomains. This site is the front door that links them into one
flow.

## Preview locally

macOS ships Ruby 2.6, which is too old for this Gemfile (`github-pages` pulls
in `ffi`, which needs Ruby >= 3.0) — `bundle install` fails on system Ruby
with an `ffi-... requires ruby version >= 3.0` error. Two ways around it:

**Docker (no local Ruby needed):**

```bash
docker run --rm -it \
  -v "$PWD":/srv/jekyll \
  -p 4000:4000 \
  jekyll/jekyll:latest \
  bash -c "bundle install && bundle exec jekyll serve --host 0.0.0.0"
```

**Native, with a real Ruby (Homebrew):**

```bash
brew install ruby
echo 'export PATH="/opt/homebrew/opt/ruby/bin:$PATH"' >> ~/.zshrc   # Apple Silicon; use /usr/local on Intel
exec zsh   # reload the shell, or open a new terminal
ruby -v    # confirm it's now 3.x, not the system 2.6.10
bundle install
bundle exec jekyll serve
```

Either way, open `http://localhost:4000` once it's serving.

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

## Content notes for whoever edits this next

- Every factual claim about current products (PoRep Market V2, FCSS, Solstice
  Watchtower/Cranker, SLA/SLI tooling, Filecoin Tempo, TOADS) is grounded in
  the corresponding `fidlabs` GitHub repo's own README/description as of
  December 2026 — re-check those repos if something here goes stale.
- Specific dates on the three new `_news` posts are the date this rebuild was
  written, not verified launch dates — update them if you know the real ones.
- The "Filecoin Plus tooling (legacy)" section on `/products/` and the news
  archive are deliberately kept, not deleted, so existing links/SEO/history
  aren't lost — but they're clearly secondary to the current work.
