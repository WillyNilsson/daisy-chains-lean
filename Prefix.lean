import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.RingTheory.ZMod.UnitsCyclic
import Mathlib.Tactic.Choose

/-!
The coset criterion, abstracted from the finite cyclic enumeration.
Normalize each vertex on the right by the inverse final vertex.
Normalize each outgoing difference by the inverse final multiplier too.
Then level i consists of elements with the first i+1 fast digits fixed.
The last level is combined with the final wrap.
-/
namespace DaisyOrder
variable {G : Type*} [Group G]

/-- An initial segment of the fast coordinates has all maximal digits
precisely on the indicated subgroup after normalization. -/
structure Flag (G : Type*) [Group G] where
  top : ℕ
  rank : G → ℕ
  level : ℕ → Subgroup G
  bound : ∀ x, rank x ≤ top
  full : rank 1 = top
  hit : ∀ i, i < top → ∃ x, rank x = i
  cut : ∀ i, i < top → ∀ x, x ∈ level i ↔ i < rank x

namespace Flag
variable (s : Flag G)

def step (c : ℕ → G) (x : G) : G := c (s.rank x) * x

theorem preserve {i : ℕ} (hi : i < s.top) {a x : G} (ha : a ∈ s.level i)
    (hx : s.rank x = i) : s.rank (a*x) = i := by
  have ha' := (s.cut i hi a).mp ha
  apply Nat.le_antisymm
  · by_contra h
    have hax := (s.cut i hi (a*x)).mpr (by omega)
    have hmem := (s.level i).mul_mem ((s.level i).inv_mem ha) hax
    rw [inv_mul_cancel_left] at hmem
    have := (s.cut i hi x).mp hmem
    omega
  · by_contra h
    let j := s.rank (a*x)
    have hj : j < s.top := by unfold j; omega
    have h1 := (s.cut j hj a).mpr (by unfold j; omega)
    have h2 := (s.cut j hj x).mpr (by unfold j; omega)
    have := (s.cut j hj (a*x)).mp ((s.level j).mul_mem h1 h2)
    exact (Nat.lt_irrefl j) this

theorem keeps_rank (c : ℕ → G) (last : c s.top = 1)
    (good : ∀ i, i < s.top → c i ∈ s.level i) (x : G) :
    s.rank (s.step c x) = s.rank x := by
  rcases Nat.eq_or_lt_of_le (s.bound x) with h | h
  · simp [step, h, last]
  · exact s.preserve h (good _ h) rfl

theorem necessary (c : ℕ → G) (last : c s.top = 1)
    (inj : Function.Injective (s.step c)) :
    ∀ i, i < s.top → c i ∈ s.level i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    have prior : ∀ x, s.rank x = i → i ≤ s.rank (s.step c x) := by
      intro x hx
      by_contra h
      let k := s.rank (s.step c x)
      have hk : k < i := by unfold k; omega
      have ht : k < s.top := by omega
      let y := (c k)⁻¹ * s.step c x
      have hy : s.rank y = k := s.preserve ht ((s.level k).inv_mem (ih k hk ht)) rfl
      have hxy : y = x := by
        apply inj
        change c (s.rank y) * y = s.step c x
        rw [hy]
        exact mul_inv_cancel_left _ _
      rw [hxy, hx] at hy
      omega
    obtain ⟨x, hx⟩ := s.hit i hi
    have hi' := prior x hx
    rw [step, hx] at hi'
    have low : i ≤ s.rank ((c i)⁻¹) := by
      by_contra h
      let j := s.rank ((c i)⁻¹)
      have hj : j < s.top := by unfold j; omega
      have h1 := (s.cut j hj (c i*x)).mpr (by unfold j; omega)
      have h2 := (s.cut j hj x).mpr (by unfold j; omega)
      have h3 := (s.level j).mul_mem h1 ((s.level j).inv_mem h2)
      rw [mul_inv_cancel_right] at h3
      have := (s.cut j hj ((c i)⁻¹)).mp ((s.level j).inv_mem h3)
      exact (Nat.lt_irrefl j) this
    rcases Nat.eq_or_lt_of_le low with he | hl
    · have h1 : (c i)⁻¹ = 1 := by
        apply inj
        simp [step, ← he, s.full, last]
      rw [h1, s.full] at he
      omega
    · have := (s.level i).inv_mem ((s.cut i hi _).mpr hl)
      simpa using this

