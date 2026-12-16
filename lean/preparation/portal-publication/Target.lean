import Mathlib

def wishpool_target_prop : Prop := (
  let ramsey : ℕ → ℕ := fun k =>
    sInf {m : ℕ | ∀ G : SimpleGraph (Fin m), ∃ S : Finset (Fin m),
      S.card = k ∧
        (SimpleGraph.IsClique G (↑S : Set (Fin m)) ∨
         SimpleGraph.IsClique (Gᶜ) (↑S : Set (Fin m)))}
  ∃ c : ℝ, 0 < c ∧ ∃ n₀ : ℕ, 0 < n₀ ∧
    ∀ n : ℕ, n₀ ≤ n →
      1 + c ≤ (ramsey (n + 1) : ℝ) / (ramsey n : ℝ)
)
