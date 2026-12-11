-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Matrix.FreewanHayajnehConjectureRefutation

open scoped BigOperators ComplexOrder MatrixOrder
open D5.S3.Quantum.Matrix.SpectralPower (mpow mpow_two)
open D5.S3.Quantum.Matrix.SpectralGeometricLogEuclideanRefutation (wgm)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro generalized
  apply D5.S3.Quantum.Matrix.FreewanHayajnehConjectureRefutation.result
  intro n m hm A B hA hB t ht0 ht1 r hr p hp N
  by_cases hn : 1 ≤ n
  · have hr_pos : 0 < r := by linarith only [hr]
    have specialized := generalized n m hn hm A B hA hB t ht0 ht1
      2 (by norm_num) r hr_pos p hp hr
      N.N N.nonneg N.eq_zero_iff N.add_le N.smul_eq N.unitary_invariant
    change
      N.N (∑ i, mpow (wgm (mpow (A i) 2) (mpow (B i) 2) t) r) ≤
        N.N (mpow (mpow (∑ i, A i) ((1 - t) * 2 * r * p / 2) *
          mpow (∑ i, B i) (t * 2 * r * p) *
          mpow (∑ i, A i) ((1 - t) * 2 * r * p / 2)) (1 / p)) at specialized
    have squareA (i : Fin m) : mpow (A i) 2 = A i ^ (2 : ℕ) := by
      simpa only [pow_two] using mpow_two (hA i).isHermitian
    have squareB (i : Fin m) : mpow (B i) 2 = B i ^ (2 : ℕ) := by
      simpa only [pow_two] using mpow_two (hB i).isHermitian
    have outerExponent : (1 - t) * 2 * r * p / 2 = (1 - t) * p * r := by ring
    have middleExponent : t * 2 * r * p = 2 * t * p * r := by ring
    simpa only [squareA, squareB, outerExponent, middleExponent] using specialized
  · have hn_zero : n = 0 := by omega
    subst n
    apply le_of_eq
    apply congrArg N.N
    apply Matrix.ext
    intro i j
    exact Fin.elim0 i
