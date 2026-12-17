import Std

/-! Lema modular sobre listas de enteros. No usa la criba ni native_decide. -/
namespace Auditoria
def modulus (k : Nat) : Int := Int.ofNat (2^k)
def hit (k : Nat) (r x : Int) : Bool := x % modulus k == r % modulus k
def count (l : List Int) (k : Nat) (r : Int) := l.countP (hit k r)

theorem refinement {i j : Nat} (h : i ≤ j) (r x : Int)
    (e : hit j r x = true) : hit i r x = true := by
  have a : modulus i ∣ modulus j := Int.ofNat_dvd.mpr (Nat.pow_dvd_pow 2 h)
  simp only [hit, beq_iff_eq] at e ⊢
  rw [← Int.emod_emod_of_dvd x a, ← Int.emod_emod_of_dvd r a, e]

theorem monotone {i j : Nat} (h : i ≤ j) (l : List Int) (r : Int) :
    count l j r ≤ count l i r := by
  unfold count
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.countP_cons, List.countP_cons]
    by_cases hx : hit j r x = true
    · rw [if_pos hx, if_pos (refinement h r x hx)]
      omega
    · rw [if_neg hx]
      omega

def cover (l : List Int) (k : Nat) (r s : Int) : Prop :=
  ∀ x ∈ l, hit k r x = true ∨ hit k s x = true

theorem covered (l : List Int) (k : Nat) (r s : Int) (h : cover l k r s) :
    l.length ≤ count l k r + count l k s := by
  unfold count
  induction l with
  | nil => simp
  | cons x xs ih =>
    have a := ih (fun t ht => h t (List.mem_cons_of_mem x ht))
    have b := h x (by simp)
    rw [List.countP_cons, List.countP_cons, List.length_cons]
    rcases b with b|b
    · rw [if_pos b]; omega
    · rw [if_pos b]; omega

structure Block where
  xs : List Int
  size : xs.length = 17
  level : Nat
  common : ∃ r, ∀ x ∈ xs, hit level r x = true
  cap : ∀ r, count xs (level+1) r ≤ 11

theorem crowded (B : Block) (k : Nat) (s : Int) (h : 12 ≤ count B.xs k s) :
    k ≤ B.level ∧ count B.xs k s = 17 := by
  have a : k ≤ B.level := by
    apply Classical.byContradiction
    intro hk
    have b := monotone (i:=B.level+1) (j:=k) (by omega) B.xs s
    have c := B.cap s
    omega
  obtain ⟨r,hr⟩ := B.common
  have e : s % modulus k = r % modulus k := by
    apply Classical.byContradiction
    intro ne
    have z : count B.xs k s = 0 := by
      apply List.countP_eq_zero.mpr
      intro x hx hx'
      have b := refinement a r x (hr x hx)
      simp only [hit, beq_iff_eq] at b hx'
      exact ne (hx'.symm.trans b)
    omega
  refine ⟨a, ?_⟩
  rw [← B.size]
  apply List.countP_eq_length.mpr
  intro x hx
  have b := refinement a r x (hr x hx)
  simp only [hit, beq_iff_eq] at b ⊢
  exact b.trans e.symm

-- La primera clase reúne los valores que omiten el punto variable.
def direct (Y : Block) (k : Nat) : Prop :=
  ∃ r s, cover Y.xs k r s ∧ count Y.xs k r ≤ 5
def failed (H : Block) (k : Nat) : Prop :=
  ∃ r s, cover H.xs k r s ∧ count H.xs k r ≤ 5 ∧ count H.xs k s ≤ 16

theorem noFailure (H : Block) (k : Nat) : ¬ failed H k := by
  rintro ⟨r,s,h,b,c⟩
  have e := covered _ _ _ _ h
  have sz := H.size
  have g := crowded H k s (by omega)
  omega

theorem increase (X Y H : Block)
    (a : direct Y (X.level+1) ∨ failed H (X.level+1)) : X.level < Y.level := by
  rcases a with ⟨r,s,h,b⟩|f
  · have e := covered _ _ _ _ h
    have sz := Y.size
    exact (crowded Y (X.level+1) s (by omega)).1
  · exact False.elim (noFailure _ _ f)

def nextIdx (i : Fin 8) : Fin 8 := ⟨(i.val+1)%8, by omega⟩
def hIdx (i : Fin 8) : Fin 8 := ⟨(i.val+6)%8, by omega⟩
def RingData (B : Fin 8 → Block) :=
  ∀ i, direct (B (nextIdx i)) ((B i).level+1) ∨ failed (B (hIdx i)) ((B i).level+1)

theorem noCycle (B : Fin 8 → Block) (h : RingData B) : False := by
  have rise (i : Fin 8) := increase (B i) (B (nextIdx i)) (B (hIdx i)) (h i)
  have a : (B 0).level < (B 1).level := rise 0
  have b : (B 1).level < (B 2).level := rise 1
  have c : (B 2).level < (B 3).level := rise 2
  have d : (B 3).level < (B 4).level := rise 3
  have e : (B 4).level < (B 5).level := rise 4
  have f : (B 5).level < (B 6).level := rise 5
  have g : (B 6).level < (B 7).level := rise 6
  have j : (B 7).level < (B 0).level := rise 7
  omega
#print axioms noCycle
end Auditoria
