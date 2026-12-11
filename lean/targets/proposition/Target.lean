import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ n : ℕ,
      let basePolytope : Matroid (Fin n) → Set (Fin n → ℝ) := fun N =>
        convexHull ℝ {p | ∃ B : Set (Fin n), N.IsBase B ∧
          p = (fun i => if i ∈ B then (1 : ℝ) else 0)}
      let moebius : Matroid (Fin n) → Polynomial ℤ := fun N =>
        let Flat := {F : Set (Fin n) // N.IsFlat F}
        letI : Fintype Flat := Fintype.ofFinite Flat
        letI : LocallyFiniteOrder Flat := by
          first
          | exact Fintype.toLocallyFiniteOrder Flat
          | exact Fintype.toLocallyFiniteOrder
        let corank : Flat → ℕ := fun F => (N.eRk N.E).toNat - (N.eRk F.1).toNat
        Finset.sum Finset.univ (fun x : Flat =>
          Finset.sum Finset.univ (fun y : Flat =>
            Finset.sum Finset.univ (fun z : Flat =>
              if x ≤ y ∧ y ≤ z then
                Polynomial.C (IncidenceAlgebra.mu ℤ x y * IncidenceAlgebra.mu ℤ y z) *
                  Polynomial.X ^ (corank x + corank y + corank z)
              else 0)))
      let polytopeValue : Set (Fin n → ℝ) → Polynomial ℤ := fun P =>
        if h : ∃ N : Matroid (Fin n), N.E = Set.univ ∧ basePolytope N = P then
          moebius h.choose
        else 0
      let properFace : Set (Fin n → ℝ) → Set (Fin n → ℝ) → Prop := fun F P =>
        F ≠ P ∧ ∃ (w : (Fin n → ℝ) →ₗ[ℝ] ℝ) (c : ℝ),
          (∀ p ∈ P, w p ≤ c) ∧ F = {p | p ∈ P ∧ w p = c}
      ∀ (M : Matroid (Fin n)) (k : ℕ) (cells : Fin k → Matroid (Fin n)),
        let piece := fun i => basePolytope (cells i)
        M.E = Set.univ →
        0 < k →
        (∀ i, (cells i).E = Set.univ) →
        (∀ (i : Fin k) (B : Set (Fin n)), (cells i).IsBase B → M.IsBase B) →
        basePolytope M = {p | ∃ i : Fin k, p ∈ piece i} →
        (∀ i j : Fin k, i ≠ j → (piece i ∩ piece j).Nonempty →
          properFace (piece i ∩ piece j) (piece i) ∧
          properFace (piece i ∩ piece j) (piece j)) →
        moebius M =
          Finset.sum (Finset.univ.powerset.erase (∅ : Finset (Fin k))) (fun I =>
            Polynomial.C ((-1 : ℤ) ^ (I.card - 1)) *
              polytopeValue {p | ∀ i ∈ I, p ∈ piece i})
