import Mathlib

private noncomputable def distanceMultiset {V : Type*} (G : SimpleGraph V) (S : Finset V)
    (v : V) : Multiset ℕ :=
  S.val.map (G.dist v)

/-- The class of v under distance-multiset equality in the complement of S. -/
private noncomputable def outsideClass {V : Type*} [Fintype V] (G : SimpleGraph V)
    (S : Finset V) (v : V) : Finset V := by
  classical
  exact (Finset.univ \ S).filter fun w => distanceMultiset G S w = distanceMultiset G S v

/-- Every finite simple connected graph of order at least three has a nonempty proper
set whose outside distance-multiset classes all contain at least two vertices.
Fin n gives a labeling of an arbitrary graph of order n. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 3 ≤ n → ∀ G : SimpleGraph (Fin n), G.Connected →
    ∃ S : Finset (Fin n), S.Nonempty ∧ S ≠ Finset.univ ∧
      ∀ v : Fin n, v ∉ S → 2 ≤ (outsideClass G S v).card
