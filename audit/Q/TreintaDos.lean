import Std
namespace NotaQ

-- Cota sobre la intersección de las formas de grado 3 en quintetos libres.
def cap : Nat → Nat
  | 8 => 9 | 9 => 5 | 10 => 4 | 11 => 3 | 12 => 2 | 13 => 0 | _ => 32

def pass (a b c d : Nat) : Bool :=
  !(a ≥ 14 && c > 0) &&
  !(a ≥ 12 && c ≥ 2 && b > 3) &&
  !(a == 11 && c ≥ 5 && b > 8) &&
  !(a ≥ 14 && d > 6) &&
  !(a == 15 && d > 4) &&
  !(a ≥ 16 && d > 0 && a+d > 19) &&
  !(a ≥ 12 && c > 0 && b > 10) &&
  !((a ≥ 13 && b ≥ 12) || (a ≥ 12 && b ≥ 13)) &&
  !(c ≥ 6 && 8 ≤ a && a ≤ 13 && b > cap a) &&
  !(21 ≤ a && a+b ≥ 32) &&
  !(a == 11 && 2 ≤ c && c ≤ 4 && b+c > 13) &&
  !(a == 10 && 3 ≤ c && c ≤ 5 && b+c > 14)

def cycle (a b c d : Nat) : Bool :=
  pass a b c d && pass b c d a && pass c d a b && pass d a b c

def target (a b c d : Nat) : Prop :=
  a=8 ∧ b=8 ∧ c=8 ∧ d=8

instance (a b c d : Nat) : Decidable (target a b c d) := by unfold target; infer_instance

def small : Bool :=
  (List.range 27).all fun a =>
  (List.range (a+1)).all fun b =>
  (List.range (a+1)).all fun c =>
    let d := 32-(a+b+c)
    !(a+b+c+d == 32 && d ≤ a && cycle a b c d) || decide (target a b c d)

theorem checked32 : small = true := by native_decide

theorem uniform32 {a b c d : Nat} (ha : a ≤ 26) (hb : b ≤ a) (hc : c ≤ a)
    (hd : d ≤ a) (sum : a+b+c+d=32) (ok : cycle a b c d = true) : target a b c d := by
  have h := List.all_eq_true.mp checked32 a (List.mem_range.mpr (by omega))
  have h' := List.all_eq_true.mp h b (List.mem_range.mpr (by omega))
  have q := List.all_eq_true.mp h' c (List.mem_range.mpr (by omega))
  have e : 32-(a+b+c) = d := by omega
  simpa only [e,sum,beq_self_eq_true,hd,decide_true,ok,Bool.true_and,Bool.not_true,
    Bool.false_or,decide_eq_true_eq] using q

theorem survive : cycle 8 8 8 8 = true := by decide +kernel

-- Una clase de tamaño a >= 21 se parte en u,v <= 13.
def doubleCap : Bool := (List.range 14).all fun u =>
  (List.range 14).all fun v => u+v < 21 || u+v+cap u+cap v < 32
theorem largeCap : doubleCap = true := by decide +kernel

theorem capProof {u v b : Nat} (hu : u ≤ 13) (hv : v ≤ 13)
    (h : 21 ≤ u+v) (hb : b ≤ cap u + cap v) : u+v+b < 32 := by
  have step := List.all_eq_true.mp largeCap u (List.mem_range.mpr (by omega))
  have p := List.all_eq_true.mp step v (List.mem_range.mpr (by omega))
  simp at p
  omega

theorem total55 {n e o : Nat} (sum : n=e+o) (he : e ≤ 24) (ho : o ≤ 31) :
    n ≤ 55 := by omega
#print axioms uniform32
#print axioms survive
#print axioms capProof
#print axioms total55
end NotaQ
