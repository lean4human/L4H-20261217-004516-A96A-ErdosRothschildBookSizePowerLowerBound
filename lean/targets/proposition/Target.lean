import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ c : ℝ, 0 < c → c < 1 / 2 →
      ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℕ, 0 < N ∧ ∀ n : ℕ, N ≤ n →
        ∀ G : SimpleGraph (Fin n),
          c * (n : ℝ) ^ 2 ≤ (G.edgeFinset.card : ℝ) →
          (∀ u v : Fin n, G.Adj u v →
            ∃ w : Fin n, G.Adj u w ∧ G.Adj v w) →
          ∃ u v : Fin n, G.Adj u v ∧
            (n : ℝ) ^ ε <
              ((Finset.univ.filter (fun w : Fin n => G.Adj u w ∧ G.Adj v w)).card : ℝ)
