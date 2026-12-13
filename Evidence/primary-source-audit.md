# Primary-source audit for revision 4

Checked on 13 December 2026 by ChatGPT/Codex under Willy Nilsson's direction. These are bounded checks of the specific historical statements in this manuscript. They are not an exhaustive priority search. The source PDFs were read directly; their text and selected rendered pages were compared with the cited statements. Copyrighted PDFs are not redistributed here.

| Source | Passages checked | Result |
|---|---|---|
| D. A. Preece, *Daisy chains—a fruitful combinatorial concept*, Australas. J. Combin. 41 (2008), 297–316. [Primary PDF](https://ajc.maths.uq.edu.au/pdf/41/ajc_v41_p297.pdf) | Printed p. 299, Theorem 2.1; pp. 310–311, Theorem 5.1 and examples | The prime-power power listing and the conditional coset construction have the scope stated in the manuscript. Preece uses forward differences; negation converts that convention to Sun's. |
| D. A. Preece, *Daisy chains with three generators*, Australas. J. Combin. 45 (2009), 157–174. [Primary PDF](https://ajc.maths.uq.edu.au/pdf/45/ajc_v45_p157.pdf) | Printed p. 160, Note 1.2; p. 163, Theorem 3.1 and Example 3.1 | The eight cited moduli are 105, 165, 195, 231, 255, 273, 315, 345. The conditional three-factor construction has factor orders φ(n)/6, 3, 2 and the stated extra conditions. Example 3.1 uses x=19, y=16 modulo 91. |
| D. A. Preece and E. R. Vaughan, *Daisy chains with four generators*, Australas. J. Combin. 49 (2011), 77–93. [Primary PDF](https://ajc.maths.uq.edu.au/pdf/49/ajc_v49_p077.pdf) | Printed pp. 78–79, convention; pp. 89–91, refinement Rules 1 and 2; pp. 91–92, weak lifts; pp. 92–93, permutations | Their final printed digit changes fastest, so generator tuples must be reversed for our convention. Their weak-lift construction reduces generators and omits trivial factors, producing a shorter counter. It does not assert that the original longer list becomes repetition-free under termwise reduction. The modulo-571 pair and seven six-order examples match the manuscript and regression inputs. |
| Z.-W. Sun, *Some new problems in additive combinatorics*, arXiv:1309.1679v9. [Primary PDF](https://arxiv.org/pdf/1309.1679v9) | Preprint p. 3, Theorem 1.4 and Remark 1.4 | The theorem gives the odd prime-power case, with cyclic differences aᵢ−aᵢ₊₁. The remark asks for the conclusion whenever n>2 is odd. This is the precise conjecture addressed by the existence theorem. |

The seven four-generator examples, in the source's slowest-first convention, are

| Modulus | Source tuple |
|---|---|
| 225 | (46, 118, 76, −1) |
| 261 | (190, 46, 88, −1) |
| 275 | (126, 56, 232, −1) |
| 279 | (37, 190, 94, −1) |
| 315 | (31, 127, 211, −1) |
| 319 | (78, 262, 12, −1) |
| 341 | (243, 287, 218, −1) |

The modulo-571 source tuples are (64, 167, 461, −1) and (64, 461, 167, −1). `cycles.py` tests the source convention correctly by reversing tuples before evaluating the fastest-first counter.

## Retrieved PDF fingerprints

These SHA-256 values identify the exact primary files read. They are not mathematical certificates.

| File | SHA-256 |
|---|---|
| Preece 2008 | `7ae418e364d5d134ddeebc9a60bcf18db1093c66466ddf986748878031979e7a` |
| Preece 2009 | `57704613d7973cbb1faeb4fd4574c48448c535584bb27cb54a05cfe37291537f` |
| Preece–Vaughan 2011 | `ca9b057bac55f46af3fca659ded45b74ccca4f5321fcfa869d1c2867a87851fd` |
| Sun v9 | `585d2be6067c015021ceb741710b1cbb1ad46d1c71eeef33455c96e81aaba417` |

The venue's bibliographic index did not match the three Preece references. Direct inspection of the journal's primary PDFs resolves the cited local passages; it does not turn an unresolved index match into an independently verified bibliographic identifier.

## Version-five locator follow-up

The original Preece 2008 PDF, printed pages 303–304, states Theorem 4.1 for n=p^i q^j with distinct odd primes, xi(n)=4 and the additional generator/congruence conditions. Printed pages 310–311 state Theorem 5.1 for p^i q^j or pqr under its coset hypotheses. The original Preece–Vaughan 2011 PDF, printed page 79, displays the modulo-91 tuple (8,79,27,16). These readings use the same PDF fingerprints recorded above.
