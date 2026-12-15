# Unrestricted Hilbert–Smith in Lean

**Palomar Registry:** [PALOMAR-2026-12-14-000055, version 1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000055&version=1), published 14 December 2026. The record names Umberto Perna and verifies [commit `20a5027133b20dcbd0d92cad88e9f66cbe99bb1e`](https://github.com/UPerna/hilbert-smith-lean/commit/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e) using `comparator.json`. Cite that version and commit, rather than the moving `main` branch.

This formalization targets `Hilbert5.hilbert_smith_conjecture` at
Formal Conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
It assumes neither the group nor the manifold is second-countable. It does
not target the separate unrestricted p-adic declaration or Hilbert’s fifth
problem itself.

The bridge and assembly are maintained by Umberto Perna with AI assistance.
This is a source-based extension, not a claim of a new mathematical proof
or priority. The finite-dimensional real-analytic Lie group in the conclusion
need not be second-countable. See [NOTICE.txt](NOTICE.txt) and
[formalization.yaml](formalization.yaml) for source credits, licenses, and
disclosures.

## Reproduce the registered proof

1. Check out the registered commit linked above and run `sha256sum -c SHA256SUMS`.
2. Run `lake exe cache get` and
   `lake build HSPalomarChallenge HSPalomarSolution`. The challenge's
   placeholder is intentional; the solution does not depend on it.
3. Run `lake env lean HSPalomarSolution.lean` and check its axiom report:
   `propext`, `Classical.choice`, and `Quot.sound` only. The repository’s
   **Palomar mechanical preflight** workflow runs the pinned full verifier;
   a preflight run does not initiate a submission.

## Reading companion

[Hilbert–Smith through a fixed signature lattice](docs/hilbert-smith-companion/), edited by Umberto Perna, explains OpenAI’s proof and includes a separate countability argument. The companion is not the Lean proof verified by Palomar.
