# A daisy chain for every odd modulus

Revision 6 clarifies the written internal binary split rule. A split now explicitly assumes the subgroup equality `<f> = <u> × <v>` inside the original factor, with `f = uv` and both factors nontrivial. Thus the new factors remain independent of every other digit. Their coprime orders follow from the equality, and the proof identifies exactly the one newly introduced prefix test. Section 2 gives the local correspondence with `DaisyOrder.Wheel.criterion`; this remains a written specialization, not an added formal declaration.

All four Lean files, the dependency/build pins, `certxiv.json`, `cycles.py` and `verify_family.py` are byte-identical to public version 5 at `083ace8fb036529d0ed8df221a66b7d1a12f2afe`. No Lean or numerical program was rerun for this prose revision. The rebuilt six-page PDF was visually inspected. `Evidence/v6-proof-input-identity.json` binds all ten unchanged inputs, including both numerical programs, to that public commit. `Evidence/v6-source-hashes.json` is the current release inventory; the older inventories are explicitly historical in `Evidence/README.md`.

`cycles.py` checks the prefix criterion against actual cycles, the adjacent merges and internal CRT splits, and all seven aggregate totals. Its version-five additions compare the subset recurrence on all 6,115 tuples and the block recurrence with 1,877 direct block partitions of 1,049 successful orders. The aggregate 1,877 is printed; the recurrence comparison is asserted. The prefix-sum/last-prime-position optimization remains a written derivation.

`verify_family.py` independently constructs the twisted CRT family and checks every primitive root and power-admissible twist in twelve small cases: 575 tuples, 1,843 orders and 309 successful lists. The modulo-275 case exercises five distinct lifts of an admissible residue. This program also checks 41 rebuilt coordinate projections, the repeated-unit control for termwise reduction, and all 24 slow permutations in the five-factor example. These are retained version-five results, not new executions.

The root `certxiv.json` selects both numerical programs and the Lean project. `CLAIM_MAP.md` states the formal/written boundary. The public version-five record reports TCB-0 at the exact source above, in job `job-c2ecf762c34c`; that result remains version-specific and does not certify the new prose before its own venue processing.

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
