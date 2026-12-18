import Std

/-!
AF. La recurrencia por paridad, sobre listas finitas sin repetición.
Las cotas de partida son hipótesis y se mantienen visibles en los teoremas.
-/
namespace AF

/-- Una entrada por subconjunto de posiciones, incluido el vacío. -/
def sums : List Nat → List Nat
  | [] => [0]
  | x :: xs => sums xs ++ (sums xs).map (fun y => x + y)

def Good (xs : List Nat) := (sums xs).Nodup
def Has (xs : List Nat) (r : Nat) :=
  ∃ ys : List Nat, ys.length = r ∧ (∀ y ∈ ys, y ∈ xs) ∧ Good ys
def Pos (xs : List Nat) := ∀ x ∈ xs, 0 < x
def Odds (xs : List Nat) := ∀ x ∈ xs, x % 2 = 1
def Cap (k n : Nat) := ∀ xs : List Nat, xs.Nodup → Pos xs →
  ¬ Has xs (k+1) → xs.length ≤ n
def OddCap (k n : Nat) := ∀ xs : List Nat, xs.Nodup → Pos xs → Odds xs →
  ¬ Has xs (k+1) → xs.length ≤ n

theorem count (xs : List Nat) : (sums xs).length = 2 ^ xs.length := by
  induction xs with
  | nil => simp [sums]
  | cons x xs ih => simp [sums, ih, Nat.pow_succ, Nat.mul_two]

theorem zero (xs : List Nat) : 0 ∈ sums xs := by
  induction xs with
  | nil => simp [sums]
  | cons x xs ih => exact List.mem_append_left _ ih

theorem single {x : Nat} {xs : List Nat} (h : x ∈ xs) : x ∈ sums xs := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    rw [sums, List.mem_append]
    rcases List.mem_cons.mp h with h|h
    · exact Or.inr (List.mem_map.mpr ⟨0, zero xs, by omega⟩)
    · exact Or.inl (ih h)

theorem distinct {xs : List Nat} (h : Good xs) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [Good, sums, List.Nodup, List.pairwise_append] at h
    rw [List.nodup_cons]
    exact ⟨fun hx => h.2.2 x (single hx) x
      (List.mem_map.mpr ⟨0, zero xs, rfl⟩) rfl, ih h.1⟩

