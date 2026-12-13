# Claim and evidence map

Revision 6, 13 December 2026. Project direction: Willy Nilsson. Mathematical, formal and audit work: ChatGPT/Codex.

| Manuscript claim | Formal declaration or evidence | Scope |
|---|---|---|
| For every integer n > 1, a cyclic daisy chain on the units modulo n exists exactly when n is odd | `Sun.daisy_iff_odd`; expanded `Submission.odd_modulus_classification` in `Target.lean` | Complete formal theorem, including the wraparound difference and both bijections |
| Necessary and sufficient prefix subgroup criterion | `DaisyOrder.Flag.criterion`, `DaisyOrder.ring_criterion` | Formal abstract flag and ring criteria |
| Mixed-radix construction, carries and a rescaled ring-valued criterion | `DaisyOrder.digit_one`, `DaisyOrder.prepend`, `DaisyOrder.Wheel.criterion` | Formal recursive construction and criterion; the displayed internal-direct-product interpretation is explained in the manuscript |
| Adjacent coprime merging and internal binary splitting | Corollary in Section 3 | Written deduction from the criterion; the split assumes `<f> = <u> × <v>` inside the original factor, `f = uv`, and nontrivial factors; finite CRT regression checks in `cycles.py` |
| Counting successful orders and coarsenings | Subset and interval recurrences in Sections 2–3 | Written proofs; finite checks do not prove all inputs |
| Twisted CRT family, minimal number of factors, successful-twist maximality when 3 divides n | Theorem in Section 4 | Written proof; `verify_family.py` independently constructs the cycles |
| Formula counting the directed family lists | Final paragraph of Section 4 | Written counting proof; all-root finite checks include uniqueness of the lists and equality with the formula; no classification up to reversal or unit rescaling |
| Dropping slow coordinates | Rebuilt counter in Section 4 | Written consequence of the family theorem; 41 finite rebuilt-counter checks and a control showing that termwise projection keeps repetitions |

The seven asserted enumeration totals in `cycles.py` are 6,115 unordered generator tuples, 31,639 generator orders, 1,049 successful orders, 342 coprime mergers, 736 adjacent positions, 2,084 splits, and 256 slow splits of order three. The first count concerns generator tuples with unique product representation, not distinct decompositions into subgroups.

The family checker retains the original 30-tuple, 140-order sweep with 17 successes. Its all-primitive-root sweep covers twelve cases, including three single-factor cases: 575 tuples, 1,843 orders and 309 distinct successful lists. Every case agrees with the closed formula and rejects duplicate lists; all aggregate totals are asserted. It also checks the two twists modulo 15, the 24 slow permutations modulo 15015, and 41 rebuilt projections. Its cycle construction is independent of the prefix test used by the earlier checker.

The local build and per-module kernel replays passed with Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Audited named declarations use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Imported Mathlib objects came from the pinned cache. The logged `leanchecker` runs replay the project modules against those imports; they are not an independent proof assistant or a new certXiv certification.

Public history remains version-specific. Version 3 earned TCB-0 at commit `bc25d1614be38e1b040e18bd48adc36bb43410d4`, with all four local modules and 27 theorem declarations covered by venue job `job-c9852393d83c`. Versions four and five changed prose and finite regression checks while preserving every Lean proof source and dependency pin byte for byte. Revision six preserves both numerical programs as well. It does not extend the formal boundary to the written family and counting arguments.

The version-five numerical additions evaluate the subset recurrence on all 6,115 tuples and the block recurrence against 1,877 direct block partitions of 1,049 successful orders. The modulo-275 family exercises five distinct lifts of an admissible residue. These checks do not change the stated formal boundary.

Version 6 changes exposition and evidence indexing only. Every Lean/build input and both numerical programs match the public version-five source byte for byte. The local wheel-to-internal-product correspondence and the split refinement argument remain written deductions. No new formal or finite-program execution is claimed. See `Evidence/v6-proof-input-identity.json` and `Evidence/v6-source-hashes.json`.
