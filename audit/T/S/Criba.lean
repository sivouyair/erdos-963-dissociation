import Std
namespace NotaS
def cap : Nat → Nat
  | 8 => 9 | 9 => 5 | 10 => 4 | 11 => 3 | 12 => 0 | 13 => 0 | _ => 32
def ok (a b c : Nat) : Bool :=
  !(c ≥ 6 && b > cap a) &&
  !(a == 12 && c ≥ 2 && b > 3) &&
  !(a == 12 && c == 1 && b > 10) &&
  !(a == 11 && c ≥ 3 && b > 9) &&
  !(a == 11 && c ≥ 4 && b > 7)
def cycle (a b c d : Nat) := ok a b c && ok b c d && ok c d a && ok d a b
def table := (List.range 13).all fun a => (List.range (a+1)).all fun b =>
  (List.range (a+1)).all fun c =>
    let d := 32-(a+b+c)
    !(a+b+c+d == 32 && d ≤ a && cycle a b c d) ||
      (a == 8 && b == 8 && c == 8 && d == 8)
def big := (List.range 14).all fun u => (List.range 14).all fun v =>
  u < 8 || v < 8 || u+v < 20 || u+v+cap u+cap v < 32
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
theorem bigTest : big = true := by decide +kernel
theorem checked : table = true := by decide +kernel
theorem uniform (a b c d : Nat) (ha : a ≤ 12) (hb : b ≤ a) (hc : c ≤ a)
    (hd : d ≤ a) (s : a+b+c+d=32) (h : cycle a b c d = true) :
    a=8 ∧ b=8 ∧ c=8 ∧ d=8 := by
  have i := List.all_eq_true.mp checked a (List.mem_range.mpr (by omega))
  have j := List.all_eq_true.mp i b (List.mem_range.mpr (by omega))
  have k := List.all_eq_true.mp j c (List.mem_range.mpr (by omega))
  have e : 32-(a+b+c) = d := by omega
  simpa [e,s,hd,h,and_assoc] using k
#print axioms uniform
#print axioms bigTest
end NotaS
