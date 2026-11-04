# New topic skill template

Create a separate folder with the same name as the new skill. Replace all placeholders and remove template commentary. The author and license of a generated skill must reflect the user's choices; do not automatically attribute it to this download's author. The name must be lowercase letters, numbers and hyphens, with no leading, trailing or repeated hyphens. Use a short capability description, ideally at most 60 characters.

```yaml
---
name: your-topic-skill
description: Short capability and use trigger.
license: USER-CHOSEN-LICENSE
metadata:
  author: USER-CHOSEN-AUTHOR
  version: "0.1.0"
---
```

# [Application] Skill

[One sentence explaining the job and the supported level. State what this skill cannot establish.]

## When to use

[Concrete triggers. Counter-triggers and excluded/high-stakes decisions.]

## Inputs and prerequisites

[Minimum task information, required readable files or tools. Reuse provided facts; ask only for inputs that change the decision.]

## Procedure

1. [Diagnose context and choose a branch.]
2. [Apply the core conditional rules below.]
3. [Check the result against evidence, exceptions and task-specific constraints.]
4. [Return a decision/action, rationale, uncertainty and next test.]

## Core rules

- **R1 [heuristic/evidence/hypothesis]:** When [context], ask [diagnostic], then [action]. Because [reason + evidence IDs]. Except [boundary/failure mode]. Check [observable result].
- [Keep only rules needed on most runs; link detailed branches. Do not describe an expert persona.]

## Reference index

Include only files you actually create. Each link should say when to load it. Suggested structure:
- `references/evidence.md`: source register, short verified passages, coverage, labels and disagreements. Load to justify or challenge a rule.
- `references/examples.md`: realistic worked decisions and contrasting failure cases. Load for ambiguous applications.
- `references/tests.md`: task prompts, rubric, evaluation conditions, actual results or accurate links to separately stored private test records. Load when validating a change.

Use Markdown links with the real relative paths in the completed skill. Keep the detailed reference files one level from the main file. Do not link a private workbook into a public skill or add placeholders that look like completed evidence.

## Pitfalls

[Specific overgeneralizations, unsafe actions and cases requiring abstention or expert review.]

## Verification

[How to tell whether an application succeeded. Representative tested cases and real limits. Separate source verification from task-performance evaluation. Never claim broad improvement without comparative results.]

## Maintenance

Last checked: [date]. Revisit when [source/context/failure trigger]. Recheck [affected evidence and tests] before updating [rule].
