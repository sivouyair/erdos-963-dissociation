import Interseccion
namespace NotaR

private theorem count {a b : List Int} (nd : a.Nodup) (sub : a ⊆ b) :
    a.length ≤ b.length := by
  induction a generalizing b with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨out,rest⟩ := List.nodup_cons.mp nd
    have mem : x ∈ b := sub (by simp)
    have inc : xs ⊆ b.erase x := by
      intro u hu
      have diff : u ≠ x := by intro e; subst u; contradiction
      exact (List.mem_erase_of_ne diff).mpr (sub (by simp [hu]))
    have ll := ih rest inc
    have eq := List.length_erase_of_mem mem
    have pos : b.length > 0 := List.length_pos_of_mem mem
    simp only [List.length_cons]
    omega

-- Relación tras orientar el signo y dividir los residuos por el de la clase inicial.
-- Se supone que ya se excluyeron las relaciones internas al quinteto.
def Alternative (t : List Int) (y z : Int) : Prop :=
  ∃ k w : Int, -5 ≤ k ∧ k ≤ 5 ∧
    ((w = -y ∧ k % 16 = 3) ∨ (w = -z ∧ k % 16 = 7) ∨
     (w = -(y+z) ∧ k % 16 = 10) ∨ (w = y-z ∧ k % 16 = 4)) ∧
    (k = 3 → DegreeThree t w) ∧ (k = 4 → ∃ x ∈ t, w = t.sum-x)

theorem forceDirect {t zs : List Int} {y : Int} (ht : t.length = 5)
    (hz : zs.Nodup) (many : 5 < zs.length)
    (rels : ∀ z ∈ zs, Alternative t y z) : DegreeThree t (-y) := by
  apply Classical.byContradiction
  intro nope
  have sub : zs ⊆ t.map (fun x => y-t.sum+x) := by
    intro z mem
    obtain ⟨k,w,kl,ku,rel,three,four⟩ := rels z mem
    rcases rel with ⟨eq,mod⟩|⟨_,mod⟩|⟨_,mod⟩|⟨eq,mod⟩
    · exact False.elim (nope (eq ▸ three (by omega)))
    · omega
    · omega
    · obtain ⟨x,mx,hx⟩ := four (by omega)
      exact List.mem_map.mpr ⟨x,mx,by omega⟩
  have l := count hz sub
  rw [List.length_map, ht] at l
  omega

def Link (A B : Block) (zs : List Int) :=
  zs.Nodup ∧ 5 < zs.length ∧
  ∀ y, B.member y → ∀ t : List Int, t.length = 5 → t.Nodup →
    (∀ x ∈ t, A.member x) → Common.PairsQ t → ∀ z ∈ zs, Alternative t y z

theorem inclusion {A B : Block} {zs : List Int} (h : Link A B zs) : ContainsNext A B := by
  intro y hy t ht nd mem free
  exact forceDirect ht h.1 h.2.1 (h.2.2 y hy t ht nd mem free)

theorem noLinkedRing (A B C D : Block) (u v w x : List Int)
    (a : Shape A) (b : Shape B) (c : Shape C) (d : Shape D)
    (ab : Link A B u) (bc : Link B C v) (cd : Link C D w) (da : Link D A x) : False :=
  noCommonRing A B C D a b c d (inclusion ab) (inclusion bc) (inclusion cd) (inclusion da)

#print axioms forceDirect
#print axioms noLinkedRing
end NotaR
