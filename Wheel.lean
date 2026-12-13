import Prefix
import DaisyChains

/-!
Verification of the mixed-radix construction. Each list B starts with
powers g^(i+1), so the final digit is 1. This differs from the conventional
powers list by multiplication by one fixed unit in the product. The theorem
allows that extra fixed scaling explicitly. See the accompanying manuscript.

Project direction: Willy Nilsson. Technical work: ChatGPT/Codex.
pack_next_inner and pack_next_wrap reproduce the corresponding private
lemmas of Sun from daisy-chains-lean, commit 1ea904cd8fa8d47947449047a052dff5b405bae0.
-/
namespace DaisyOrder
open Sun
noncomputable section
open scoped Classical

private theorem pack_next_inner {s r : ℕ} (j : Fin s) (i : Fin r) (hi : i.val+1 < r) :
    next (finProdFinEquiv (j,i)) = finProdFinEquiv (j,next i) := by
  apply Fin.ext
  have h := j.isLt
  have h' : r * (j.val+1) ≤ r * s := Nat.mul_le_mul_left r (by omega)
  rw [Nat.mul_add, Nat.mul_one] at h'
  change (if i.val+r*j.val+1 < s*r then i.val+r*j.val+1 else 0) = (if i.val+1 < r then i.val+1 else 0)+r*j.val
  rw [Nat.mul_comm s r, if_pos (by omega), if_pos hi]
  omega

private theorem pack_next_wrap {s r : ℕ} (j : Fin s) (i : Fin r) (hi : ¬ i.val+1 < r) :
    next (finProdFinEquiv (j,i)) = finProdFinEquiv (next j,next i) := by
  apply Fin.ext
  have h := i.isLt
  have hj := j.isLt
  have hi' : i.val+1=r := by omega
  change (if i.val+r*j.val+1 < s*r then i.val+r*j.val+1 else 0) =
    (if i.val+1 < r then i.val+1 else 0)+r*(if j.val+1 < s then j.val+1 else 0)
  rw [if_neg hi, zero_add, Nat.mul_comm s r]
  have form : i.val+r*j.val+1 = r*(j.val+1) := by rw [Nat.mul_add,Nat.mul_one]; omega
  rw [form]
  by_cases H : j.val+1 < s
  · rw [if_pos H, if_pos (Nat.mul_lt_mul_of_pos_left H (by omega))]
  · have K : j.val+1=s := by omega
    rw [if_neg H, K, if_neg (by omega), Nat.mul_zero]


variable {G H : Type*} [CommGroup G] [CommGroup H]

def startFlag (G : Type*) [CommGroup G] : Flag G where
  top := 0
  rank _ := 0
  level _ := ⊥
  bound _ := le_rfl
  full := rfl
  hit i hi := by omega
  cut i hi := by omega

def prependFlag (s : Flag H) (g : G) (hg : g ≠ 1) : Flag (G × H) where
  top := s.top+1
  rank x := if x.1 = 1 then s.rank x.2 + 1 else 0
  level
    | 0 => (⊥ : Subgroup G).prod ⊤
    | i+1 => (⊥ : Subgroup G).prod (s.level i)
  bound x := by
    have := s.bound x.2
    split <;> omega
  full := by simp [s.full]
  hit i hi := by
    cases i with
    | zero => exact ⟨(g,1), by simp [hg]⟩
    | succ i =>
      obtain ⟨x,hx⟩ := s.hit i (by omega)
      exact ⟨(1,x), by simp [hx]⟩
  cut i hi x := by
    cases i with
    | zero =>
      change x.1 ∈ (⊥ : Subgroup G) ∧ x.2 ∈ (⊤ : Subgroup H) ↔ _
      by_cases h : x.1 = 1 <;> simp [h]
    | succ i =>
      change x.1 ∈ (⊥ : Subgroup G) ∧ x.2 ∈ s.level i ↔ _
      rw [s.cut i (by omega)]
      by_cases h : x.1 = 1 <;> simp [h]

def digit (g : G) [Fintype G] (hg : orderOf g = Fintype.card G) : Fin (orderOf g) ≃ G :=
  (powerEquiv g hg).trans (Equiv.mulRight g)

theorem digit_val (g : G) [Fintype G] (hg : orderOf g = Fintype.card G)
    (i : Fin (orderOf g)) : digit g hg i = g^(i.val+1) := by
  change g^i.val * g = _
  rw [pow_succ]

theorem digit_next (g : G) [Fintype G] (hg : orderOf g = Fintype.card G)
    (i : Fin (orderOf g)) : digit g hg (next i) = g * digit g hg i := by
  rw [digit_val,digit_val,pow_succ,power_next,pow_succ]
  exact mul_comm _ _

theorem digit_one (g : G) [Fintype G] (hg : orderOf g = Fintype.card G)
    (i : Fin (orderOf g)) : digit g hg i = 1 ↔ ¬ (i.val+1 < orderOf g) := by
  rw [digit_val]
  constructor
  · intro h hi
    have h₀ : 0 < orderOf g := orderOf_pos g
    have : i.val+1 = 0 := pow_injOn_Iio_orderOf (x:=g) hi h₀ (by simpa using h)
    omega
  · intro hi
    have h : i.val+1 = orderOf g := by have := i.isLt; omega
    rw [h,pow_orderOf_eq_one]