theorem criterion (c : ℕ → G) (last : c s.top = 1) :
    Function.Bijective (s.step c) ↔ ∀ i, i < s.top → c i ∈ s.level i := by
  refine ⟨fun h => s.necessary c last h.1, fun h => ?_⟩
  let d : ℕ → G := fun i => (c i)⁻¹
  have hdt : d s.top = 1 := by simp [d, last]
  have hd : ∀ i, i < s.top → d i ∈ s.level i := fun i hi => (s.level i).inv_mem (h i hi)
  have left : Function.LeftInverse (s.step d) (s.step c) := by
    intro x
    change d (s.rank (s.step c x)) * s.step c x = x
    rw [s.keeps_rank c last h]
    exact inv_mul_cancel_left _ _
  have right : Function.RightInverse (s.step d) (s.step c) := by
    intro x
    change c (s.rank (s.step d x)) * s.step d x = x
    rw [s.keeps_rank d hdt hd]
    exact mul_inv_cancel_left _ _
  exact ⟨left.injective, right.surjective⟩

theorem left_bij (a : G) : Function.Bijective (fun x : G => a * x) :=
  ⟨fun _ _ h => mul_left_cancel h, fun x => ⟨a⁻¹ * x, mul_inv_cancel_left _ _⟩⟩

theorem scaled {ι : Type*} (a : ι ≃ G) (b : ℕ → G) :
    Function.Bijective (fun i => b (s.rank (a i)) * a i) ↔
      ∀ j, j < s.top → (b s.top)⁻¹ * b j ∈ s.level j := by
  let c : ℕ → G := fun j => (b s.top)⁻¹ * b j
  have hc : c s.top = 1 := inv_mul_cancel _
  change _ ↔ ∀ j, j < s.top → c j ∈ s.level j
  rw [← s.criterion c hc]
  constructor
  · intro h
    change Function.Bijective (fun x => c (s.rank x) * x)
    have hh := (left_bij ((b s.top)⁻¹)).comp (h.comp a.symm.bijective)
    simpa [Function.comp_def,c,mul_assoc] using hh
  · intro h
    have hh := (left_bij (b s.top)).comp (h.comp a.bijective)
    simpa [Function.comp_def,step,c,mul_assoc] using hh

end Flag

/-- This hypothesis on the successor ratios includes the wrap in the last class.
The actual construction of a flag and the ratio formula for a given mixed-radix
presentation are separate. -/
theorem ring_criterion {R ι : Type*} [CommRing R] (s : Flag Rˣ)
    (a : ι ≃ Rˣ) (succ : ι → ι) (ratio : ℕ → Rˣ)
    (carry : ∀ i, a (succ i) = ratio (s.rank (a i)) * a i) :
    (∃ d : ι ≃ Rˣ, ∀ i, (d i : R) = ↑(a i) - ↑(a (succ i))) ↔
    (∃ b : ℕ → Rˣ, (∀ j, j ≤ s.top → (b j : R) = 1 - ↑(ratio j)) ∧
       ∀ j, j < s.top → (b s.top)⁻¹ * b j ∈ s.level j) := by
  have eq (i : ι) : (a i : R) - ↑(a (succ i)) =
      (1 - (ratio (s.rank (a i)) : R)) * (a i : R) := by
    rw [carry, Units.val_mul, sub_mul, one_mul]
  constructor
  · rintro ⟨d,hd⟩
    have hex : ∀ j, ∃ bj : Rˣ, j ≤ s.top → (bj : R) = 1 - ↑(ratio j) := by
      intro j
      by_cases hj : j ≤ s.top
      · have hv : ∃ v, s.rank v = j := by
          rcases Nat.eq_or_lt_of_le hj with he|hl
          · exact ⟨1,s.full.trans he.symm⟩
          · exact s.hit j hl
        obtain ⟨v,hv⟩ := hv
        obtain ⟨i,rfl⟩ := a.surjective v
        refine ⟨d i * (a i)⁻¹, fun _ => ?_⟩
        rw [Units.val_mul, hd, eq, hv, mul_assoc, Units.mul_inv, mul_one]
      · exact ⟨1,fun h => (hj h).elim⟩
    choose b hb using hex
    refine ⟨b,hb,(s.scaled a b).mp ?_⟩
    have he : (fun i => b (s.rank (a i)) * a i) = (d : ι → Rˣ) := by
      funext i
      apply Units.ext
      rw [Units.val_mul, hb _ (s.bound _), hd, eq]
    rw [he]
    exact d.bijective
  · rintro ⟨b,hb,h⟩
    refine ⟨Equiv.ofBijective _ ((s.scaled a b).mpr h), fun i => ?_⟩
    change (↑(b (s.rank (a i)) * a i) : R) = _
    rw [Units.val_mul,hb _ (s.bound _),eq]

#print axioms Flag.criterion
#print axioms ring_criterion
end DaisyOrder

