import Recuento
import Ciclo
namespace Auditoria
-- Calculamos por separado cuántas expresiones pueden contribuir a cada
-- residuo al extraer el sexto punto. Se cuentan con multiplicidad.
def words : Nat → List Int
  | 0 => [0]
  | n+1 => (words n).flatMap (fun x => [x-1,x,x+1])
def terms (n : Nat) (d : Int) : Nat := (words n).count d

theorem counts : terms 5 4 = 5 ∧ terms 5 3 + terms 5 5 = 16 ∧
    terms 5 3 = 15 ∧ terms 5 2 = 30 ∧ terms 4 1 = 16 ∧ terms 4 3 = 4 := by
  decide +kernel

-- Control positivo. La fila uniforme pasa todos los filtros del recorrido.
theorem uniformAdmitted :
    g8 34 34 34 34 = true ∧ 17 ∈ sides false 34 34 ∧
    pair f8 34 34 34 34 17 17 17 = true := by decide +kernel

-- Los dos vectores de residuos A y B son muestras concretas de los datos
-- que se podrían obtener si se quitara el único filtro especial de 17.
def testOne (a b c d x y z t : Nat) : Bool :=
  a+b+c+d == 136 && a ≤ 88 && b ≤ a && c ≤ a && d ≤ a &&
  g8 a b c d && g8 b c d a && g8 c d a b && g8 d a b c &&
  (sides false a c).contains x && (sides false b d).contains y &&
  (sides false c a).contains z && (sides false d b).contains t &&
  (let test : Check := fun i j k l p q r =>
    f8 i j k l p q r || (p == 17 && f8 i j k 0 p q r)
   pair test a b c d x y z && pair test b c d a y z t &&
   pair test c d a b z t (a-x) && pair test d a b c t (a-x) (b-y))

theorem sensitive :
    testOne 36 35 31 34 17 18 14 17 = true ∧
    testOne 37 28 34 37 17 22 17 17 = true ∧
    f8 34 36 35 31 17 19 17 = false ∧
    f8 34 37 37 28 17 20 6 = false := by decide +kernel

#print axioms counts
#print axioms uniformAdmitted
#print axioms sensitive
end Auditoria
