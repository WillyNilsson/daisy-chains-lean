# Revision history and reproduction

## Version 6: explicit internal split and current evidence bindings

The split corollary now displays `<f> = <u> × <v>` as an internal subgroup equality, with `f = uv` and nontrivial factors. Coprimality is derived. The proof explains why the full direct-product parametrization and every old prefix test survive, so only the separating test is new. The abstract names the finite commutative ring unit group, and a paragraph beside the prefix theorem spells out the external-product equivalence, rescaling, level indexing and unit witnesses used by `Wheel.criterion`.

The README now attributes rebuilt-coordinate checks to `verify_family.py`, distinguishes the asserted recurrence comparisons from the printed 1,877 aggregate, and points to a current version-six inventory covering both programs. Older records remain verbatim and are labeled historical. The public base is `083ace8fb036529d0ed8df221a66b7d1a12f2afe`, version 5, with the observed TCB-0 venue job `job-c2ecf762c34c`. All proof/build inputs and numerical programs are unchanged; only PDF typesetting and byte/hash identity checks were performed for version 6.

## Version 5: response to the version-four AI review

The abstract includes the necessary unit condition on B, including the single-factor case. The order-two obstruction follows directly from the last proper-prefix test for any independent generator orders; nontrivial coprime splits require both factors greater than one. Historical context includes Preece’s conditional two-prime-power constructions and the precise printed page for the modulo-91 tuple. Finite checks now evaluate both counting recurrences and include the five-lift modulo-275 case. All Lean sources and dependency pins are unchanged.

## Version 4: response to the version-three AI review

The prefix criterion now explicitly assumes at least one cyclic factor. The directed-list count explicitly counts successful twists, not every twist satisfying only the power constraint. Dropping prime-power coordinates now specifies reducing the generators, removing trivial factors and rebuilding the shorter counter. Direct termwise reduction of the original list retains repetitions.

The independent family checker now runs every primitive root and every power-admissible twist in eleven small cases, including single cyclic factors. Its 255 tuples give 1,203 orders and 149 distinct successful lists; every case matches the formula and every aggregate total is asserted. It checks 41 rebuilt projections and includes a negative control for the repeated units in direct projection. The original checks remain intact.

The cited historical statements have been checked directly against the four primary PDFs, including the exact printed pages, theorem numbers, conventions and examples. `Evidence/primary-source-audit.md` records those bounded checks. `Evidence/review-response.md` maps each material review point to its correction or scope clarification.

All Lean files and dependency pins are byte-identical to version 3, which certXiv verified at TCB-0 at commit `bc25d1614be38e1b040e18bd48adc36bb43410d4` in job `job-c9852393d83c`. That venue result is historical evidence for the unchanged formal sources, not a claim that the new prose or numerical additions received the same version-three review.

## Version 3: successful-twist correction and explicit replay targets

Base commit: `9ca1f492ae1b2e494054f89d65960c114ec0c34e`.
Audit date: 13 December 2026.

## Mathematical correction

The extremal-family statement previously allowed every twist satisfying the order constraint, then stated that the number of successful permutations was maximal when 3 divides the modulus. That final assertion requires the additional successful-twist condition already derived in the proof. Modulo 15, the allowed twist 1 gives the minimum-size generating tuple (11, 7), but neither order is successful. The twist -1 gives (14, 7), with precisely one successful order.

The theorem now states the complete alternative: successful twists give all slow permutations; failed twists give none. Maximality is explicitly restricted to successful twists. The existence theorem and the formal prefix criterion are unchanged.

## Presentation and replay changes

The abstract specifies the mixed-radix counter convention and says that the one-extra-test statement concerns a binary coprime split. The enumeration is described as generator tuples rather than distinct subgroup decompositions. All seven enumeration totals are now checked, so a change in those numbers causes a failing exit status. A separate direct-cycle checker tests the family, including the counterexample to the earlier wording. The expanded odd-modulus target has a public theorem name.

The root `certxiv.json` explicitly selects both numerical scripts and the Lean project. `references.bib` gives machine-readable titles and source links. `CLAIM_MAP.md` distinguishes formal theorems from written corollaries and finite evidence. Evidence files record the source hashes and fresh local build and kernel results.

## Reproduction

```sh
python3 -I -S -B cycles.py
python3 -I -S -B verify_family.py
lake exe cache get
lake build
lake env leanchecker -v DaisyChains
lake env leanchecker -v Prefix
lake env leanchecker -v Wheel
lake env leanchecker -v Target
tectonic source.tex
```

The explicit module arguments are intentional. Lean 4.33.1's default checker derives a module prefix from the package name; this project has several top-level modules. Check all four. `--fresh` is a stronger optional replay that also rechecks imported declarations and needs more time and memory.

Version 3 was published and independently compiled by certXiv. Every revision preserves the attribution that Willy Nilsson directed the project and ChatGPT/Codex performed the technical work.
