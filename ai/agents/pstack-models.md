# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit the subagent `model` and spawn a general-purpose subagent). Alias entries in a panel list still count toward its fan-out.
# defaults: 3
# budget: medium (high)
feature, refactoring: gpt-6.2-sol-medium
bug-fix: gpt-6.2-sol-medium
perf-issue: gpt-6.2-astra-high
hillclimb: gpt-6.2-sol-medium
judgment and prose: gpt-6.2-astra-high
arena runners: gpt-6.2-astra-high
arena cross-judge pool: gpt-6.2-astra-high
swarm workers: gpt-6.2-sol-medium
interrogate reviewers: gpt-6.2-astra-high
