import Mathlib.Computability.DFA


/-- A reset word sends all states to the same state. -/
def FernauRystsovResetPrefixTarget.Resets {α σ : Type*} (A : DFA α σ) (w : List α) : Prop :=
  ∀ p q, A.evalFrom p w = A.evalFrom q w

/-- The word resets the automaton and has minimum length among its reset words. -/
def FernauRystsovResetPrefixTarget.IsShortestReset {α σ : Type*} (A : DFA α σ) (w : List α) : Prop :=
  FernauRystsovResetPrefixTarget.Resets A w ∧ ∀ x, FernauRystsovResetPrefixTarget.Resets A x → w.length ≤ x.length



/-- Fernau–Rystsov, §7, fourth bullet, on a shortest prefix for the first factor. -/
def wishpool_target_prop : Prop :=
  ∀ k m n : ℕ, 0 < k → 0 < m → 0 < n →
    ∀ (A : DFA (Fin k) (Fin m)) (B : DFA (Fin k) (Fin n)),
      (∃ r, FernauRystsovResetPrefixTarget.Resets A r) → (∃ r, FernauRystsovResetPrefixTarget.Resets B r) →
      ∃ u v : List (Fin k), FernauRystsovResetPrefixTarget.IsShortestReset A u ∧ FernauRystsovResetPrefixTarget.IsShortestReset (A.inter B) (u ++ v)
