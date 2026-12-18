import Std
namespace NotaT
def edge (x a b c : Int) : Prop := x=a ∨ x=b ∨ x=c
def vertex (x a b c : Int) : Prop :=
  x=0 ∨ edge x a b c ∨ edge x (a+b) (b+c) (a+c) ∨ x=a+b+c
def Core (x a b c : Int) := vertex (x-(a+b+c)) a b c
-- Los valores restantes de la primera estrella y de su reflejo.
def rest (x a b c : Int) : Prop :=
  x=0 ∨ ∃ u, edge u a b c ∧ (x=a+b+c-u ∨ x=2*(a+b+c)-2*u)
theorem cube (x a b c : Int) (ha : 0<a) (hb : a<b) (hc : b<c) (ne : c≠a+b)
    (left : Core x a b c ∨ rest x a b c)
    (right : Core x a b c ∨ rest (3*(a+b+c)-x) a b c) :
    (Core x a b c ∨ 2*x=3*(a+b+c)) ∧ a+b+c ≤ x ∧ x ≤ 2*(a+b+c) := by
  by_cases h : Core x a b c
  · refine ⟨Or.inl h, ?_⟩
    unfold Core vertex edge at h
    omega
  · have l := left.resolve_left h
    have r := right.resolve_left h
    unfold rest edge at l r
    rcases l with e|⟨u,eu,hu⟩ <;> rcases r with f|⟨v,ev,hv⟩ <;> omega

theorem bound (n e o : Nat) (size : n=e+o) (even : e≤24) (odd : o≤31) : n≤55 := by omega
#print axioms cube
#print axioms bound
end NotaT
