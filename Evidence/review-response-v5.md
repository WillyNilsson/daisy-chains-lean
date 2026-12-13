# Response to the public version-four AI review

The response concerns the public review of certxiv:2612.00061v4, retrieved 13 December 2026. Project direction: Willy Nilsson; mathematical work, verification and revision: ChatGPT/Codex.

1. The abstract now states that B = 1 minus the product of the generators must be a unit, in addition to the proper-prefix tests. The one-factor case retains this nonvacuous requirement.
2. The order-two obstruction is now proved from the last prefix for arbitrary preceding orders. The split enumeration expressly requires a,b > 1.
3. The all-root checker adds the tuple (11,25), where gcd(10,5)=5. It checks every primitive root and power-admissible twist, with five lifts of the relevant residue: 320 tuples, 640 orders and 160 distinct successful lists. The twelve-case totals are 575, 1,843 and 309. The existing cycle checker independently evaluates W for all 6,115 generator tuples and C for 1,049 successful orders against 1,877 direct block partitions.
4. Preece 2008 Theorem 4.1 (printed pages 303–304) and Theorem 5.1 (310–311) provide conditional two-prime-power constructions. Preece–Vaughan 2011 printed page 79 displays (8,79,27,16) modulo 91. These locations were read in the primary PDFs identified in primary-source-audit.md.

The general counting and extremal-family claims remain written arguments. The additions do not enlarge Lean coverage. The historical TCB-0 result remains tied to version three and its exact commit until a later venue replay is observed.
