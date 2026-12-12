/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

-- Modified by the Hilbert–Smith bridge project from Formal Conjectures
-- (9097e2f90e66d2f6244209cb1c07f7120d17ec53), Apache-2.0. Standalone
-- Challenge module and explicit independent universe names; see NOTICE.txt.

public import Mathlib.Geometry.Manifold.Algebra.LieGroup
public import Mathlib.Geometry.Manifold.Instances.Real
public import Mathlib.Topology.Algebra.ContinuousMonoidHom


@[expose] public section

open scoped Manifold ContDiff

universe u

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A continuous group isomorphism from `G` to an `n`-dimensional real-analytic Lie group.
The Lie group is not assumed to be second countable. -/
structure LieGroupPresentation (G : Type u) [TopologicalSpace G] [Group G] (n : ℕ) where
  carrier : Type u
  [topologicalSpace : TopologicalSpace carrier]
  [group : Group carrier]
  [t2Space : T2Space carrier]
  [chartedSpace : ChartedSpace (EuclideanSpace ℝ (Fin n)) carrier]
  [isManifold : IsManifold (𝓡 n) ω carrier]
  [lieGroup : LieGroup (𝓡 n) ω carrier]
  equiv : G ≃ₜ* carrier

/-- A topological group admits a Lie group structure if it has a `LieGroupPresentation` in some
finite dimension. -/
def AdmitsLieGroupStructure (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∃ n, Nonempty (LieGroupPresentation G n)


namespace Hilbert5

-- Name both independent universes so separately exported declarations match.
universe uG uX

variable {G : Type uG} [Group G] [TopologicalSpace G] {n : ℕ}

theorem hilbert_smith_conjecture {X : Type uX}
    [TopologicalSpace X] [T2Space X] [ConnectedSpace X]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) X]
    [IsTopologicalGroup G] [LocallyCompactSpace G]
    [MulAction G X] [ContinuousSMul G X] [FaithfulSMul G X] :
    AdmitsLieGroupStructure G :=
  sorry

end Hilbert5
