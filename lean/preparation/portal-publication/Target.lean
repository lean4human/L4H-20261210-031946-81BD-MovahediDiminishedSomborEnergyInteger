import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Finite

noncomputable def MovahediConjecture51.diminishedSomborMatrix {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    Matrix (Fin n) (Fin n) ℝ :=
  fun i j => if G.Adj i j then
    Real.sqrt ((G.degree i : ℝ) ^ 2 + (G.degree j : ℝ) ^ 2) /
      ((G.degree i : ℝ) + (G.degree j : ℝ))
    else 0

noncomputable def MovahediConjecture51.diminishedSomborEnergy {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ := by
  have h : (MovahediConjecture51.diminishedSomborMatrix G).IsHermitian := by
    rw [Matrix.isHermitian_iff_isSymm]
    ext i j
    simp only [Matrix.transpose_apply, MovahediConjecture51.diminishedSomborMatrix, G.adj_comm, add_comm]
  exact ∑ i, |h.eigenvalues i|

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    ¬ ∃ z : ℤ, MovahediConjecture51.diminishedSomborEnergy G = (z : ℝ)
