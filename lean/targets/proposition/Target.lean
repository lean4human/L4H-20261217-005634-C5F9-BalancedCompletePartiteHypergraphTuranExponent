import Mathlib

/-
Adapted from FormalConjecturesForMathlib/Combinatorics/Hypergraph/Finite.lean
at 9bc65daced6ad17f08f3fada894af359ce75c38b.
Copyright 2026 The Formal Conjectures Authors.
Licensed under the Apache License, Version 2.0 (https://www.apache.org/licenses/LICENSE-2.0).
-/

private def erdos1158ContainsCompletePartite {n : ℕ}
    (edges : Finset (Finset (Fin n))) (t r : ℕ) : Prop :=
  ∃ embed : Fin t × Fin r ↪ Fin n,
    ∀ pick : Fin t → Fin r, (Finset.univ.image fun i ↦ embed (i, pick i)) ∈ edges

open scoped Classical in
private noncomputable def erdos1158ExtremalNumber (n t r : ℕ) : ℕ :=
  let allEdges := (Finset.univ : Finset (Fin n)).powersetCard t
  let avoiding := allEdges.powerset.filter
    (fun edges ↦ ¬ erdos1158ContainsCompletePartite edges t r)
  avoiding.sup Finset.card

open Filter in
def wishpool_target_prop : Prop :=
  ∀ t r : ℕ, 2 ≤ t → 2 ≤ r →
    ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      (n : ℝ) ^ ((t : ℝ) - (r : ℝ) ^ (1 - (t : ℝ)) - ε) ≤
        (erdos1158ExtremalNumber n t r : ℝ)
