import Hexagono
namespace NotaS

def evens : List Int := [-6,-4,-2,0,2,4,6]
def odds : List Int := [-9,-7,-5,-3,-1,1,3,5,7,9]
def middle : List Int := [-5,-3,-1,1,3,5]
def witnesses : List (List Int) := [
  [-6,-4,-2,2,-5,9], [-6,-2,4,6,-9,5], [-6,-4,-2,2,-3,9],
  [-4,-2,0,-7,-1,7], [-2,2,4,6,-9,3], [-6,-4,-2,-5,1,7],
  [-6,0,6,-7,-5,-3], [-6,0,6,3,5,7], [-4,4,6,-7,-1,5]]
def covers (v : List Int) : Bool :=
  witnesses.any fun w => w.all fun x => evens.contains x || v.contains x
def progression := evens ++ middle
def longGap := ([0,1,2,4] : List Int)

set_option maxHeartbeats 10000000
set_option maxRecDepth 8000

theorem valid : (witnesses.all fun w => w.length == 6 &&
    w.eraseDups.length == 6 && free 3 w) = true := by decide +kernel
theorem cover : ((pick 6 odds).length = 210 ∧
    (pick 6 odds).filter (fun v => !(covers v)) = [middle]) := by decide +kernel
theorem sharp : ((pick 6 progression).length = 1716 ∧
    (pick 6 progression).any (free 3) = false) := by decide +kernel
theorem shift : free 2 longGap = true ∧ (gaps longGap).contains 6 = false ∧
    ((plus longGap).all fun x => -1 ≤ x && x ≤ 7) = true := by decide +kernel
#print axioms valid
#print axioms cover
#print axioms sharp
#print axioms shift
end NotaS
