import DaisyChains
open Sun
/-- The complete odd-modulus classification with the cyclic successor expanded. -/
theorem Submission.odd_modulus_classification (n : ℕ) (hn : 1 < n) :
    (∃ a d : Fin n.totient ≃ (ZMod n)ˣ, ∀ i,
      (d i : ZMod n) = ↑(a i) - ↑(a (⟨if i.val+1 < n.totient then i.val+1 else 0, by split <;> omega⟩))) ↔ Odd n :=
  Sun.daisy_iff_odd n hn
#print axioms Sun.daisy_iff_odd
#print axioms Submission.odd_modulus_classification
