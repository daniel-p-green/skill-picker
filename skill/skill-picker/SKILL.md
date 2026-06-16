---
name: skill-picker
description: Helps Codex choose, compare, and combine installed skills for a task. Use when the user asks which skills to use, asks whether any installed skills apply, wants better output from skill use, requests skill routing, wants a multi-skill stack, or asks to compare skill options before starting work.
---

# Skill Picker

## Purpose

Use this skill to turn a user request into a deliberate skill stack. Recommend enough skills to improve the work, while keeping each recommendation tied to a concrete role.

The goal is higher-quality execution through better skill selection.

## Inventory Boundary

Route from the skill metadata visible in the current thread: skill names, descriptions, and paths. Treat that inventory as the source of truth for currently available skills.

Do not claim that a skill exists unless it appears in the current inventory or has been verified on disk. If a skill was just installed or created, the current thread may have stale metadata; say that a fresh thread or skill refresh may be needed before it routes automatically.

Use filesystem inspection only when the user asks to audit installed skills, verify installation, or package local skill files.

## Routing Workflow

1. Identify the user's job-to-be-done, desired artifact, risk level, and success criteria.
2. Scan visible skill metadata for direct matches and useful supporting roles.
3. Pick one lead skill that should shape the main workflow.
4. Pick supporting skills that improve execution, source fidelity, verification, packaging, or polish.
5. Choose the stack size from the task complexity.
6. Explain the execution order and what each skill contributes.
7. Stop after the recommendation when the user only asked for routing.
8. If the user asked to do the task, read each selected skill's `SKILL.md` before using that skill.

Do not load every candidate skill body during routing. Load a skill body only after selecting it for actual use, or when visible metadata is insufficient to distinguish between close candidates.

## Stack Size

Use 4-6 skills as the normal default for ambiguous, non-trivial, public, or quality-sensitive work. Adjust the count to fit the task:

- **1-2 skills**: tiny, direct, or already well-scoped tasks where extra skills would add friction.
- **3-4 skills**: focused implementation, writing, research, or review tasks with one clear artifact.
- **4-6 skills**: open-ended work, public artifacts, design/build tasks, writing plus verification, or tasks where quality improves from multiple perspectives.
- **6-8 skills**: complex, high-stakes, cross-domain, or multi-artifact work where each skill has a distinct role.

When the user requests a minimum number of skills, satisfy that preference unless too few available skills are honestly relevant. When recommending more than 6, group skills by role so the output stays readable.

## Selection Heuristics

Prefer skill stacks that cover distinct roles:

- **Lead workflow**: the main domain, artifact type, or operating method.
- **Implementation**: coding, design, document, media, data, automation, or tool execution.
- **Source fidelity**: extraction, research, evidence review, citations, provenance, or claim boundaries.
- **Quality pass**: critique, audit, accessibility, code review, testing, validation, or polish.
- **Packaging**: README, PR, release, presentation, PDF, video, handoff, or public-share preparation.
- **Tool bridge**: a connector or plugin-specific workflow needed to inspect or change the real surface.

When many skills apply, choose the set that covers different roles. Avoid recommending near-duplicates unless the user is explicitly comparing them.

## Recommendation Format

Use this shape unless the user asks for another format:

```text
Recommended stack:

Lead:
1. skill-name - role: why it should shape the work.

Supporting:
2. skill-name - role: what it adds.
3. skill-name - role: what it adds.
4. skill-name - role: what it adds.

Execution order:
1. Start with ...
2. Then use ...
3. Finish with ...

Skip:
- skill-name - why it is not needed here.
```

Keep explanations concrete. Say what each skill contributes to the final artifact, decision, or verification step.

## Combining Skills

Make the handoff explicit:

- Start with planning, discovery, or source-gathering skills before implementation skills.
- Use domain skills before critique or polish skills.
- Use verification skills after the artifact exists.
- Use packaging skills last.

If the user names a skill explicitly, include it unless it is unavailable or clearly harmful for the task. Explain conflicts briefly.

## Search Or Install

If no available skill fits the task, say so and recommend proceeding normally or using a skill-discovery workflow to search for an installable skill. Do not invent skill names as if they are installed.

If the task is about discovering new capabilities rather than choosing among installed skills, use the installed skill-discovery skill when one is available.

## Output Rules

- Default to 4-6 recommendations for non-trivial routing requests.
- Adjust down for tiny tasks and up for complex public or cross-domain work.
- Rank candidates by usefulness, not alphabetically.
- Name the lead skill.
- Be honest about weak fits.
- Say whether to proceed with the stack or ask the user to choose.
- Keep the response concise enough that routing does not become the work.
