# Response to the public version-five AI review

The public review `rev-4f57086f9e42` read source commit `083ace8fb036529d0ed8df221a66b7d1a12f2afe`. It recommended minor revisions. This response addresses its concrete scope and evidence points without changing proof sources or finite programs.

## Internal split hypothesis

Accepted. The word “split” left an intended structural premise implicit. The corollary now requires the internal subgroup equality `<f> = <u> × <v>` inside the old cyclic factor, `f = uv`, and both factors nontrivial. This implies coprimality from `ord(f) = ord(u) ord(v) = lcm(ord(u), ord(v))`. The proof explicitly preserves independence from every other digit, the total product and B, and all retained prefix tests. The one intermediate prefix is precisely the displayed new test. Merely requiring `f = uv` and trivial intersection is not used as a sufficient hypothesis. The CRT enumeration already constructs these internal splits and is unchanged.

## Local formal correspondence

A new paragraph beside the prefix theorem identifies the external cyclic product and its multiplicative equivalence to the unit group, the inverse-total-product rescaling, the zero/one-based level conversion, and the unit witnesses required in `Wheel.criterion`. The abstract names the unit group of a finite commutative ring. These remain explanatory written specializations; there is no new Lean declaration or expanded formal claim.

## Current evidence inventory and script attribution

The current version-six inventory is explicit and includes both unchanged numerical programs. The older `source-hashes.json` is labeled a legacy preparation inventory, not a current manifest. Historical receipts are preserved verbatim. The README attributes the rebuilt-coordinate checks to `verify_family.py`. It also states that the recurrence comparisons are asserted, whereas 1,877 is a printed aggregate; the faster cutoff evaluation is a written derivation. No new numerical or proof execution is claimed.

The six-page PDF was rebuilt and the affected layout was inspected. The source identity receipt and current release inventory bind this revision to the actual version-five public source. A source-level mathematical clarification is distinct from a new venue replay or independent human review.
