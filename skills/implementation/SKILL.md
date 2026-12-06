---
name: implementation
description: MUST use whenever asked to implement, add, modify, or fix code or product behavior. Follow clarify and pragmit, keep a timestamped process log, validate the result, and report the log location.
---

# Feature Implementation

## Trigger conditions

Load this skill for any task that changes or adds code, configuration, tests, or
product behavior, including bug fixes and feature implementation. Do not use it
for code explanations or advice that do not involve making changes.

## Required skill sequence

1. Load and use the `clarify` skill first. Establish a clear understanding of
   the goal, scope, constraints, acceptance criteria, and unresolved questions
   before making implementation changes.
2. Create the process log described below, including the proposed approach and
   a task list. Record the clarified requirements and any remaining assumptions.
3. Load and use the `pragmit` skill to guide the implementation.
4. If either required skill is unavailable or has no usable instructions, do
   not claim to have used it. Tell the user which skill is missing and ask
   whether to proceed without it.

## Process log

Create one Markdown log per feature, preferably under
`process-logs/<feature-name>-<YYYY-MM-DD>.md` in the working project. Do not
commit logs unless the user or project explicitly requests it.

Start from `templates/process-log.md`, or generate a new log with:

```sh
  sh skills/implementation/scripts/process_log.sh init \
  --file process-logs/feature-name.md \
  --task "Short feature title"
```

Before editing implementation files, fill in the log's requirements, approach,
reason for choosing it, alternatives or trade-offs considered, and TODO list.
Keep the approach explanation concise and useful for review.

Log each meaningful step as it happens, including decisions, implementation
work, validation, and any changes of direction:

```sh
  sh skills/implementation/scripts/process_log.sh log \
  --file process-logs/feature-name.md \
  --decision "Add validation at the API boundary" \
  --why "This rejects invalid input before it reaches persistence" \
  --evidence "Existing endpoint validation pattern in src/api/example.ts" \
  --result "Validation added; invalid payload test passes"
```

Each entry is timestamped in UTC and records:

| Column    | What to record                                                             |
| --------- | -------------------------------------------------------------------------- |
| Timestamp | Automatically added by the logger                                          |
| Decision  | The action or choice made                                                  |
| Why       | A concise rationale, including relevant trade-offs                         |
| Evidence  | Files, tests, user requirements, command output, or other verifiable basis |
| Result    | What changed or what validation showed                                     |

Record rationale summaries, not private internal chain-of-thought. Keep entries
factual and specific; do not invent evidence or results. If a step fails, log
the failure and the next action rather than silently omitting it.

Update TODO statuses in the process log as work progresses. Process logging is
part of the task and must happen automatically; do not wait for the user to ask
for it.

## Required completion logging

After implementation is complete and before responding to the user:

1. Update every TODO item to reflect its actual status.
2. Log a final step with the implementation summary, validation performed, and
   its result. Include relevant commands, tests, or other evidence.
3. Fill in the process log's **Final outcome** section, including remaining
   risks or follow-ups.
4. Tell the user where the process log was saved.

If a detail was not logged while working, add it at completion only when it can
be reconstructed from observed actions or evidence. Do not invent timestamps,
decisions, evidence, or results.
