import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Finset.Card
import Mathlib.SetTheory.Cardinal.Finite

/-- Ma's unrestricted seven-element distinct-powers question from Section 9. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (A : Finset G),
    A.card = 7 →
    (∀ (x : G) (k : ℕ), 2 ≤ k → k ≤ 8 → orderOf x ≠ k) →
    ∃ a : Fin 7 ≃ {x : G // x ∈ A},
      Function.Injective (fun i : Fin 7 => (a i : G) ^ (i.val + 1))
