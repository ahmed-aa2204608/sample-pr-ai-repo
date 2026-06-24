Review this merge request.

MR: [ty] Recognize exhaustive matches over finite tuples
Project: astral-sh/ruff  (MR !26132)
Author: charliermarsh
Branch: charlie/fix-bool-tuple-match-exhaustiveness -> main
Commits: base f7fd8fc4bc41 -> head 0fb0ba1da6a0

Description:
Shared bounded type-expansion logic used during overload resolution to compute match reachability. Tuple products capped at 64 alternatives.

The review packet is in `.ci-agent/`:
- mr.diff               full diff (base...head)
- changed_files.txt     files added/modified/deleted/renamed
- issue_packet.json     structured MR metadata
- response_schema.json  the exact shape your final JSON must match

Begin by reading mr.diff and changed_files.txt. Investigate only as far as the change requires. Then emit your final review as a single ```json block.
