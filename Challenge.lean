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

public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Finite
public import Mathlib.Combinatorics.SimpleGraph.Paths
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Basic.Real.Basic

/-!
# Written on the Wall II — Conjecture 137 (Statement Surface)

*Reference:*
[E. DeLaVina, Written on the Wall II, Conjectures of Graffiti.pc](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html)

This module contains the statement-only surface audited by Palomar and `lake comparator`.
The four graph-theoretic definitions below match `FormalConjecturesForMathlib` verbatim.
-/

@[expose] public section

namespace SimpleGraph

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- A family of paths covering all vertices without overlaps. -/
def IsPathCover (G : SimpleGraph α) (P : Finset (Finset α)) : Prop :=
  (∀ s1 ∈ P, ∀ s2 ∈ P, s1 ≠ s2 → Disjoint s1 s2) ∧
  (Finset.univ ⊆ P.biUnion id) ∧
  (∀ s ∈ P, ∃ (u v : α) (p : G.Walk u v), p.IsPath ∧ s = p.support.toFinset)

/-- Minimum size of a path cover of `G`. -/
noncomputable def pathCoverNumber (G : SimpleGraph α) : ℕ :=
  sInf { k | ∃ P : Finset (Finset α), P.card = k ∧ IsPathCover G P }

/-- Check if a list of vertices forms an induced path in `G`. -/
def isInducedPath (G : SimpleGraph α) (l : List α) : Prop :=
  l.Nodup ∧ ∀ i j : Fin l.length,
    G.Adj (l.get i) (l.get j) ↔ i.val + 1 = j.val ∨ j.val + 1 = i.val

/-- The path number of a graph: the number of vertices of a largest induced path of the graph. -/
noncomputable def path (G : SimpleGraph α) : ℕ :=
  open scoped Classical in
  let induced_paths := Finset.univ.filter (fun s : Finset α =>
    ∃ l : List α, l.toFinset = s ∧ isInducedPath G l)
  (induced_paths.image Finset.card).max.getD 0

end SimpleGraph

namespace WrittenOnTheWallII.GraphConjecture137

open SimpleGraph

variable {α : Type*} [Fintype α] [DecidableEq α]

/--
WOWII [Conjecture 137](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html):

For a simple connected graph $G$ on $n \ge 2$ vertices,
$$\mathrm{path}(G) \ge \frac{4}{p(\overline{G})},$$
where $\mathrm{path}(G)$ is the number of vertices of a largest induced path of $G$ and
$p(\overline{G})$ is the path covering number of the complement of $G$.

The statement assumes $n \ge 2$ (`[Nontrivial α]`): for the one-vertex graph both sides are
$1$ and $4$.
-/
theorem conjecture137 [Nontrivial α] (G : SimpleGraph α) (h : G.Connected) :
    (4 : ℝ) / Gᶜ.pathCoverNumber ≤ G.path := by
  sorry

end WrittenOnTheWallII.GraphConjecture137
