# A daisy chain for every odd modulus

Willy Nilsson directed the project. ChatGPT/Codex developed the mathematical argument, manuscript, proof code and checks. No independent human proof verification is claimed.

The published [version 1](https://certxiv.org/abs/certxiv:2612.00061v1) covers the odd-modulus theorem. This revision treats ordering, merging and splitting independent cyclic generators. It retains the original modular proof.

## What is checked

- DaisyChains.lean proves Sun.daisy_iff_odd for every integer modulus above one. The cyclic successor wraps. Target.lean expands the conclusion.
- Prefix.lean proves the flag and ring criteria. Wheel.lean proves the carry construction and DaisyOrder.Wheel.criterion, including a fixed rescaling.
- The interpretation, splitting and coarsening rules, extremal family and counts have written proofs. Run `python cycles.py` for independent finite checks of 31,639 generator orders, 736 adjacent positions, 2,084 splits, 256 slow splits of order three and the cited examples. The enumeration is supplementary.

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

The source files contain the axiom commands. The local reports are collected in AXIOMS.txt. They use subsets of propext, Classical.choice and Quot.sound. The local build reused the pinned Mathlib and dependency checkouts. It did not download and rebuild Mathlib from scratch. A separate local kernel replay with --fresh also checked the modules in a combined development against an initially empty environment. This uses the same Lean kernel.
