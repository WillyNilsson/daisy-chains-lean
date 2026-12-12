# A daisy chain for every odd modulus

Version 1.0 · 12 December 2026

Willy Nilsson directed the project. ChatGPT/Codex developed the technical argument, formalization, checks and manuscript. This repository contains the modular theorem only.

The default build target is DaisyChains. Lean is pinned to 4.33.1 (819816b2e0a3bf405af45ae5c7af2491d8f5bee6), Mathlib to 0df444a360eaa60ab8c11dca51a86af692955474. From this directory with elan and Git installed, use a clean checkout.

    lake exe cache get Mathlib.RingTheory.ZMod.UnitsCyclic Mathlib.Data.Nat.Factorization.Induction Mathlib.Logic.Equiv.Fin.Basic Mathlib.Tactic.Ring Mathlib.Tactic.NormNum Mathlib.Data.Nat.PrimeFin
    lake build
    lake env leanchecker DaisyChains
    lake env lean Target.lean

The first command fetches cached dependencies. The build can compile dependencies from source if the cache is unavailable. Keep the manifest. The build checks the proof, including both directions. The last command is a separate statement check with the increment and wrap written out. It does not add an assumption to the build.

* Sun.next, lines 19–20, implements cyclic succession.
* Sun.paired_pack splits the ordinary edge and block wrap. Sun.prime_base and Sun.prime_lift supply the arithmetic, then Sun.assemble orders the prime-power factors.
* Sun.reduced_residue_cycle, line 304, gives the positive direction with permutations as equivalences. This is the statement asked for by [Zhi-Wei Sun, Remark 1.4](https://arxiv.org/pdf/1309.1679#page=3).
* Sun.odd_of_cycle rules out even n via the map to ZMod 2. Sun.daisy_iff_odd, line 329, combines both directions for n greater than one.
* Both printed axiom reports should list only propext, Classical.choice and Quot.sound. No proof of a general finite-ring classification is included.

The local run used the pinned toolchain and archive snapshots of dependencies with Lake path overrides. The default build completed, leanchecker exited successfully and the explicit target typechecked. A fresh public network checkout and any venue replay are separate tests.

To regenerate the paper use XeLaTeX twice on source.tex. The bibliography is embedded. No third-party assessment or priority determination is implied.
