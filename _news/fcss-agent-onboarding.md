---
title: "Onboard to cold storage with a coding agent, not a blockchain tutorial"
date: 2026-12-12
---

The Filecoin Cold Storage Service (FCSS) now onboards with a single instruction
to a coding agent: point it at `AGENT_PROMPT.md` and your data, and it prepares
your dataset, proposes on-chain storage deals through PoRep Market V2, and
stops only once — right before anything is signed or paid for — to show you
the exact terms and get your go-ahead.

If you'd rather run it yourself, two scripts do the same two steps by hand:
prepare your data into storage-ready pieces, then preview and execute the
on-chain deal.

See the full [onboarding guide]({{ '/tools/fcss/' | relative_url }}).
