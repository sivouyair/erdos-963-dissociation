import TreintaDos
namespace NotaR

-- Cada bloque contiene sus dos extremos y todos sus elementos
-- tienen el mismo residuo impar módulo cuatro.
structure Block where
  member : Int → Prop
  lo : Int
  hi : Int
  lower : member lo
  upper : member hi
  bounds : ∀ x, member x → lo ≤ x ∧ x ≤ hi
  residue : ∀ x, member x → x % 4 = 1

def Step (A B : Block) : Prop :=
  ∀ x, B.member x → 2*A.lo+A.hi ≤ -x ∧ -x ≤ A.lo+2*A.hi

def diameter (A : Block) := A.hi - A.lo
def center2 (A : Block) := A.lo + A.hi

theorem monotone {A B : Block} (s : Step A B) :
    diameter B ≤ diameter A := by
  have h := s B.hi B.upper
  have l := s B.lo B.lower
  unfold diameter
  omega

theorem equality {A B : Block} (s : Step A B) (e : diameter B = diameter A) :
    center2 B = -3 * center2 A := by
  have h := s B.hi B.upper
  have l := s B.lo B.lower
  unfold diameter at e
  unfold center2
  omega

theorem noRing (A B C D : Block) (ab : Step A B) (bc : Step B C)
    (cd : Step C D) (da : Step D A) : False := by
  have p := monotone ab
  have q := monotone bc
  have r := monotone cd
  have s := monotone da
  have u := equality ab (by omega)
  have v := equality bc (by omega)
  have w := equality cd (by omega)
  have z := equality da (by omega)
  have zero : center2 A = 0 := by omega
  have l := A.residue A.lo A.lower
  have h := A.residue A.hi A.upper
  unfold center2 at zero
  omega

def Ring : Prop := ∃ A B C D, Step A B ∧ Step B C ∧ Step C D ∧ Step D A

-- Las dos premisas externas son los filtros de Q y la caja geométrica.
theorem exclude32 (a b c d : Nat) (ha : a ≤ 26) (hb : b ≤ a) (hc : c ≤ a)
    (hd : d ≤ a) (sum : a+b+c+d=32) (ok : NotaQ.cycle a b c d = true)
    (geometry : NotaQ.target a b c d → Ring) : False := by
  obtain ⟨A,B,C,D,ab,bc,cd,da⟩ := geometry (NotaQ.uniform32 ha hb hc hd sum ok)
  exact noRing A B C D ab bc cd da

#print axioms noRing
#print axioms exclude32
end NotaR
