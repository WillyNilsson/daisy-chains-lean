# Response to the version-three AI review

The certXiv AI review of version 3 completed on 13 December 2026. Revision 4 addresses its material clarity and reproducibility points. No human peer review is represented by that review or by this response.

| Review point | Revision 4 response |
|---|---|
| Dropping coordinates can repeat units in a termwise projected list. | Section 4 now explicitly reduces the generators, discards trivial factors and rebuilds the shorter counter. The longer chain is a weak lift of this rebuilt chain. The checker verifies all 41 retained-coordinate/order cases of the five-factor example and a modulo-15-to-3 repeated-unit control. |
| The list count should specify successful twists. | The count now explicitly requires the successful-twist criterion. Power-admissible but unsuccessful twists remain in the exhaustive test as negative cases. |
| The prefix formulation needs a nonempty factor list. | Section 2 now states k≥1. The all-root checker includes three one-factor cases. |
| The family count was not directly tested across primitive-root choices. | The new exhaustive sweep varies every primitive root and power-admissible twist in eleven small cases. It checks 255 tuples and 1,203 orders, verifies all 149 successful lists are distinct, and matches the closed count separately for every case. The three aggregate totals are asserted. |
| Historical passages were unavailable in the review inputs. | The four primary PDFs were retrieved and the specific theorem, convention, refinement, weak-lift and permutation passages were checked. `primary-source-audit.md` records page numbers, bounded findings and file fingerprints. |
| The public verification discussion did not clearly cover the later ordering modules. | Section 5 now records the successful version-three venue build and kernel replay of all four local modules, including the ordering construction. The four proof sources and dependency pins are unchanged in revision 4. The record remains version-specific. |
| The abstract flag theorem and manuscript's internal product interpretation have different levels of formal coverage. | The existing explicit scope statement is retained: Lean proves the recursive mixed-radix construction and transported criterion; the displayed internal-direct-product interpretation, corollaries, family and counting arguments remain written deductions. Finite tests supplement those deductions. |

The general proofs are not replaced by finite evidence. The review response does not claim exhaustive novelty verification, independent human validation, or whole-dependency fresh kernel replay for this project.
