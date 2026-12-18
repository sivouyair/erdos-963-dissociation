import Std
namespace NotaS

def pick {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::l => (pick k l).map (a :: ·) ++ pick (k+1) l

def sums (k : Nat) (q : List Int) := (pick k q).map List.sum
def free (k : Nat) (q : List Int) : Bool := (sums k q).length == (sums k q).eraseDups.length
def hex (a b : Int) := [-a-b,-b,-a,0,a,b,a+b]
def gap (u v : Int) : Int := (u-v).natAbs
def gaps (q : List Int) := ((pick 2 q).map fun p => gap p[0]! p[1]!) ++
  ((sums 2 q).map fun v => gap q.sum (2*v))
def plus (q : List Int) := sums 2 q ++ q.map (fun x => q.sum-2*x)

def allowed (a b d s : Int) : Bool :=
  s == 0 || (d != 0 && ((hex a b).any fun x => s+d == 2*x || s-d == 2*x)) ||
  (b == 2*a && (d == 6*a || d == 8*a) && s.natAbs == a.natAbs) ||
  (b == 3*a && d == 5*a && s.natAbs == (4*a).natAbs)

-- Para una distancia ausente de todas las listas se usa el marcador cero.
def checkRow (a b : Int) : Bool :=
  let rows := ((pick 4 (hex a b)).filter (free 2)).map fun q => (gaps q, plus q)
  let ds := (rows.flatMap Prod.fst).eraseDups
  (0 :: ds).all fun d =>
    if [a,b,a+b].contains d || (b == 2*a && 1 ≤ d && d ≤ 5) then true
    else
      match (rows.filter fun p => !(p.1.contains d)).map Prod.snd with
      | [] => false
      | r::rs => r.all fun s => allowed a b d s || rs.any (fun l => !(l.contains s))

def samples := ((List.range 9).flatMap fun b => ((List.range b).filter fun a =>
   0 < a && Nat.gcd a b == 1).map fun a => (a,b)) ++ [(1,11)]

set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
theorem countRows : samples.length = 22 := by decide +kernel
theorem hexTable : (samples.all fun p => checkRow p.1 p.2) = true := by decide +kernel
#print axioms hexTable
end NotaS
