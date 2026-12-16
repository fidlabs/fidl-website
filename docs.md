---
layout: prose
title: Documentation
description: "Where to find the real documentation behind everything FIDL builds and runs."
lede: "Every product has its own repository and docs — this page is the index."
permalink: /docs/
---

## Storage market

- **[PoRep Market V2](https://github.com/fidlabs/porep-market)** — contracts, deal
  lifecycle, and deployment addresses for the deal-matching and settlement layer.
- **[Filecoin Cold Storage Service]({{ '/fcss/' | relative_url }})** — how FCSS works end to
  end, with guides to [store a dataset]({{ '/fcss/store/' | relative_url }}) and
  [provide cold storage]({{ '/fcss/provide/' | relative_url }}).
- **[FCSS on docs.filecoin.io]({{ site.fcss.docs }})** — the reference documentation,
  as part of **[Filecoin Onchain Cloud]({{ site.fcss.foc }})** (see also its
  **[overview docs]({{ site.fcss.foc_docs }})**).
- **[FCSS agent prompt]({{ site.fcss.client_app }}/AGENT_PROMPT.md)** — the instructions
  to give an AI agent; kept in the client app next to the scripts it uses.
- **[filecoin-porep-market-tooling](https://github.com/fidlabs/filecoin-porep-market-tooling)** —
  Python CLI for interacting with PoRep Market contracts directly.
- **[Agent Skills](https://github.com/fidlabs/agent-skills)** — the `fcss-client`
  skill, the upstream preparation and provider-handoff reference. To onboard with an
  agent, use the [FCSS agent prompt]({{ site.fcss.client_app }}/AGENT_PROMPT.md), which
  adds the FCSS safety rules on top of it.
- **[FilOz]({{ site.fcss.filoz }})** — the public-good team maintaining the core
  Filecoin protocol (proofs, FVM, network upgrades) that PoRep Market, FCSS, and
  everything else here is built on.

## Quality-of-service verification

- **[SLA Allocator Contracts](https://github.com/fidlabs/sla-allocator-contracts)** —
  on-chain SLA registry and scoring.
- **[SLI Oracle Service](https://github.com/fidlabs/filecoin-oracle-service)** —
  pipeline that posts off-chain SLI measurements on-chain against SLA terms.
- **[Bandwidth Measurement System](https://github.com/fidlabs/bandwidth-measurement-system)** —
  auditable endpoint reachability, consistency, latency, and throughput signals.
- **[Large Paid Retrievals](https://github.com/fidlabs/large-paid-retrievals)** —
  free and metered piece retrieval over HTTP, settled via Filecoin Pay.

## Incentive infrastructure (post&#8209;Fil+)

- **[Solstice Watchtower](https://github.com/fidlabs/solstice-watchtower)** — design
  notes in `DESIGN.md`, and how each FIP&#8209;0118 action is observed on chain in
  `OBSERVABILITY.md`. Live at [watchtower.fidl.tech](https://watchtower.fidl.tech).
- **[Solstice Cranker](https://github.com/fidlabs/solstice-cranker)** — the
  automation keeping Solstice's quarterly on-chain steps on schedule.
- **[Filecoin Pay Volume Indexer (fpv-indexer)](https://github.com/fidlabs/fpv-indexer)** —
  indexes Filecoin Pay and Service Reward Actor events and calculates each service's
  quarterly payment volume under FIP&#8209;0118. Live at
  [fpvindexer.fidl.tech](https://fpvindexer.fidl.tech).
- **[Filecoin Attestation Service](https://github.com/fidlabs/filecoin-attestation-service)** —
  on-chain attestations supporting the service-reward eligibility layer.
- **[FIP&#8209;0118](https://github.com/filecoin-project/FIPs/blob/master/FIPS/fip-0118.md)** —
  "(Solstice) Deprecate Fil+ and Fund Services via Block-Reward Split," activated on
  mainnet at nv29 (October 2026).

## Dashboards &amp; the data commons

- **[Filecoin Tempo](https://github.com/fidlabs/filecoin-tempo)** — dashboards for
  dataset lifecycle transparency.
- **[TOADS specification](https://github.com/fidlabs/data-prep-standard)** — how to
  prepare a publicly-accessible dataset.
- **[Commons Directory](https://toads.directory)** — the public directory of
  TOADS-prepared datasets.

## Filecoin Plus tooling (legacy)

- **[Compliance Data Platform docs](https://cdp.allocator.tech/docs)** &middot;
  [repository](https://github.com/fidlabs/compliance-data-platform)
- **[Gitcoin Passport KYC portal](https://github.com/fidlabs/filplus-kyc-portal)**
- **[filecoin-plus-webapp-next](https://github.com/fidlabs/filecoin-plus-webapp-next)** —
  the Fil+ compliance dashboard frontend.
- **[tracer](https://github.com/fidlabs/tracer)** — dev infrastructure and
  transformers for taking insights from Filecoin traces.

<p class="badge-note">Full source for everything above lives at <a href="https://github.com/fidlabs" target="_blank" rel="noopener">github.com/fidlabs</a>.</p>
