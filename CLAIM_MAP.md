# Claim and evidence map

Preparation revision, 13 December 2026. Project direction: Willy Nilsson. Mathematical, formal and audit work: ChatGPT/Codex.

| Manuscript claim | Formal declaration or evidence | Scope |
|---|---|---|
| For every integer n > 1, a cyclic daisy chain on the units modulo n exists exactly when n is odd | `Sun.daisy_iff_odd`; expanded `Submission.odd_modulus_classification` in `Target.lean` | Complete formal theorem, including the wraparound difference and both bijections |
| Necessary and sufficient prefix subgroup criterion | `DaisyOrder.Flag.criterion`, `DaisyOrder.ring_criterion` | Formal abstract flag and ring criteria |
| Mixed-radix construction, carries and a rescaled ring-valued criterion | `DaisyOrder.digit_one`, `DaisyOrder.prepend`, `DaisyOrder.Wheel.criterion` | Formal recursive construction and criterion; the displayed internal-direct-product interpretation is explained in the manuscript |
| Adjacent coprime merging and binary splitting | Corollary in Section 3 | Written deduction from the criterion; finite regression checks in `cycles.py` |
| Counting successful orders and coarsenings | Subset and interval recurrences in Sections 2–3 | Written proofs; finite checks do not prove all inputs |
| Twisted CRT family, minimal number of factors, successful-twist maximality when 3 divides n | Theorem in Section 4 | Written proof; `verify_family.py` independently constructs the cycles |
| Formula counting the directed family lists | Final paragraph of Section 4 | Written counting proof; no exhaustive classification up to reversal or unit rescaling |

The seven asserted enumeration totals in `cycles.py` are 6,115 unordered generator tuples, 31,639 generator orders, 1,049 successful orders, 342 coprime mergers, 736 adjacent positions, 2,084 splits, and 256 slow splits of order three. The first count concerns generator tuples with unique product representation, not distinct decompositions into subgroups.

The new family checker considers 30 tuples and 140 orders over eight moduli, obtaining 17 successful orders. It also checks the two twists modulo 15 and the 24 slow permutations in the five-factor example modulo 15015. Its cycle construction is independent of the prefix test used by the earlier checker.

The local build and per-module kernel replays passed with Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. Audited named declarations use only subsets of `propext`, `Classical.choice` and `Quot.sound`. Imported Mathlib objects came from the pinned cache. The logged `leanchecker` runs replay the project modules against those imports; they are not an independent proof assistant or a new certXiv certification.

Public history must remain version-specific. The existing version-one TCB-0 result covers that version's existence theorem. Version two currently reports TCB-2 numerical replay. A future result for this branch must be recorded with its exact submitted commit.
