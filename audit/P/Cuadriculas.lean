import Std
namespace Auditoria
-- Si cs guarda los coeficientes en orden ascendente, step c cs
-- corresponde al producto por 1 + c T.
def step (c : Int) (cs : List Int) : List Int :=
  List.zipWith (fun a b => a+c*b) (cs ++ [0]) (0::cs)
def times (c : Int) : Nat → List Int → List Int
  | 0, xs => xs
  | n+1, xs => times c n (step c xs)
def poly (p q : Nat) := times (-1) q (times 1 p [1])

def coeff (a b k : Nat) : Int := ((poly a b)[k]?).getD 0

theorem interior :
    coeff 15 1 4 = 910 ∧
    (List.range 7).all (fun r =>
      ((poly (10+r) 4).drop 1 |>.take 5).all (· != 0)) = true := by
  decide +kernel

def checkGrid (i j : Nat) : Bool :=
  let f := i+j
  let r := if j=2 then 2 else if j≤4 then 1 else 0
  let b := 2*r+1
  let a := 34-f-b
  let qd := if i=5 then 21 else if i=6 then 19 else 16
  (qd+5-j ≤ a) && (coeff a b (16-f) != 0)

theorem exterior :
    (List.range 3).all (fun t =>
      (List.range 8).all (fun j =>
        let i := 5+t
        !(j ≤ i && 9 ≤ i+j && i+j ≤ 13) || checkGrid i j)) = true := by
  decide +kernel

theorem bound18 (own other : Nat) (h : own ≤ 5)
    (split : 0 < own → 0 < other → other ≤ 13)
    (foreign : other ≤ 18) : own + other ≤ 18 := by
  by_cases a : 0 < own
  · by_cases b : 0 < other
    · have c := split a b
      omega
    · omega
  · omega
#print axioms interior
#print axioms exterior
#print axioms bound18
end Auditoria
