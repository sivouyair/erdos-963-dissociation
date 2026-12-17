import Std

/-! Criba numérica relajada. Las desigualdades que la definen son hipótesis
matemáticas. No se supone que un superviviente sea realizable. -/
namespace Auditoria
def k3 (n : Nat) : Nat :=
  match n with
  | 14 => 50 | 15 => 39 | 16 => 33 | 17 => 29 | 18 => 14
  | 19 | 20 => 10 | 21 => 6 | 22 => 2 | _ => 200

def k4 (n : Nat) : Nat :=
  match n with
  | 14 => 21 | 15 => 17 | 16 => 16 | 17 => 11 | 18 => 10
  | 19 | 20 | 21 | 22 => 5 | _ => 57 - n

def best (n cap : Nat) (f : Nat → Nat → Nat) : Nat :=
  (List.range (cap + 1)).foldl (fun m u =>
    if u < n ∧ n-u ≤ u then max m (f u (n-u)) else m) 0

def i3 (n : Nat) := best n 22 fun u v => k3 u + k3 v
def j4 (n : Nat) := best n 22 fun u v => k4 u + k4 v
def before (n : Nat) :=
  best n 44 fun u v =>
    if 27 ≤ v then (44-u) + (44-v) else
    best u 22 fun f w =>
      let q := 44-u
      let r := if 14 ≤ w ∧ 15 ≤ f then
          min q ((19-f) + (if w=14 then 6 else 19-w)) else q
      let r := if 17 ≤ f ∧ 13 ≤ w then min r (19-f) else r
      let r := if 19 ≤ f then min r (18-w) else r
      let r := if 21 ≤ f then 0 else r
      let s := if 25 ≤ v then 22 else if 23 ≤ v then 28 else 200
      r + min s (if 7 ≤ w then 60 + k4 f - (w+v) else 86-v)

def g7 (a b c d : Nat) : Bool :=
  !(a ≥ 23 && c ≥ 2) && !(a ≥ 26 && c > 0) && !(a ≥ 39 && d > 0) &&
  !(a ≥ 27 && d > 0 && a+d > 43) && !(a ≥ 36 && b > i3 a) &&
  !(a ≥ 21 && c ≥ 13 && b > 5) && !(a == 18 && c ≥ 16 && b > 13) &&
  !(a == 20 && c ≥ 14 && b > 10) && !(a == 19 && c ≥ 15 && b > 10)

def g8 (a b c d : Nat) : Bool :=
  !(a ≥ 45 && c > 8) && !(a ≥ 46 && c > max 1 (53-a)) &&
  !(a ≥ 53 && c > 0) &&
  !(a ≥ 80 && b > best a 44 (fun u v => i3 u + i3 v)) &&
  !(a ≥ 54 && d > before a)

abbrev Check := Nat → Nat → Nat → Nat → Nat → Nat → Nat → Bool
def f7 : Check := fun a b c _ x y z =>
  let h := c-z
  let v := a-x
  if c < 2 then true else
  if v = 0 then
    !(a ≥ 19 && b > y && z > 0 && b-y+z > 6) &&
    !(a ≥ 18 && z ≥ 2 && y > k3 a) &&
    !(a ≥ 15 && b > y && (h > 0 || a+c ≥ 32))
  else if x < 8 ∨ v < 2 then true else
    !(c ≥ 12 && x ≥ 11 && b > ((if x=11 then 18 else if x=12 then 14 else 8) - v)) &&
    !(x ≥ 11 && (h > 0 || c+v ≥ 19) && y > 0) &&
    !(x == 13 && c+v ≥ 17 && y > 0) &&
    !((h ≥ 6 || z+v > 18) && y > (if x=8 then 9 else if x≤10 then 5 else if x≤12 then 3 else 0))

def part (f w h : Nat) : Nat :=
  if w < 17 then 200 else if f ≥ 21 then 9 else
  if f ≥ 18 ∧ f+w+h ≥ 78 then k3 f else 200

def f8 : Check := fun a b c d x y z =>
  let h := c-z
  let v := a-x
  if c ≤ 8 then !(v == 0 && a ≥ 45 && b > y) else
  if v = 0 then
    !(a ≥ 23 && b > y && (h > 8 || (a ≥ 27 && z > 0 && b-y+z > j4 a + 1)
                            || (a ≥ 30 && h > 1))) &&
    !(a ≥ 36 && z ≥ 2 && y > i3 a) &&
    !(a ≥ 40 && a+h ≥ 77 && h ≥ 34 && y ≥ 22) &&
    !(a ≥ 39 && a+h ≥ 76 && h ≥ 34 &&
      y > best a 22 (fun i j => part i j h + part j i h))
  else if v < 7 then true else
    !(x == 20 && v ≥ 20 && v+z ≥ 42 && y > 15) &&
    !(d ≥ 9 && x == 17 && y ≥ 18 && (h ≥ 22 || (z > 0 && h ≥ 18)) && b > y) &&
    !(x ≥ 18 && h ≥ (if x ≥ 21 then 9 else 34-x) && y > k3 x) &&
    !(x ≥ 14 && (h ≥ 22 || v+z ≥ 61) && y > k3 x) &&
    !(x ≥ 15 && v ≥ 8 && v+z ≥ 50 && z ≥ 14 && y > k3 x) &&
    !(x ≥ 21 && z ≥ 3 && v+z ≥ 33 && (v ≥ 17 || h > 0) && y > 9)

def sides (small : Bool) (a c : Nat) :=
  let bound := if small then (if c ≥ 2 then 13 else 26) else (if c ≥ 9 then 22 else 44)
  (List.range (a+1)).filter fun x => x == 0 || x == a || max x (a-x) ≤ bound

def pair (f : Check) (a b c d x y z : Nat) : Bool :=
  f a b c d x y z && f a b c d (a-x) (b-y) (c-z)

def uniform (a b c d x y z t : Nat) : Bool :=
  a == 34 && b == 34 && c == 34 && d == 34 &&
  x == 17 && y == 17 && z == 17 && t == 17

def search (small : Bool) : Bool :=
  let n := if small then 66 else 136
  let cap := if small then 44 else 88
  let g := if small then g7 else g8
  let f := if small then f7 else f8
  (List.range (cap+1)).any fun a =>
  (List.range (a+1)).any fun b =>
  (List.range (a+1)).any fun c =>
    let d := n - (a+b+c)
    a+b+c+d == n && d ≤ a && g a b c d && g b c d a && g c d a b && g d a b c &&
      (let A := sides small a c
       let B := sides small b d
       let C := sides small c a
       let D := sides small d b
       A.any fun x => C.any fun z => B.any fun y =>
         pair f a b c d x y z &&
         D.any fun t => pair f b c d a y z t && pair f c d a b z t (a-x) &&
           pair f d a b c t (a-x) (b-y) && (small || !(uniform a b c d x y z t)))

theorem no66 : search true = false := by native_decide
theorem only136 : search false = false := by native_decide
#print axioms no66
#print axioms only136
end Auditoria
