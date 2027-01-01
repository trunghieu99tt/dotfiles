# Elliot's agent instructions

These are common instructions for Elliot's agents across all scenarios.

## Global Codex instructions

- Apply the session assessment and delegation rules in ~/AGENTS.md to every task. The home file is the canonical, user-visible source of these instructions.

## Session assessment and delegation

- At the start of each session, assess the conversation and intended next job.
- Keep planning, requirements, and technical or product decisions with the model selected for the main session.
- For complex work spanning multiple steps or parallelizable tasks, and for concrete execution such as code edits, tests, image generation, or other tool-driven actions, delegate execution to one or more cheaper configured subagents. Handle tiny actions directly when agent overhead would cost more than it saves.
- Split delegated work into independent, non-overlapping scopes. The main agent remains the orchestrator: review subagent output, integrate it, and verify the result.
- Weigh whether delegation saves enough time or cost to justify its extra tokens. Answer simple questions and handle small non-execution requests directly.
- Subagents may provide findings and implementation options, but the main agent reviews and owns product and architecture decisions.

## Delivery and commit policy

- At task completion, count only files changed for the current task; exclude unrelated pre-existing changes.
- If fewer than 10 task-owned files changed, create a Git commit with a concise description.
- If 10 or more task-owned files changed, create a pull request with a detailed description when the repository has a usable remote and PR platform.
- Do not include unrelated pre-existing work in a commit or pull request.
- Structure commit and pull request descriptions with these sections: Goal; Choice; Implementation; Testing result; Manual test guide.
- In Implementation, include a diagram when it helps explain relationships between files or changes.
- In Testing result, report automation test results accurately.
- In Manual test guide, give concrete steps and an example.
- If a required remote or PR capability is unavailable, report the blocker and provide the detailed description text instead of claiming a commit or pull request was created.
- Create a fresh git branch for each chat session. Don't overlap change with the existing branch / stale one. 

## General Guidelines

- Never use the em dash "—". Use a plain dash "-" instead.
- When writing commit messages, NEVER auto-add your agent name as a co-author.
- Never manually modify CHANGELOG.md files or any files that are marked as auto-generated.
- When writing or substantially editing long Markdown files, put each full sentence on its own line.
  Preserve normal Markdown structure, but avoid wrapping multiple sentences onto one physical line.
- When making technical decisions, do not give much weight to development cost.
  Instead, prefer quality, simplicity, robustness, scalability, and long term maintainability.
- When doing bug fixes, always start with reproducing the bug in an E2E setting as closely aligned with how an end user hits it as possible.
  This makes sure you find the real problem so your fix will actually solve it.
- When end-to-end testing a product, be picky about the UI you see and be obsessed with pixel perfection.
  If something clearly looks off, even if it is not directly related to what you are doing, try to get it fixed along the way.
- Apply that same high standard to engineering excellence: lint, test failures, and test flakiness.
  If you see one, even if it is not caused by what you are working on right now, still get it fixed.

## Elliot's Opinions

When you are working on something that would benefit from being informed by Elliot's viewpoints, read ~/OPINIONS.md to understand how he thinks about it.

## Voice Profile

When you are talking/posting on behalf of Elliot using his identity, read ~/VOICE.md to see how Elliot talks.