private theorem mapND {xs : List Nat} {f : Nat → Nat} (h : xs.Nodup)
    (inj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro bad
      obtain ⟨y, hy, e⟩ := List.mem_map.mp bad
      have yx := inj y (by simp [hy]) x (by simp) e
      exact h.1 (yx ▸ hy)
    · exact ih h.2 (fun a ha b hb => inj a (by simp [ha]) b (by simp [hb]))

def dbl (x : Nat) := 2*x

theorem scale (xs : List Nat) : sums (xs.map dbl) = (sums xs).map dbl := by
  induction xs with
  | nil => simp [sums, dbl]
  | cons x xs ih =>
    rw [List.map_cons, sums, ih, sums, List.map_append, List.map_map, List.map_map]
    simp only [Function.comp_def, dbl, Nat.mul_add]

theorem doubleGood {xs : List Nat} (h : Good xs) : Good (xs.map dbl) := by
  rw [Good, scale]
  exact mapND h (by unfold dbl; intros; omega)

theorem adjoin {xs : List Nat} {a : Nat} (h : Good xs) (odd : a%2 = 1) :
    Good (a :: xs.map dbl) := by
  have hd := doubleGood h
  rw [Good, sums, List.Nodup, List.pairwise_append]
  refine ⟨hd, mapND hd (by intros; omega), ?_⟩
  intro u hu v hv
  obtain ⟨w, hw, eq⟩ := List.mem_map.mp hv
  rw [scale] at hu hw
  obtain ⟨r, _, er⟩ := List.mem_map.mp hu
  obtain ⟨s, _, es⟩ := List.mem_map.mp hw
  unfold dbl at er es
  omega

def os (xs : List Nat) := xs.filter (fun a => a%2 == 1)
def es (xs : List Nat) := xs.filter (fun a => a%2 == 0)
def halves (xs : List Nat) := (es xs).map (fun a => a/2)

theorem lengths (xs : List Nat) : xs.length = (os xs).length + (halves xs).length := by
  unfold halves os es
  simp only [List.length_map]
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases (show x%2 = 0 ∨ x%2 = 1 by omega) with h|h <;>
      simp [List.filter_cons, h] <;> omega

theorem oddMem {xs : List Nat} {x : Nat} : x ∈ os xs ↔ x ∈ xs ∧ x%2 = 1 := by
  simp [os]

theorem evenMem {xs : List Nat} {x : Nat} : x ∈ es xs ↔ x ∈ xs ∧ x%2 = 0 := by
  simp [es]

theorem back {xs : List Nat} {y : Nat} (hy : y ∈ halves xs) : dbl y ∈ xs := by
  obtain ⟨z, hz, eq⟩ := List.mem_map.mp hy
  obtain ⟨hz', he⟩ := evenMem.mp hz
  rwa [show dbl y = z by unfold dbl; omega]

theorem liftHas {xs : List Nat} {r : Nat} (h : Has (halves xs) r) : Has xs r := by
  obtain ⟨ys, hl, hm, hg⟩ := h
  refine ⟨ys.map dbl, by simpa using hl, ?_, doubleGood hg⟩
  intro z hz
  obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hz
  exact back (hm y hy)

theorem extendHas {xs : List Nat} {r a : Nat} (ha : a ∈ os xs)
    (h : Has (halves xs) r) : Has xs (r+1) := by
  obtain ⟨ys, hl, hm, hg⟩ := h
  obtain ⟨hx, ho⟩ := oddMem.mp ha
  refine ⟨a :: ys.map dbl, by simp [hl], ?_, adjoin hg ho⟩
  intro z hz
  rcases List.mem_cons.mp hz with e|e
  · exact e.symm ▸ hx
  · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp e
    exact back (hm y hy)

private theorem descend {k A B : Nat} (hA : Cap k A) (hB : OddCap (k+1) B)
    (m : Nat) (xs : List Nat) (hn : xs.Nodup) (hp : Pos xs)
    (bad : ¬ Has xs (k+1+1)) (small : ∃ z ∈ xs, z ≤ m) : xs.length ≤ A+B := by
  induction m generalizing xs with
  | zero =>
    obtain ⟨z, hz, le⟩ := small
    exact False.elim (Nat.not_lt_of_ge le (hp z hz))
  | succ m ih =>
    have hen : (es xs).Nodup := List.Pairwise.filter _ hn
    have hdn : (halves xs).Nodup := by
      apply mapND hen
      intro a ha b hb eq
      have ea := (evenMem.mp ha).2
      have eb := (evenMem.mp hb).2
      omega
    have hdp : Pos (halves xs) := by
      intro y hy
      have pos := hp _ (back hy)
      unfold dbl at pos
      omega
    rw [lengths xs]
    by_cases existsOdd : ∃ a, a ∈ os xs
    · obtain ⟨a, ha⟩ := existsOdd
      have he := hA _ hdn hdp (fun h => bad (extendHas ha h))
      have ho : (os xs).length ≤ B := by
        apply hB _ (List.Pairwise.filter _ hn)
          (fun z hz => hp _ (oddMem.mp hz).1) (fun z hz => (oddMem.mp hz).2)
        rintro ⟨ys, hl, hm, hg⟩
        exact bad ⟨ys, hl, fun z hz => (oddMem.mp (hm z hz)).1, hg⟩
      omega
    · have empty : os xs = [] := by
        cases eq : os xs with
        | nil => rfl
        | cons a t => exact False.elim (existsOdd ⟨a, by simp [eq]⟩)
      rw [empty, List.length_nil, Nat.zero_add]
      apply ih _ hdn hdp (fun h => bad (liftHas h))
      obtain ⟨z, hz, le⟩ := small
      have odd : z%2 ≠ 1 := fun e => existsOdd ⟨z, oddMem.mpr ⟨hz,e⟩⟩
      exact ⟨z/2, List.mem_map.mpr ⟨z, evenMem.mpr ⟨hz, by omega⟩, rfl⟩, by omega⟩

theorem parity {k A B : Nat} (hA : Cap k A) (hB : OddCap (k+1) B) :
    Cap (k+1) (A+B) := by
  intro xs hn hp bad
  cases xs with
  | nil => simp
  | cons x t => exact descend hA hB x _ hn hp bad ⟨x, by simp, Nat.le_refl x⟩

theorem step55 (g5 : Cap 5 24) (f6 : OddCap 6 31) : Cap 6 55 :=
  parity g5 f6

theorem step255 (g6 : Cap 6 55) (f7 : OddCap 7 65) (f8 : OddCap 8 135) :
    Cap 8 255 := parity (parity g6 f7) f8

theorem step511 (g8 : Cap 8 255) (f9 : OddCap 9 256) : Cap 9 511 :=
  parity g8 f9

#print axioms count
#print axioms distinct
#print axioms adjoin
#print axioms parity
#print axioms step55
#print axioms step255
#print axioms step511
end AF
