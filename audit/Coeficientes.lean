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

theorem coefficients :
    (poly 16 4).contains 0 = false ∧
    (poly 15 2).contains 0 = false ∧
    (poly 12 2).contains 0 = false ∧
    (poly 21 1)[6]? = some (33915 : Int) := by
  decide +kernel

-- Si hay dos residuos y el primero contiene ≤ 4, el segundo
-- tiene ≤ 13 por la división efectiva. Si solo aparece el segundo
-- se utiliza el límite obtenido de las rectas.
theorem bound17 (own other : Nat) (h : own ≤ 4)
    (split : 0 < own → 0 < other → other ≤ 13)
    (foreign : other ≤ 16) : own + other ≤ 17 := by
  by_cases a : 0 < own
  · by_cases b : 0 < other
    · have c := split a b
      omega
    · omega
  · omega
#print axioms coefficients
#print axioms bound17
end Auditoria
