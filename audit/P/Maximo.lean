import Enlace
namespace Auditoria

-- Estado resumido de cada bloque. f es su lado mayor.
structure Shape where
  level : Nat
  f : Nat

def stepP (X Y H : Shape) : Prop :=
  X.level < Y.level ∨
    (X.f ≤ 11 ∧ ((X.level = Y.level ∧ 12 ≤ Y.f) ∨
                   (X.level = H.level ∧ 12 ≤ H.f)))

def rankP (X : Shape) := 2*X.level + (if 12 ≤ X.f then 1 else 0)

theorem advanceP (X Y H : Shape) (h : stepP X Y H) :
    rankP X < rankP Y ∨ rankP X < rankP H := by
  unfold stepP at h
  unfold rankP
  by_cases hx : 12 ≤ X.f <;> by_cases hy : 12 ≤ Y.f <;> by_cases hh : 12 ≤ H.f <;>
    simp only [hx,hy,hh,if_true,if_false] <;> omega

def cycleP (B : Fin 8 → Shape) : Prop :=
  ∀ i, stepP (B i) (B (nextIdx i)) (B (hIdx i))

theorem noCycleP (B : Fin 8 → Shape) (h : cycleP B) : False := by
  have rise (i : Fin 8) := advanceP _ _ _ (h i)
  let s := fun i => rankP (B i)
  have up (i : Fin 8) : ∃ j, s i < s j := by
    rcases rise i with a|a
    · exact ⟨nextIdx i, a⟩
    · exact ⟨hIdx i, a⟩
  have largest (l : List (Fin 8)) : ∃ i, ∀ j ∈ l, s j ≤ s i := by
    induction l with
    | nil => exact ⟨0, by simp⟩
    | cons a l ih =>
      obtain ⟨b,hb⟩ := ih
      by_cases e : s a ≤ s b
      · refine ⟨b, fun j hj => ?_⟩
        rcases List.mem_cons.mp hj with rfl|h'
        · exact e
        · exact hb j h'
      · refine ⟨a, fun j hj => ?_⟩
        rcases List.mem_cons.mp hj with rfl|h'
        · exact Nat.le_refl _
        · have := hb j h'
          omega
  obtain ⟨i,hi⟩ := largest (List.finRange 8)
  obtain ⟨j,hj⟩ := up i
  have allj : ∀ k : Fin 8, k ∈ List.finRange 8 := by decide +kernel
  exact Nat.not_lt.mpr (hi j (allj j)) hj

theorem conditionalP (n masses odd₈ odd₇ rest : Nat)
    (hsize : n ≤ 2*masses+1) (hsum : masses = odd₈ + odd₇ + rest)
    (base : rest ≤ 55)
    (small : 66 ≤ odd₇ → Nonempty (Row true))
    (large : 136 ≤ odd₈ →
      ∃ r : Row false, equalSizes r → ∃ B : Fin 8 → Shape, cycleP B) :
    n ≤ 511 := by
  have a : odd₇ < 66 := by
    apply Nat.lt_of_not_ge
    intro h
    obtain ⟨r⟩ := small h
    exact exclude66 r
  have b : odd₈ < 136 := by
    apply Nat.lt_of_not_ge
    intro h
    obtain ⟨r,hr⟩ := large h
    obtain ⟨B,hB⟩ := hr (force136 r)
    exact noCycleP B hB
  omega
#print axioms noCycleP
#print axioms conditionalP
end Auditoria
