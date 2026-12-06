---
name: pragmit
description: MUST use during implementation of code or product changes after requirements are clarified. Choose the simplest maintainable solution that satisfies them, avoid unnecessary complexity, validate proportionally, and keep delivery focused and commit-ready.
---

# Pragmatic Implementation

“Pragmit” means **pragmatic + commit**.

## Trigger conditions

Load this skill after requirements are clarified and before making code or
product changes. Use it for feature work, bug fixes, refactors requested by the
user, and implementation-level configuration or test changes. Do not use it as
a substitute for clarification or as a reason to expand the requested scope.

Optimize for a correct, understandable solution that fits the project—not
novelty, theoretical flexibility, or the fewest lines at any cost.

## Workflow

1. **Honor the clarified requirements.** Treat the requirements and acceptance
   criteria from the `clarify` workflow as the scope. If implementation reveals
   a material ambiguity, pause and clarify it rather than silently changing the
   scope.
2. **Inspect before changing.** Read the relevant code, tests, and project
   conventions. Identify the smallest set of changes that can meet the
   requirements.
3. **Choose the simplest sufficient approach.** Prefer existing language,
   framework, patterns, and dependencies. Avoid adding abstractions,
   dependencies, configuration, frameworks, or generalized extension points
   unless they solve a real requirement or remove meaningful complexity.
4. **Implement narrowly.** Make the minimum cohesive change. Avoid unrelated
   refactors, speculative features, premature optimization, and broad
   compatibility layers. Preserve existing behavior outside the requested
   scope.
5. **Validate proportionally.** Run relevant tests, checks, or manual
   verification appropriate to the change. Add or update tests for meaningful
   behavior, especially edge cases and regressions. Do not claim checks passed
   unless they were actually run.
6. **Review delivery.** Inspect the diff for scope, correctness, accidental
   files, and consistency with the project. Leave the change small and
   understandable.

## Decision principles

- Prefer the least complex solution that fully satisfies the requirements.
- Do not use a technology, design pattern, or architecture merely because it
  is fashionable or available.
- Prefer straightforward code over clever code; optimize for maintainers who
  will read and change it later.
- Add a dependency only when its concrete benefit outweighs its cost and the
  project has no adequate existing solution.
- Do not omit necessary safeguards, error handling, accessibility, security,
  or tests in the name of simplicity. “Simple” means no unnecessary complexity,
  not incomplete or fragile.
- When trade-offs are meaningful, briefly record the chosen approach and why
  in the implementation process log. Do not record private internal
  chain-of-thought.

## Commit hygiene

- Keep changes commit-ready: focused, reviewed, and free of unrelated files.
- Do not stage or commit unrelated user changes.
- Do not create a Git commit unless the user explicitly asks for one or the
  active task clearly requires it. If asked to commit, stage only the files
  relevant to the task, review the staged diff, and use a concise message that
  describes the change.
- If no commit was requested, leave the work uncommitted and report that
  clearly when summarizing the result.
