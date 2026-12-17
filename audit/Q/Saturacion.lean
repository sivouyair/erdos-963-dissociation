import Std
namespace NotaQ

-- Una entrada por subconjunto de posiciones, incluida la suma vacía.
def sums : List Nat → List Nat
  | [] => [0]
  | a::l => let s := sums l; s ++ s.map (a+·)

def Safe (s : List Nat) : Prop :=
  ∀ t : List Nat, t.Nodup → t ⊆ s → t.length = 6 → ¬ (sums t).Nodup

def B : List Nat := [1,3,5,7,9,11,13,15,17,19,21,23,27,29]
def C : List Nat := [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,19,21,23,27,29]
def example24 : List Nat := [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,24,25,27]

theorem permSums {t v : List Nat} (p : t.Perm v) : (sums t).Perm (sums v) := by
  induction p with
  | nil => exact .refl _
  | cons a _ ih => exact ih.append (ih.map (a+·))
  | swap x y l =>
    simp only [sums,List.map_append,List.map_map]
    have eq : (y+·) ∘ (x+·) = (x+·) ∘ (y+·) := by
      funext a
      simp [Nat.add_left_comm]
    rw [eq]
    simp only [← List.append_assoc]
    have mid (a b c : List Nat) : (a++b++c).Perm (a++c++b) := by
      rw [List.append_assoc,List.append_assoc]
      exact List.Perm.append_left _ List.perm_append_comm
    exact (mid _ _ _).append_right _
  | trans _ _ i j => exact i.trans j

theorem ordered {s t : List Nat} (d : t.Nodup) (h : t ⊆ s) :
    ∃ v, v.Sublist s ∧ t.Perm v := by
  induction s generalizing t with
  | nil =>
    cases t with
    | nil => exact ⟨[], .slnil, .nil⟩
    | cons a l => exact False.elim (List.not_mem_nil (h (by simp : a ∈ a::l)))
  | cons a l ih =>
    by_cases ha : a ∈ t
    · have p := List.perm_cons_erase ha
      have u := List.nodup_cons.mp (p.nodup_iff.mp d)
      have sub : t.erase a ⊆ l := by
        intro x hx
        rcases List.mem_cons.mp (h (List.mem_of_mem_erase hx)) with rfl|z
        · exact False.elim (u.1 hx)
        · exact z
      obtain ⟨v,sv,pv⟩ := ih u.2 sub
      exact ⟨a::v,sv.cons₂ a,p.trans (pv.cons a)⟩
    · have sub : t ⊆ l := by
        intro x hx
        rcases List.mem_cons.mp (h hx) with rfl|z
        · exact False.elim (ha hx)
        · exact z
      obtain ⟨v,sv,pv⟩ := ih d sub
      exact ⟨v,sv.cons a,pv⟩

def choose : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | a::l, n+1 => (choose l n).map (a::·) ++ choose l (n+1)

theorem picked {s t : List Nat} (h : t.Sublist s) : t ∈ choose s t.length := by
  induction h with
  | slnil => simp [choose]
  | @cons l m a _ ih =>
    cases l with
    | nil => simp [choose]
    | cons x xs =>
      rw [List.length_cons,choose]
      exact List.mem_append.mpr (.inr ih)
  | cons₂ a _ ih =>
    rw [List.length_cons,choose]
    exact List.mem_append.mpr (.inl (List.mem_map.mpr ⟨_,ih,rfl⟩))

def run (s : List Nat) := (choose s 6).all fun t => decide (¬ (sums t).Nodup)
theorem sound {s : List Nat} (h : run s = true) : Safe s := by
  intro t d ht n good
  obtain ⟨v,hv,p⟩ := ordered d ht
  have e : v.length = 6 := p.length_eq.symm.trans n
  have q := picked hv
  rw [e] at q
  exact (of_decide_eq_true (List.all_eq_true.mp h v q)) ((permSums p).nodup_iff.mp good)

theorem safeC : Safe C := sound (by native_decide)
theorem safe24 : Safe example24 := sound (by native_decide)
theorem data24 : example24.Nodup ∧ example24.length = 24 ∧
    (example24.all (· > 0)) = true ∧ [1,2,4,8,16] ⊆ example24 ∧
    (sums [1,2,4,8,16]).Nodup := by decide +kernel

