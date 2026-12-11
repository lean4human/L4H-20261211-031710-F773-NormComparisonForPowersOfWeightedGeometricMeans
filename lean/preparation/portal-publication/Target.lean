import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ), 1 ≤ n → 1 ≤ m →
    let Mat := Matrix (Fin n) (Fin n) ℂ
    let spectralPower (X : Mat) (q : ℝ) : Mat :=
      cfc (fun x : ℝ => x ^ q) X
    let weightedMean (X Y : Mat) (t : ℝ) : Mat :=
      spectralPower X (1 / 2) *
        spectralPower (spectralPower X (-1 / 2) * Y * spectralPower X (-1 / 2)) t *
        spectralPower X (1 / 2)
    ∀ (A B : Fin m → Mat),
      (∀ i, (A i).PosDef) → (∀ i, (B i).PosDef) →
      ∀ (t : ℝ), 0 ≤ t → t ≤ 1 →
      ∀ (s : ℝ), 0 < s → ∀ (r : ℝ), 0 < r → ∀ (p : ℝ), 0 < p → 1 ≤ s * r →
      ∀ (N : Mat → ℝ),
        (∀ X, 0 ≤ N X) →
        (∀ X, N X = 0 ↔ X = 0) →
        (∀ X Y, N (X + Y) ≤ N X + N Y) →
        (∀ (c : ℂ) X, N (c • X) = ‖c‖ * N X) →
        (∀ (U V X : Mat), U ∈ Matrix.unitaryGroup (Fin n) ℂ →
          V ∈ Matrix.unitaryGroup (Fin n) ℂ → N (U * X * V) = N X) →
        N (∑ i, spectralPower (weightedMean (spectralPower (A i) s)
          (spectralPower (B i) s) t) r) ≤
        N (spectralPower
          (spectralPower (∑ i, A i) ((1 - t) * s * r * p / 2) *
            spectralPower (∑ i, B i) (t * s * r * p) *
            spectralPower (∑ i, A i) ((1 - t) * s * r * p / 2)) (1 / p))
