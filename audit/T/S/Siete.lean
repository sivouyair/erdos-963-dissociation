import Hexagono
namespace NotaS
def extra (a b : Int) : Bool :=
  let p := [-a-b,-b,-a,a]
  let h := p.map fun x => p.sum-x
  let idx : List (List Nat) := [[0,1,2,4],[0,1,2,5],[0,4,5,6],[1,4,5,6],[2,3,4,6],[2,4,5,6]]
  let quads := idx.map fun iset => iset.map fun i => (hex a b)[i]!
  let rows := (quads.filter (free 2)).map fun q => (q.sum, plus q)
  free 2 p && h.all (fun x => !(h.contains (-x))) &&
    (plus p).all (fun x => !((plus p).contains (-x)) || x == 0 || x.natAbs == a.natAbs) &&
    (rows.map Prod.fst).eraseDups.length ≥ 2 &&
    ((rows.flatMap Prod.snd).eraseDups.filter fun u =>
      ((rows.filter fun q => !(q.2.contains u)).map Prod.fst).eraseDups.length ≤ 1).length ≤ 3
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
theorem extraTable : (samples.all fun p => extra p.1 p.2) = true := by decide +kernel
#print axioms extraTable
end NotaS
