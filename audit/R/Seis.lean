import Std
namespace NotaR

-- Forma complementaria del lema de seis. Si n es común, h = S - n
-- es, para cada x omitido, una terna que contiene x o bien x + 2*y.
def Triple (A : Int → Prop) (h x y z : Int) : Prop :=
  A x ∧ A y ∧ A z ∧ x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ h = x+y+z

def InTriple (A : Int → Prop) (h x : Int) : Prop :=
  ∃ y z, Triple A h x y z

def Pairs (A : Int → Prop) : Prop :=
  ∀ x y u v, A x → A y → A u → A v → x ≠ y → u ≠ v →
    x+y = u+v → x=u ∨ x=v

def Triples (A : Int → Prop) : Prop :=
  ∀ h a b c, Triple A h a b c → ∀ x, InTriple A h x → x=a ∨ x=b ∨ x=c

def Outside (A : Int → Prop) : Prop :=
  ∀ a b c : Int, ∃ x, A x ∧ x ≠ a ∧ x ≠ b ∧ x ≠ c

theorem descent (F : Int → Prop) (h : Int)
    (step : ∀ x, F x → ∃ y, F y ∧ x ≠ y ∧ h=x+2*y) :
    ∀ x, F x → False := by
  suffices aux : ∀ k : Nat, ∀ x, (3*x-h).natAbs = k → F x → False by
    exact fun x hx => aux _ x rfl hx
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro x e hx
    obtain ⟨y,hy,ne,eq⟩ := step x hx
    have lt : (3*y-h).natAbs < k := by omega
    exact ih _ lt y rfl hy

theorem noCommon (A : Int → Prop) (p : Pairs A) (t : Triples A) (o : Outside A)
    (h : Int) (rep : ∀ x, A x → InTriple A h x ∨ ∃ y, A y ∧ x ≠ y ∧ h=x+2*y) :
    False := by
  let F := fun x => A x ∧ ¬ InTriple A h x
  have existsF : ∃ x, F x := by
    by_cases some : ∃ a b c, Triple A h a b c
    · obtain ⟨a,b,c,q⟩ := some
      obtain ⟨x,hx,xa,xb,xc⟩ := o a b c
      refine ⟨x,hx,fun u => ?_⟩
      exact (t h a b c q x u).elim xa (fun e => e.elim xb xc)
    · obtain ⟨x,hx,_⟩ := o 0 0 0
      exact ⟨x,hx,fun ⟨b,c,q⟩ => some ⟨x,b,c,q⟩⟩
  have step : ∀ x, F x → ∃ y, F y ∧ x ≠ y ∧ h=x+2*y := by
    intro x hx
    obtain ⟨y,hy,ne,eq⟩ := (rep x hx.1).resolve_left hx.2
    refine ⟨y,⟨hy,?_⟩,ne,eq⟩
    rintro ⟨u,v,_,hu,hv,yu,yv,uv,e⟩
    rcases p x y u v hx.1 hy hu hv ne uv (by omega) with xu|xv
    · exact yv (by omega)
    · exact yu (by omega)
  obtain ⟨x,hx⟩ := existsF
  exact descent F h step x hx

#print axioms noCommon
end NotaR
