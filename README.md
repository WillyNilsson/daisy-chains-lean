# A daisy chain for every odd modulus

Willy Nilsson directed the project. ChatGPT/Codex developed the mathematical argument, manuscript, proof code and checks. No independent human proof verification is claimed.

The published [version 3](https://certxiv.org/abs/certxiv:2612.00061v3) corrects the successful-twist qualification in the extremal-family theorem. certXiv verified its exact source commit `bc25d1614be38e1b040e18bd48adc36bb43410d4` at TCB-0: all four local Lean modules compiled and passed module-level kernel replay. Version 4 responds to its AI review by clarifying how a shorter chain is rebuilt after dropping coordinates, making the nonempty-factor hypothesis explicit, and checking the directed-family count across every primitive root in eleven small cases. Version 5 makes the unit condition explicit in the abstract, proves the order-two obstruction directly from the last prefix, identifies the earlier two-prime-power constructions, and adds finite coverage of multiple lifts and both counting recurrences. The Lean proof sources and dependency pins are unchanged.

## What is checked

- DaisyChains.lean proves Sun.daisy_iff_odd for every integer modulus above one. The cyclic successor wraps. Target.lean expands the conclusion in the named theorem Submission.odd_modulus_classification.
- Prefix.lean proves the flag and ring criteria. Wheel.lean proves the carry construction and DaisyOrder.Wheel.criterion, including a fixed rescaling.
- The interpretation, splitting and coarsening rules, extremal family and counts have written proofs. Run `python3 -I -S -B cycles.py` for independent finite checks of 31,639 generator orders, 736 adjacent positions, 2,084 splits, 256 slow splits of order three and the cited examples. All seven aggregate totals are asserted. The enumeration is supplementary.
- `python3 -I -S -B verify_family.py` independently constructs the cycles in the twisted family. In addition to the original 30-tuple sweep, it exhausts all primitive roots and power-admissible twists in twelve small cases: 575 tuples, 1,843 orders and 309 distinct successful lists. It verifies the closed count case by case and rejects duplicate lists; the additional modulo-275 case exercises five lifts of each admissible residue. `cycles.py` also checks the subset recurrence on all 6,115 tuples and the block recurrence on 1,877 block partitions of 1,049 successful orders. It also checks 41 rebuilt coordinate projections, the repeated-unit negative control for termwise reduction, and all 24 slow permutations in the five-factor example. The root certxiv.json selects both Python checks and the Lean project explicitly.

See CLAIM_MAP.md for the manuscript-to-proof boundary and REVISION_NOTES.md for the changes and exact replay commands.

## Source locations

- [Preece 2008, pp. 297 and 299](https://ajc.maths.uq.edu.au/pdf/41/ajc_v41_p297.pdf#page=3) gives the sign convention in the abstract and the odd prime-power construction in Theorem 2.1.
- [Preece 2009, Note 1.2 and Theorem 3.1](https://ajc.maths.uq.edu.au/pdf/45/ajc_v45_p157.pdf#page=7) covers eight examples and a conditional three-generator construction. Example 3.1 uses 19 and 16 modulo 91.
- [Preece and Vaughan 2011, pp. 90–93](https://ajc.maths.uq.edu.au/pdf/49/ajc_v49_p077.pdf#page=14) gives two refinement rules and examples with permutable generators. Their final digit changes fastest. Section 6 identifies the general reordering question.
- [Sun, Theorem and Remark 1.4](https://arxiv.org/pdf/1309.1679v9#page=3) states the prime-power result and asks for odd moduli.

## Reproduction

The project pins Lean 4.33.1 and Mathlib 0df444a360eaa60ab8c11dca51a86af692955474. From the project root with elan installed run

    lake exe cache get
    lake build
    lake env leanchecker DaisyChains
    lake env leanchecker Prefix
    lake env leanchecker Wheel
    lake env leanchecker Target

The source files contain the axiom commands. The local reports in AXIOMS.txt use subsets of propext, Classical.choice and Quot.sound. The 13 December 2026 build compiled the project sources against the pinned Mathlib source checkout and its object cache. Each of the four project modules was replayed separately with leanchecker, and certXiv subsequently repeated this verification for version 3 in job `job-c9852393d83c`. These checks use Lean's kernel against imported objects; they are not whole-dependency `--fresh` replays or independent implementations of Lean. Evidence/ records version-specific source hashes, results, review responses and checked primary-source passages. A new venue result must always be attributed to its own submitted version and commit.
