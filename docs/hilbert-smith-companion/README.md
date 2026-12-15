# Hilbert–Smith through a fixed signature lattice

**Editor of this edition: Umberto Perna.** [Read the paper](Hilbert-Smith.pdf) · [See the step-by-step translation log](TRANSLATION-LOG.md) · [Edit the LaTeX source](Hilbert-Smith.tex).

This companion explains [OpenAI's September 23, 2026 proof](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Hilbert-Smith-conjecture-in-every-finite-dimension-September-23-2026/paper.pdf) under its second-countability assumptions. Sections 12–13 separately show how to remove those assumptions, using OpenAI's p-adic result and the structure of Perna's countability bridge.

[Palomar v1](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000055&version=1) records Perna's Lean formalization at [commit `20a5027133b20dcbd0d92cad88e9f66cbe99bb1e`](https://github.com/UPerna/hilbert-smith-lean/commit/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e). That proof uses Dąbrowski-based inputs. Palomar did not verify this prose companion or the proof route it explains.

ChatGPT drafted the adaptation, diagrams and source audit. This edition claims neither independent peer review nor mathematical priority. See [NOTICE](NOTICE.txt) for attribution and changes and [LICENSE](LICENSE) for Apache 2.0 terms. To rebuild the PDF, run `pdflatex Hilbert-Smith.tex` twice with a TeX installation that includes TikZ and Latin Modern.
