import Diametro
namespace NotaR

-- Las 15 formas sobre un quinteto. Los coeficientes se definen
-- mediante la lista de cinco puntos, sin suponer un orden creciente.
def DegreeThree (t : List Int) (z : Int) : Prop :=
  (∃ x ∈ t, z = t.sum - 2*x) ∨
  (∃ x ∈ t, ∃ y ∈ t, x ≠ y ∧ z = t.sum - x - y)

def Common (A : Block) (z : Int) : Prop :=
  ∀ t : List Int, t.length = 5 → t.Nodup → (∀ x ∈ t, A.member x) →
    PairsQ t → DegreeThree t z
where
  PairsQ (t : List Int) := ∀ a ∈ t, ∀ b ∈ t, ∀ c ∈ t, ∀ d ∈ t,
    a ≠ b → c ≠ d → a+b=c+d → a=c ∨ a=d

def ContainsNext (A B : Block) := ∀ y, B.member y → Common A (-y)

-- Alternativas de la clasificación. En el caso con nueve valores,
-- la única aportación adicional es el centro de la progresión.
def Shape (A : Block) :=
  ∀ z, Common A z → (∃ x, A.member x ∧ z=x+A.lo+A.hi) ∨
    2*z=3*(A.lo+A.hi)

theorem fromShape {A B : Block} (shape : Shape A) (h : ContainsNext A B) :
    Step A B := by
  intro y hy
  rcases shape _ (h y hy) with ⟨x,hx,e⟩|center
  · have b := A.bounds _ hx
    omega
  · have b := A.bounds _ A.lower
    omega

theorem noCommonRing (A B C D : Block)
    (a : Shape A) (b : Shape B) (c : Shape C) (d : Shape D)
    (ab : ContainsNext A B) (bc : ContainsNext B C)
    (cd : ContainsNext C D) (da : ContainsNext D A) : False :=
  noRing A B C D (fromShape a ab) (fromShape b bc) (fromShape c cd) (fromShape d da)

#print axioms noCommonRing
end NotaR
