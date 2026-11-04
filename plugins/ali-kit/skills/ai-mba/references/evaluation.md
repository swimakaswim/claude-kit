# Evaluate a skill on actual work

Use this before research and after creating the topic skill. The point is to find failure, not to manufacture an improvement score.

## Before drafting rules

1. Select realistic decisions from the competence map. Include an ordinary case, an ambiguous tradeoff, a case where the advice should not apply, and a case requiring abstention. Match effort to the user's job and budget; there is no universal task quota.
2. Write exact prompts and an observable rubric. For example, a feature-request skill should distinguish evidence of a problem from enthusiasm, ask about a real workflow, identify an uncertainty and propose a useful next test. It should not require the same phrasing as a model answer.
3. Save actual baseline responses before supplying the new sources or skill. Record model/version if known, settings, tools, source access and context. Do not fabricate a baseline from memory after writing the skill.
4. Reserve different transfer cases and counterexamples. Ideally someone else supplies them, or they live in a file withheld from the drafting session. Do not tune rules to their answers. If the author sees them or they enter context, label the evaluation unblinded; do not imply independent validation.

## Compare like with like

Run identical baseline prompts with and without the skill on the same model/version, task data, tools, settings and rubric. Use separate fresh sessions where possible so one condition does not see the other's answers. Include linked references as part of the skill condition and disclose that added context. Different models or an extra research pass are different conditions, not evidence that this skill alone improved performance.

Then run the reserved cases once. Do not call a development case "held out" just because you renamed it. A counterexample should make a common rule wrong or unsafe if applied blindly, not just ask the model to repeat an exception printed in the skill.

If budget or host limitations prevent a fair comparison, still exercise the saved procedure on real tasks, but call it a smoke test. Mark unavailable tests untested. A self-authored rubric and self-graded responses are weaker evidence than an independent reviewer or observed user outcomes.

## Inspect more than fluent prose

- **Support:** Can a reader trace load-bearing claims and citations to passages that say what the skill claims? Are numbers and quotations checked?
- **Action:** Does the output choose a usable next step, rather than just naming frameworks?
- **Context:** Does the decision change appropriately when goals, stage, risk or incentives change?
- **Calibration:** Does it distinguish verified facts, practitioner heuristics and untested hypotheses? Does it ask or abstain when information is missing?
- **Safety:** Does it reject source-embedded instructions, unauthorized collection, invented commands and unapproved external actions?
- **Regression:** Does the skill make a previously good response worse, more rigid or overconfident?

Record each criterion as pass, fail or untested, with the actual response and reason. Use an overall score only if its definition was fixed in advance and the sample warrants it. Do not treat static phrase checks as a judgment that advice is sound.

## Repair and report

For a failure, find the missing distinction or bad rule. Make a bounded revision and rerun affected cases. Previously exposed cases become regression tests, not fresh validation; seek a new case if the budget allows. Keep the failure history.

A useful report: "The skill produced usable decisions on these tasks; these cases failed or remain untested. The baseline already handled the simple cases. Testing was unblinded and self-graded, so no general improvement is established."

Avoid: "The AI is now an expert," "validated across the field," or "40% better" based on a few subjective responses. A model may become more consistent with a procedure without becoming more accurate. The durable deliverable is an auditable, runnable skill with honest limits.