structure Wheel (G : Type*) [CommGroup G] where
  len : ℕ
  pos : 0 < len
  vert : Fin len ≃ G
  flag : Flag G
  ratio : ℕ → G
  carry : ∀ i, vert (next i) = ratio (flag.rank (vert i)) * vert i

def single (g : G) [Fintype G] (hg : orderOf g = Fintype.card G) : Wheel G where
  len := orderOf g
  pos := orderOf_pos g
  vert := digit g hg
  flag := startFlag G
  ratio _ := g
  carry := digit_next g hg

def packed {r t : ℕ} (a : Fin r ≃ G) (b : Fin t ≃ H) : Fin (t*r) ≃ G × H :=
  finProdFinEquiv.symm.trans ((Equiv.prodComm _ _).trans (a.prodCongr b))

omit [CommGroup G] [CommGroup H] in
theorem packed_at {r t : ℕ} (a : Fin r ≃ G) (b : Fin t ≃ H) (j : Fin t) (i : Fin r) :
    packed a b (finProdFinEquiv (j,i)) = (a i,b j) := by simp [packed]

def put (g : G) (f : ℕ → H) : ℕ → G × H
  | 0 => (g,1)
  | j+1 => (g,f j)

def prepend (g : G) [Fintype G] (hg : orderOf g = Fintype.card G)
    (hne : g ≠ 1) (t : Wheel H) : Wheel (G × H) where
  len := t.len * orderOf g
  pos := Nat.mul_pos t.pos (orderOf_pos g)
  vert := packed (digit g hg) t.vert
  flag := prependFlag t.flag g hne
  ratio := put g t.ratio
  carry k := by
    obtain ⟨⟨j,i⟩,rfl⟩ := finProdFinEquiv.surjective k
    by_cases h : i.val+1 < orderOf g
    · rw [pack_next_inner j i h,packed_at,packed_at]
      have h' : digit g hg i ≠ 1 := fun ho => (digit_one g hg i).mp ho h
      simp [prependFlag,h',put,digit_next]
    · rw [pack_next_wrap j i h,packed_at,packed_at]
      have h' := (digit_one g hg i).mpr h
      simp [prependFlag,h',put,digit_next,t.carry]

def pushFlag (s : Flag G) (e : G ≃* H) : Flag H where
  top := s.top
  rank x := s.rank (e.symm x)
  level j := (s.level j).comap e.symm.toMonoidHom
  bound x := s.bound _
  full := by simp [s.full]
  hit i hi := by
    obtain ⟨x,hx⟩ := s.hit i hi
    exact ⟨e x, by simpa using hx⟩
  cut i hi x := s.cut i hi (e.symm x)

variable {R : Type*} [CommRing R]

/-- Every mixed-radix construction built using single and prepend, transported
to a unit group. The chosen vertex list can be multiplied by any fixed group
element c. The closing edge is included through Sun.next. -/
theorem Wheel.criterion (t : Wheel G) (e : G ≃* Rˣ) (c : G) :
    (∃ d : Fin t.len ≃ Rˣ, ∀ i,
       (d i : R) = ↑(e (t.vert i * c)) - ↑(e (t.vert (next i) * c))) ↔
    (∃ b : ℕ → Rˣ, (∀ j, j ≤ t.flag.top → (b j : R) = 1 - ↑(e (t.ratio j))) ∧
       ∀ j, j < t.flag.top → e.symm ((b t.flag.top)⁻¹ * b j) ∈ t.flag.level j) := by
  have car : ∀ i, e (t.vert (next i)) =
        e (t.ratio ((pushFlag t.flag e).rank (e (t.vert i)))) * e (t.vert i) := by
    intro i
    rw [t.carry, map_mul]
    simp [pushFlag]
  have h := ring_criterion (pushFlag t.flag e) (t.vert.trans e.toEquiv)
    next (fun i => e (t.ratio i)) car
  refine Iff.trans ?_ h
  constructor
  · rintro ⟨d,hd⟩
    refine ⟨d.trans (Equiv.mulRight (e c)⁻¹), fun i => ?_⟩
    change (↑(d i * (e c)⁻¹) : R) = ↑(e (t.vert i)) - ↑(e (t.vert (next i)))
    rw [Units.val_mul,hd,map_mul,map_mul,Units.val_mul,Units.val_mul,
      sub_mul,mul_assoc,mul_assoc,Units.mul_inv]
    simp
  · rintro ⟨d,hd⟩
    refine ⟨d.trans (Equiv.mulRight (e c)), fun i => ?_⟩
    change (↑(d i * e c) : R) = _
    change (∀ i, (d i : R) = ↑(e (t.vert i)) - ↑(e (t.vert (next i)))) at hd
    rw [Units.val_mul,hd,map_mul,map_mul,Units.val_mul,Units.val_mul,sub_mul]

#print axioms digit_one
#print axioms prepend
#print axioms Wheel.criterion
end
end DaisyOrder

