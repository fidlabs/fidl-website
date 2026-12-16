---
title: "Solstice Watchtower: public monitoring for Filecoin's post-Fil+ reward system"
date: 2026-12-12
---

Filecoin Plus and DataCap were deprecated at nv29 (October 2026) in favor of
[FIP&#8209;0118, "Solstice"](https://github.com/filecoin-project/FIPs/blob/master/FIPS/fip-0118.md) —
a Service Reward Actor that pays storage services directly out of a share of
the block reward, gated by a Service Weight Actor on f02.

We built and run the public watchtower that reads what actually lands on
chain for Solstice, records it, and alerts when an expected step is overdue —
plus a backup cranker that steps in if the primary one doesn't send the
quarterly on-chain calls in time.

See it live at [watchtower.fidl.tech](https://watchtower.fidl.tech), or read
how each FIP&#8209;0118 action is observed on chain in the
[repository](https://github.com/fidlabs/solstice-watchtower).
