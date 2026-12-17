import Hexagono
namespace NotaS

def qs : List (List Int) := [[0,1,2,4,7],[5,8,10,11,12],[2,5,7,8,9],[3,4,5,7,10],
   [0,1,3,6,12],[0,6,9,11,12],[0,1,2,4,12],[0,8,10,11,12]]
def qs4 : List (List Int) := [[0,1,2,4,7],[2,6,8,9,10],[5,8,10,11,12],[0,1,2,5,12]]
def d2 (t : List Int) := sums 2 t ++ t.flatMap (fun x =>
  (t.filter (· != x)).map fun y => t.sum-x-2*y)
def d3 (t : List Int) := t.flatMap (fun x => t.map fun y => t.sum-x-y)
def d4 (t : List Int) := t.map fun x => t.sum-x
def mask (bias : Int) (u : List Int) : Nat :=
  u.foldl (fun m x => m ||| (1 <<< (bias+x).toNat)) 0
def rows (first : Bool) := qs.map fun t =>
  (t.sum, mask 60 (if first then d3 t else d4 t), mask 36 ((d2 t).map Int.neg))
def upto : Nat → Nat → Bool
  | 0, m => m == 0
  | n+1,m => upto n (m &&& (m-1))
def checkMasks (first : Bool) : Bool :=
  let r := rows first
  (List.range 110).all fun i =>
    let m := r.foldl (fun bits p =>
      if first && p.1 == (i : Int)-24 then bits
      else bits &&& (p.2.1 ||| (p.2.2 <<< i))) ((1 <<< 158)-1)
    upto (if first then 8 else 5) m
def validQ (t : List Int) := t.length == 5 && t.eraseDups.length == 5 &&
  t.all (fun x => 0 ≤ x && x ≤ 12) && free 2 t

set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
theorem quints : ((qs ++ qs4).all validQ) = true := by decide +kernel
theorem fourTest :
    (pick 2 qs4).all (fun p => (mask 0 (d4 p[0]!) &&& mask 0 (d4 p[1]!)) == 0) = true ∧
    (mask 12 (d3 qs4[0]!) &&& mask 12 (d3 qs4[1]!)) = 0 ∧
    (mask 12 (d3 qs4[2]!) &&& mask 12 (d3 qs4[3]!)) = 0 := by decide +kernel
theorem eightTest : checkMasks true = true := by decide +kernel
theorem fiveTest : checkMasks false = true := by decide +kernel
#print axioms quints
#print axioms fourTest
#print axioms eightTest
#print axioms fiveTest
end NotaS
