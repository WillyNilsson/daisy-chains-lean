# Evidence inventories and replay scope

- `v6-source-hashes.json` is the complete current revision-six release inventory, excluding only that inventory itself.
- `v6-proof-input-identity.json` compares all four Lean modules, four configuration/pin files, and both numerical programs with public version 5 at `083ace8fb036529d0ed8df221a66b7d1a12f2afe`. This revision performed no new Lean or numerical execution.
- `source-hashes.json` is a legacy preparation inventory, retained verbatim. Its manuscript and numerical-program entries reflect earlier preparation stages and must not be used as the current release manifest.
- `v3-source-hashes.json`, `v3-venue-verification.json`, and the original build/kernel logs retain their historical scope.
- `v5-proof-input-identity.json` is the unchanged version-five record. Its eight-input comparison did not inventory the two revised numerical programs. The new ten-input comparison remedies that coverage for the unchanged version-six programs.
- `v5-cycles-replay.log` and `v5-family-replay.log` record the retained version-five finite runs. They have not been relabeled as version-six executions.
- `v5-public-status.json` records only the relevant fields from the anonymous public version-five venue response, including the exact source commit and verification job. The next revision's venue status remains pending until its own publication and replay.
- `v6-typesetting.log` is the actual new PDF build log. `review-response-v6.md` records the public-review response and exact written/formal boundary.
