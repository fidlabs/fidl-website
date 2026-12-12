---
title: "PoRep Market V2: deal matching and settlement, built for scale"
date: 2026-12-12
---

PoRep Market V2 is the contract layer behind everything we build on the
storage-market side: it matches client deal requests to storage-provider
offers, validates storage evidence, tracks provider capacity and deal state,
and controls settlement through per-deal Filecoin Pay validators.

It's the infrastructure the Filecoin Cold Storage Service onboarding flow
proposes deals through, and the same layer our SLA contracts, SLI oracle, and
paid-retrieval tooling verify against — one engine behind the market,
QoS-verification, and retrieval pieces of what we build.

Deployment details and the deal lifecycle are documented in the
[repository](https://github.com/fidlabs/porep-market).