def test : Nat → List Nat
  | 18 | 31 | 34 | 41 => [3,13,17,23,29]
  | 25 | 28 | 40 => [3,15,21,27,29]
  | 20 | 36 | 39 => [5,11,19,27,29]
  | 30 | 35 => [3,5,13,23,29]
  | 32 => [1,7,15,27,29]
  | 33 => [1,17,19,21,27]
  | 26 => [5,9,13,23,29]
  | 24 => [7,15,19,23,29]
  | 22 => [9,11,15,21,29]
  | _ => [1,5,7,9,19]

set_option maxHeartbeats 5000000 in
theorem finite :
    (List.range 42).all (fun x => decide (x = 0 ∨ x ∈ C ∨
     (test x ⊆ B ∧ (x::test x).Nodup ∧ (test x).length = 5 ∧
       (sums (x::test x)).Nodup))) = true := by decide +kernel

def T : List Nat := [1,5,7,9,19]

theorem large (x : Nat) (h : 41 < x) : (sums (x::T)).Nodup := by
  have d : (sums T).Nodup := by decide +kernel
  have b : (sums T).all (· ≤ 41) = true := by decide +kernel
  rw [sums]
  apply List.pairwise_append.mpr
  refine ⟨d, List.pairwise_map.mpr ?_, ?_⟩
  · simpa only [ne_eq, Nat.add_left_cancel_iff] using d
  · intro a ha y hy
    have hb : a ≤ 41 := of_decide_eq_true (List.all_eq_true.mp b a ha)
    obtain ⟨z,_,rfl⟩ := List.mem_map.mp hy
    omega

theorem extend (x : Nat) (p : 0 < x) (h : x ∉ C) :
    ∃ t : List Nat, t ⊆ B ∧ (x::t).Nodup ∧ t.length = 5 ∧ (sums (x::t)).Nodup := by
  by_cases e : x < 42
  · have z := of_decide_eq_true (List.all_eq_true.mp finite x (List.mem_range.mpr e))
    exact ⟨test x,(z.resolve_left (Nat.ne_of_gt p)).resolve_left h⟩
  · have t : x ∉ T := by
      simp [T]
      omega
    exact ⟨T,by decide +kernel,List.nodup_cons.mpr ⟨t,by decide +kernel⟩,rfl,large x (by omega)⟩

theorem upper {s : List Nat} (pos : ∀ x ∈ s, 0 < x) (hb : B ⊆ s)
    (hs : Safe s) : s ⊆ C := by
  intro x hx
  apply Classical.byContradiction
  intro h
  obtain ⟨t,ht,nd,lt,d⟩ := extend x (pos x hx) h
  have z : x::t ⊆ s := by
    intro a ha
    rcases List.mem_cons.mp ha with rfl|ha
    · exact hx
    · exact hb (ht ha)
  exact hs _ nd z (by simp [lt]) d

theorem exactFamily {s : List Nat} (pos : ∀ x ∈ s, 0 < x) (hb : B ⊆ s) :
    Safe s ↔ s ⊆ C := by
  refine ⟨upper pos hb, ?_⟩
  intro h t d hs n
  exact safeC t d (fun _ a => h (hs a)) n

theorem bound22 {s : List Nat} (pos : ∀ x ∈ s, 0 < x) (hb : B ⊆ s)
    (hs : Safe s) (nd : s.Nodup) : s.length ≤ 22 := by
  obtain ⟨v,hv,p⟩ := ordered nd (upper pos hb hs)
  rw [p.length_eq]
  exact hv.length_le

theorem dataC : C.Nodup ∧ C.length = 22 ∧ C.all (· > 0) = true ∧ B ⊆ C ∧
    (sums [1,2,4,8,16]).Nodup ∧ [1,2,4,8,16] ⊆ C := by decide +kernel

#print axioms upper
#print axioms bound22
#print axioms exactFamily
#print axioms dataC
#print axioms safe24
#print axioms data24
end NotaQ
