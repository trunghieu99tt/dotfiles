# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Task `model` and spawn `generalPurpose`). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: custom (cost-efficient: sonnet medium for implementation, opus high for hard reasoning)
# orchestrator: stays on the model and effort of the current session (no role line).
# escalation: when an implementation role (sonnet) fails verification twice in a row, respawn that task on opus high, then opus xhigh.
feature, refactoring: sonnet medium
bug-fix: sonnet medium
perf-issue: opus high
hillclimb: opus high
judgment and prose: opus high
arena runners: sonnet medium, opus high, inherit-parent
arena cross-judge pool: opus high, inherit-parent
swarm workers: sonnet low
interrogate reviewers: fable high, opus high, inherit-parent
