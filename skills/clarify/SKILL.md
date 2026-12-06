---
name: clarify
description: MUST use before implementing any feature or requested change. Review context, resolve material requirement ambiguities with focused questions, and produce a concise, testable requirements handoff; do not begin implementation until material questions are resolved.
---

# Clarify Requirements

## Trigger conditions

Load this skill whenever the user asks to implement, add, modify, or fix a
feature or behavior. Use it even when the request appears clear: inspect context
and verify whether important requirements are missing. Also use it when a user
asks to define or refine requirements without asking for implementation.

The goal is to understand what success means, not to design or implement the
solution prematurely.

## Process

1. **Review the available context.** Read the user's request and relevant
   project documentation or code when it can answer a question. Do not ask the
   user to repeat information already provided or readily discoverable.
2. **Restate the goal internally.** Identify the intended outcome, who or what
   it affects, and what is explicitly in scope.
3. **Find material unknowns.** Check for gaps that could change the behavior,
   scope, compatibility, security, data handling, or acceptance of the result.
   Common areas include:
   - expected behavior and user flow
   - inputs, outputs, and error cases
   - boundaries, edge cases, and non-goals
   - constraints such as compatibility, performance, or accessibility
   - how completion should be validated
4. **Ask focused questions.** Ask only about unresolved points that materially
   affect the result. Prefer a small, grouped set of specific questions over a
   broad request for more detail. Offer concrete options when useful, and make
   clear which choice you recommend and why. Use the available question UI when
   appropriate; otherwise ask in plain conversation.
5. **Iterate only as needed.** Incorporate the user's answers, then ask another
   short round only if important ambiguity remains. Do not turn minor
   implementation choices into user questions when a safe, conventional choice
   can be made and recorded as an assumption.
6. **Produce a requirements handoff.** Once sufficiently clear, summarize the
   agreed requirements and acceptance criteria so the implementation workflow
   can proceed.

## Decision rules

- Do not start implementation while a material requirement is unresolved.
- If the request is already clear enough to act on, do not ask questions just
  to follow a checklist. Provide a brief understanding/requirements summary and
  proceed to the next requested workflow.
- Separate confirmed requirements from assumptions and recommendations.
- Never present an assumption as something the user confirmed. If an
  assumption could materially change the result, ask first.
- Respect the user's instruction to use judgment or proceed with defaults;
  state any consequential assumptions in the handoff.
- Do not invent requirements, acceptance criteria, or answers on the user's
  behalf.
- This skill clarifies requirements; it does not authorize extra scope or
  implementation work.

## Handoff format

Use the parts that apply; keep the handoff concise:

```text
Goal:
In scope:
Requirements:
Acceptance criteria:
Constraints:
Out of scope:
Assumptions:
Open questions: None / <questions>
```

Acceptance criteria should describe observable outcomes that can be checked,
not dictate an implementation unless the user has specified one.
