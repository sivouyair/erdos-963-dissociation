import Recuento
import Ciclo
namespace Auditoria
/- Una fila admisible relaciona el vector de ocho tamaños con cada prueba
numérica, sin usar el resultado de search como hipótesis. -/
structure Row (small : Bool) where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  x : Nat
  y : Nat
  z : Nat
  t : Nat
  total : a+b+c+d = (if small then 66 else 136)
  upper : a ≤ (if small then 44 else 88)
  hb : b ≤ a
  hc : c ≤ a
  hd : d ≤ a
  ga : (if small then g7 else g8) a b c d = true
  gb : (if small then g7 else g8) b c d a = true
  gc : (if small then g7 else g8) c d a b = true
  gd : (if small then g7 else g8) d a b c = true
  hx : x ∈ sides small a c
  hy : y ∈ sides small b d
  hz : z ∈ sides small c a
  ht : t ∈ sides small d b
  pa : pair (if small then f7 else f8) a b c d x y z = true
  pb : pair (if small then f7 else f8) b c d a y z t = true
  pc : pair (if small then f7 else f8) c d a b z t (a-x) = true
  pd : pair (if small then f7 else f8) d a b c t (a-x) (b-y) = true

def equalSizes {s : Bool} (r : Row s) :=
  uniform r.a r.b r.c r.d r.x r.y r.z r.t = true

theorem found {s : Bool} (r : Row s) (h : s = true ∨ ¬equalSizes r) :
    search s = true := by
  have sub : (if s then 66 else 136) - (r.a+r.b+r.c) = r.d := by
    rw [← r.total]; omega
  unfold search
  apply List.any_eq_true.mpr
  refine ⟨r.a, List.mem_range.mpr (Nat.lt_succ_of_le r.upper), ?_⟩
  apply List.any_eq_true.mpr
  refine ⟨r.b, List.mem_range.mpr (Nat.lt_succ_of_le r.hb), ?_⟩
  apply List.any_eq_true.mpr
  refine ⟨r.c, List.mem_range.mpr (Nat.lt_succ_of_le r.hc), ?_⟩
  simp only [sub, r.ga, r.gb, r.gc, r.gd, r.hd, decide_true, r.total, beq_self_eq_true,
    Bool.true_and, Bool.and_true]
  apply List.any_eq_true.mpr
  refine ⟨r.x,r.hx, List.any_eq_true.mpr ⟨r.z,r.hz,List.any_eq_true.mpr ⟨r.y,r.hy,?_⟩⟩⟩
  rw [r.pa, Bool.true_and]
  apply List.any_eq_true.mpr
  refine ⟨r.t,r.ht,?_⟩
  simp only [r.pb, r.pc, r.pd, Bool.true_and, Bool.or_eq_true, Bool.not_eq_true']
  unfold equalSizes at h
  simpa using h

theorem exclude66 (r : Row true) : False := by
  have h := found r (.inl rfl)
  rw [no66] at h
  contradiction

theorem force136 (r : Row false) : equalSizes r := by
  apply Classical.byContradiction
  intro h
  have t := found r (.inr h)
  rw [only136] at t
  contradiction

/- Hipótesis pendientes: una configuración de tamaño excesivo produce los
datos indicados. Las dos implicaciones codifican la reducción matemática,
no su demostración. Los tamaños se normalizan después de cada división. -/
theorem conditional (n masses odd₈ odd₇ rest : Nat)
    (hsize : n ≤ 2*masses+1) (hsum : masses = odd₈ + odd₇ + rest)
    (base : rest ≤ 55)
    (small : 66 ≤ odd₇ → Nonempty (Row true))
    (large : 136 ≤ odd₈ →
      ∃ r : Row false, equalSizes r → ∃ B : Fin 8 → Block, RingData B) :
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
    exact noCycle B hB
  omega
#print axioms exclude66
#print axioms force136
#print axioms conditional
end Auditoria
