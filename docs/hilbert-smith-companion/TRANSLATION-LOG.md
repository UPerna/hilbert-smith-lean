# Hilbert–Smith through a fixed signature lattice
## Translation log and proof correspondence

Editor of the expository edition: Umberto Perna.

**Modified exposition under Apache-2.0.** This is a reconstruction of the step-by-step editorial record from the pinned manuscript, the 27-page edition and the release candidate. It preserves the mathematical decisions and gives current destinations. It is not a verbatim transcript of an earlier chat. ChatGPT drafted this log and the adaptation.

**Reading key.** All “Source” and “Rewrite” descriptions are paraphrases, except for mathematical notation, bibliographic titles and named results. “Input” marks an imported theorem. “Model” marks an illustration, which carries no proof obligation. “Clarification” expands or corrects the exposition. No repair of OpenAI's original argument is claimed. Appendix D identifies the boundaries of the check.

### Reference editions

- **O** — OpenAI, [The Hilbert–Smith conjecture in every finite dimension](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Hilbert-Smith-conjecture-in-every-finite-dimension-September-23-2026/paper.pdf), 23 September 2026, 46 pages. Every O reference below is to commit `adc7f1241b42e322a6451854ab7e4b4c146bf78a`, PDF blob `802f4b7a20c0a94ab9ea3157be39188c018a661e`. See [main TeX](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Hilbert-Smith-conjecture-in-every-finite-dimension-September-23-2026/build/main.tex) and [bibliography](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Hilbert-Smith-conjecture-in-every-finite-dimension-September-23-2026/build/references.bib). Numbers refer to printed headings, even where an automatic cross-reference gives a different result type.
- **R** — the accompanying Hilbert-Smith.pdf. Sections 1–11 reconstruct O. Sections 12–13 add a separate deduction. Section 14 is the student route. Appendices A–C give calculations, D–J compare sources, K separates the proofs, and L records provenance.
- **P** — Umberto Perna, [Unrestricted Hilbert–Smith in Lean: a source-based extension](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000055&version=1), Palomar v1, [versioned record](https://data.palomar-registry.org/entries/PALOMAR-2026-12-14-000055-v1.json), commit `20a5027133b20dcbd0d92cad88e9f66cbe99bb1e`. The Lean target concerns the unrestricted group statement.

### 1. Start with the numerical obstruction
**Source** — O pp. 2, 4–5, 23–26, 40, Thms. 1.1–1.2, 4.7 and 6.8. The introduction sketches the contradiction before the constructions.

**Difficulty** — The dimension, the number of characters and the degree of the auxiliary map enter at different stages.

**Rewrite** — R p. 1 and §11 start with the weight of each of the m parts. Choose odd d greater than n with d ≥ 3. Fix L_d, then k with m = p^k > 4L_d. Only then obtain the local sheets and a positive degree s that may depend on k.

**Check** — Both second-countability assumptions remain in OpenAI's theorem. Faithfulness allows arbitrary stabilizers. Neither global orientability nor triangulability is imposed.

### 2. Obtain the fixed test in one chart
**Source** — O pp. 28–30, Prop. 5.1, Lemmas 5.2–5.3, (5.1). Local faithfulness precedes averaging.

**Difficulty** — Presence of a fixed open set does not itself make an arbitrary p-adic homeomorphism periodic.

**Rewrite** — R §1 first passes to a finite quotient on a connected saturation. A square subgroup preserves the chart orientation. The normalized Haar average of the pinch defines a map a on the orbit space.

**Check / input** — Apply Newman only to periodic transformations. Uniform distance below 1/2 keeps the interpolating segment off zero. The degree-one map is the composite aqc. No degree of q is used.

### 3. Separate the finite sheets from the original action
**Source** — O pp. 32–33, Lemma 5.6, (5.4). A stabilizer becomes trivial in the finite quotient at a suitably chosen orbit.

**Difficulty** — A covering argument directly on W would implicitly impose freeness.

**Rewrite** — R §2 illustrates the disjoint translates in W/H, H = p^k G. Pull the labels back to the inverse images in W to obtain the local multiplier β.

**Check** — If every stabilizer failed to lie in H, their intersection would contain p^(k−1)G. Only the finite quotient must act freely on the selected sheets. The point and open set may change with k.

### 4. Move the test without changing the fixed one
**Source** — O pp. 30–34, Lemmas 5.4–5.5 and 5.7, Prop. 5.8, (5.2)–(5.3). Vanishing in rational cohomology becomes a homotopy after postcomposition.

**Difficulty** — Sliding the pinch gives a homotopy upstairs, which need not descend. F need not be a subcomplex.

**Rewrite** — R §3 and Appendix C use rational orbit pullback, a finite nerve, a telescope, then an extension in Euclidean space and a time cutoff. The outcome is h homotopic to Φ_s a with h constant off V. Degree maps are denoted Φ_s throughout R to distinguish them from character sets D_i.

**Check / inputs** — Zero-dimensional compact fibers, proper base change and rational averaging give an injection. For odd d ≥ 3, Serre supplies finiteness above d and annihilation by degree 2q for a class of order q. R Appendix J explicates the product-and-diagonal argument. No linear action of arbitrary degree maps on higher homotopy is assumed.

### 5. Locate the finiteness in the source
**Source** — O pp. 6–10, Def. 2.1, Lemma 2.2, Props. 2.3 and 2.5, (2.4)–(2.8).

**Difficulty** — Individual stalks may be infinite-dimensional. Taking a vector-space double dual there is unsafe.

**Rewrite** — R §4, Appendices A, E–F prove reflexivity on simplex generators and write out the square identifying the actual evaluation morphisms. Proper images and compact support transport the result.

**Check / input** — [Schapira, §§11.3–11.4 and 11.7](https://webusers.imj-prg.fr/~pierre.schapira/LectNotes/CatShv.pdf#page=210). The common Euclidean bound controls compact supports on fibers. The trace on the dualizing complex still uses the proper-support direct image. No duality on Y is invoked.

### 6. Track the cylinder signs
**Source** — O pp. 11–15 and 41–43, Lemmas 2.6–2.8, Thm. 2.9 and (A.1)–(A.8).

**Difficulty** — One sign arises from interval orientation and another from moving a shift through a product.

**Rewrite** — R Appendices G–H derive the Hom comparison, the signed cone and the product discrepancy. The neutral matrix is (−1)^r diag(α₀, −α₁).

**Check / clarification** — [Woolf, Lemma 2.1](https://ems.press/content/serial-article-files/43150?nt=1#page=7) covers the base sign. The [author version of Balmer, Thm. 1.6 and proof 1.7](https://www.math.ucla.edu/~balmer/Pubfile/TWG-I.pdf#page=6) covers the signed diagram. The common factor preserves the opposite endpoint signs. This narrows the earlier attribution to Woolf.

### 7. Lift a germ integrally
**Source** — O pp. 16–19 and 27, Lemma 3.1 through Thm. 3.4 and Prop. 4.9.

**Difficulty** — An open restriction may leave the test category. Exactness alone does not force the desired isomorphism.

**Rewrite** — R §5 and Appendix I construct roofs by cutting off the source, then apply localization to the ordinary quotient. Projection to a point splits the map from a nonempty contractible U in the preceding degree.

**Check / input** — [Balmer–Walter, Thm. 2.1, pp. 132–134](https://www.numdam.org/article/ASENS_2002_4_35_1_127_0.pdf#page=6). The support category is thick and duality stable. The strengthened octahedral axiom applies to these subquotients. The cone construction is natural for compatible functors of pairs. For d ≡ 1 mod 4 the preceding group can be nonzero, making the splitting essential.

### 8. Distinguish rational agreement from a fixed lattice
**Source** — O pp. 19–26, Prop. 3.5, Thm. 3.6, Cor. 3.7, Lemmas 4.1–4.2, Thm. 4.3, Remark 4.4 and Props. 4.5–4.6 through Thm. 4.7.

**Difficulty** — Rational rank one permits arbitrarily large denominators.

**Rewrite** — R §§6–7, Appendix B separate dense doubling from the two five-term chases. One bound works for every Witt degree. The recurrence e₀ = 0, e_j = 9e_(j−1) + 6 allows L_d = 2^(e_d). Choose a common ball only after specifying the finite relation for the signature.

**Check / model** — R §14 compares the integers with the integers localized at 2. They have the same rationalization, yet no power of two kills the entire cokernel of the inclusion. On the semialgebraic side [Coste, Thm. 4.1](https://users.fmf.uni-lj.si/cimpric/courses04/seminar/SAG.pdf#page=63) supplies the needed version of Hardt triviality.

### 9. Justify the character decomposition
**Source** — O pp. 34–37, Remark 5.9, Lemmas 6.1–6.2, (6.1)–(6.5).

**Difficulty** — The character family can be infinite. A global bound on its indices over every open set is unavailable.

**Rewrite** — R §8 and Appendix C first restrict over the punctured target. On compact fibers one can use finite subcovers for sheaf sums. Then the adjoint of T − M_λ is invertible on a disjoint character subsum.

**Check** — The common lower bound and compactness play separate roles. The real coefficient form makes adjoints of unit scalars their inverses. Distinct conjugate eigenvalues also separate.

### 10. Count a part without splitting its projector
**Source** — O pp. 37–38, Def. 6.3, Prop. 6.4 and (6.6)–(6.8).

**Difficulty** — An idempotent in the Verdier quotient need not have an image object there.

**Rewrite** — R §9 keeps the full object and replaces its form α by α(2e_i−1). Add the two classes and lift integrally. A permutation matrix weighted by the projectors proves that the m classes sum to twice the original form.

**Check / model** — R §14 shows the cancellation on a Euclidean three-space only as a model. R §9 uses self-adjointness, orthogonality and the sum-to-one identity. It takes no image and divides no Witt class by two.

### 11. Compare tests while the puncture moves
**Source** — O pp. 38–39, Props. 6.5–6.6 and (6.9)–(6.11).

**Difficulty** — A homotopy moves the exceptional point. One fixed quotient does not compare all slices automatically.

**Rewrite** — R §10 uses a smaller neighborhood for the pushed roof and places two close slices in one compact target of pairs with nonnegative inner product. The two projections are homotopic.

**Check** — The normalized segment has squared norm at least 1/2. Keep the same character partition. The class retains degree d even on the auxiliary 2d-dimensional target.

### 12. Cancel the degree on the rational line
**Source** — O pp. 26, 39–40, Prop. 4.8, Prop. 6.7 and Thm. 6.8.

**Difficulty** — The auxiliary degree s may itself contain a large power of p. Controlling only the total 4s for h would lose the contradiction.

**Rewrite** — R §§7 and 11 use the local multiplier only for h, carry equality back by covariance, then cancel s in the rational line. Apply the fixed lattice to the original integral classes for a.

**Check** — The twist supplies one factor two, the positive real plane the other. The total is four because deg(aqc) = 1. Every weight equals 4/m. Thus 4L_d/m must be an integer strictly between zero and one, including when p = 2.

### 13. Add the countability argument and mark its provenance
**Source** — O Thm. 1.2, pp. 2 and 40, supplies the second-countable p-adic result. The structure of the extension follows P's [invariant hull](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/HSBridge/InvariantHull.lean), [effective quotient](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/HSBridge/EffectiveQuotient.lean) and [compact elimination](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/HSBridge/CompactElimination.lean).

**Difficulty** — Neither the manifold nor a compact subgroup need be second countable. A finite-order coset need not have a lift of finite order.

**Rewrite / addition** — R §§12–13 choose one chart bound before the orbit. A connected invariant open set around each orbit is second countable. The effective compact quotient embeds by evaluation on a countable dense subset. Apply periodic rigidity to that quotient. If it is torsion-free and nontrivial, a copy of the p-adics contradicts O on that open set.

**Check** — The neighborhood is uniform in the orbit. No small subgroups and Gleason–Yamabe give an open Lie subgroup. Appendix K checks analytic transitions, multiplication and inversion on arbitrary cosets. A discrete uncountable translation group shows why the conclusion allows uncountably many components.

### 14. Separate registration from the exposition
**Source** — P's [record](https://data.palomar-registry.org/entries/PALOMAR-2026-12-14-000055-v1.json), [solution](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/HSPalomarSolution.lean), [inputs](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/HSBridge/VerifiedInputs.lean) and [credits](https://github.com/UPerna/hilbert-smith-lean/blob/20a5027133b20dcbd0d92cad88e9f66cbe99bb1e/NOTICE.txt).

**Difficulty** — Agreement of theorem statements cannot identify the proofs. A moving formalization catalogue does not establish verification of the prose.

**Rewrite / clarification** — R Appendix K identifies the registered route's [Dąbrowski-based dependency](https://github.com/adbrw/HS_proof/tree/b75523f0036bc857f31620ee18af970151036311). R Appendix L omits the former catalogue-status sentence. The registered target is the group theorem. The unrestricted p-adic corollary in R is a consequence of that group statement.

**Check and limit** — Project, revision, dependency, target, and challenge and solution hashes were compared with the v1 JSON. No Lean execution, independent proof of the foundational references, or human peer review was performed for this editorial comparison.
