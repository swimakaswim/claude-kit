---
name: kw-sync
description: Full knowledge work session in one call — brain dump, plan, execute, compound, then synthesize insights and update a running dashboard. Combines all kw skills into a single orchestrated flow with a persistent status dashboard.
argument-hint: "[brain dump, topic, or meeting notes]"
---

<sync_input> #$ARGUMENTS </sync_input>

# Sync

One command to run the full knowledge work loop — brainstorm, plan, work, compound — then synthesize everything into insights and update a persistent dashboard so you always know where things stand.

## When to Use

* "Sync me up", "Let's sync", "Full session on X"
* After a meeting, call, or thinking session where you want the full pipeline
* When you want to brain dump AND get a plan AND extract insights in one flow
* To update the running dashboard with current status

<critical_requirement>
This skill is an ORCHESTRATOR. It MUST invoke the actual sub-skills using the Skill tool — not do the work inline. The whole point is that the sub-skills have their own structured processes (parallel research agents, knowledge base searches, stale knowledge checkers, template matching, etc.) that you get for free by calling them. If you do the work manually instead of invoking the skills, you are defeating the purpose of this skill.

Steps 2, 4, 5, and 6 each have a `Skill:` call that MUST be executed via the Skill tool. Step 3 (synthesis) and Step 7 (dashboard) are done inline because they are unique to kw-sync.
</critical_requirement>

## Process

### Step 1: Determine mode

Two modes based on what the user provides:

| Input | Mode | What happens |
|-------|------|-------------|
| Brain dump / topic / notes | **Full sync** | Run Steps 2-8 |
| No input, just `/kw:sync` | **Dashboard update** | Skip to Step 7 (just refresh the dashboard from existing files) |

If the user just wants to update the dashboard without new input, jump to Step 7.

### Step 2: Brainstorm (pipeline mode)

**You MUST invoke the actual skill using the Skill tool:**

```
Skill: compound-knowledge:kw-brainstorm
Args: [pass the full brain dump text as the argument]
```

The skill runs in pipeline mode because `/kw:sync` is the orchestrator — this means:
- Skip all AskUserQuestion prompts inside the brainstorm skill
- Use best judgment on load-bearing questions (note them as open questions, don't block)
- Write output files without waiting for confirmation
- Return control to this flow when done

The brainstorm skill will write to `plans/brainstorm-{descriptive-name}.md`.

### Step 3: Synthesize insights

This is the step that makes `/kw:sync` different from running the skills individually.

<critical_requirement>
**READ EXISTING CONTEXT FIRST.** Before synthesizing, you MUST:

1. **Read `docs/kw-dashboard.md`** if it exists — this is the running strategic picture. The new brain dump is ONE INPUT into this picture, not a replacement for it.
2. **Read any existing `plans/` files** (brainstorms, strategy docs) that provide broader context.
3. **Identify the strategic narrative** — what is the user's overarching journey? (e.g., PMF search, GTM strategy, product development arc)

The synthesis must situate the new brain dump WITHIN the existing strategic context. A call transcript about one customer is a data point in a larger story — not the whole story.
</critical_requirement>

After the brainstorm, before planning, produce a **synthesis** — not a summary, but what this brain dump REVEALS when held against everything else on the dashboard.

<critical_requirement>
**Synthesis is NOT note-taking.** Do not summarize the conversation. The user can read the transcript. Instead, react to it the way a strategic advisor would: "This reveals X. Combined with what we already know about Y, it means Z. The implication is..."

Think of it as: if the user pasted this transcript into Claude Desktop, what would the response be? Not "here's what was discussed" but "here's what this surfaces that you might not have seen."
</critical_requirement>

The synthesis should:
- Name what the brain dump reveals that wasn't explicitly stated
- Connect it to existing dashboard context (prior syncs, learnings, narrative)
- Identify implications for the roadmap, positioning, product, or segments
- Be written in flowing prose, not bullet-point summaries

Append this synthesis to the brainstorm file.

### Step 4: Plan (pipeline mode)

**You MUST invoke the actual skill using the Skill tool:**

```
Skill: compound-knowledge:kw-plan
Args: [pass the brainstorm file path and a summary of the synthesis as the argument]
```

The plan skill runs in pipeline mode — skip interactive prompts, use defaults, write files automatically. It will:
1. Auto-classify work type and detail tier
2. Launch parallel research agents (past work, knowledge base, external)
3. Structure the plan using the appropriate template
4. Write to `plans/{type}-{descriptive-name}.md`

### Step 5: Confidence check (pipeline mode)

**You MUST invoke the actual skill using the Skill tool:**

```
Skill: compound-knowledge:kw-confidence
```

Runs in pipeline mode — produces the prose confidence assessment, skips interactive prompts. If gaps exist, they go on the dashboard as open questions. Don't block the flow.

### Step 6: Compound (pipeline mode)

**You MUST invoke the actual skill using the Skill tool:**

```
Skill: compound-knowledge:kw-compound
```

Runs in pipeline mode — scans the session for learnings, checks for duplicates/stale knowledge, saves 1-3 learnings to `docs/knowledge/`. Skips interactive prompts, auto-saves with sensible defaults.

If nothing is worth saving, the skill should recognize that and skip. Don't force it.

### Step 7: Update the dashboard

The dashboard is the persistent artifact that makes `/kw:sync` valuable across sessions. It lives in **`docs/kw-dashboard.md`**, the file on disk and the source of truth. Don't send it anywhere else unless the user asks.

<critical_requirement>
**ALWAYS READ THE EXISTING DASHBOARD FIRST.** If `docs/kw-dashboard.md` exists, read it in full before making any changes. The existing content is the accumulated strategic picture — every prior sync, every resolved question, every action item represents context that MUST be preserved.

**A new brain dump is an UPDATE to the strategic picture, not a replacement.**
</critical_requirement>

#### First-sync bootstrapping

If `docs/kw-dashboard.md` does NOT exist yet, you must bootstrap the strategic context before creating it:

1. **Read all files in `plans/`** — brainstorms, strategy docs, action plans. These contain the user's strategic history.
2. **Read all files in `docs/knowledge/`** — learnings from prior sessions.
3. **Build the initial dashboard from ALL available context** — not just the current brain dump. The Current Focus should reflect the full strategic picture. Prior brainstorms become historical synthesis entries.

The first sync must feel like a comprehensive strategic summary, not a narrow reaction to one input.

#### Updating an existing dashboard

If the dashboard already exists, update it — don't replace it.

**Dashboard structure:**

```markdown
# Knowledge Work Dashboard

> Last synced: [date and time]

## Roadmap: [current goal framing]

Phased roadmap showing where we are and what's ahead. Think in phases the user can focus on one at a time.

### NOW — [current phase name]
[What we're doing, where we're finding people/doing work, what we need to learn before moving on, what to ship during this phase]

### NEXT — [next phase name]
[What this phase is about, what it depends on from NOW phase, exit criteria]

### THEN — [future phase name]
[The end state, what channels/systems to build, what "repeatable" looks like]

## Strategic Narrative

The big picture in flowing prose. Where we are, the core tension, the bet, what could change everything, what keeps us up at night. This gets UPDATED with each sync (refined, not replaced) as the strategic picture evolves.

## Synthesis

What each brain dump *reveals* — not a summary, but what it surfaces when held against everything else we know. Collapsible by source. Newest first.

<details>
<summary><strong>[date] — [source/trigger description]</strong></summary>

[2-4 paragraphs of flowing prose. This is Claude's REACTION to the brain dump — what it reveals, what it means in context of the strategic narrative, what implications it has for the roadmap. NOT a summary of what was discussed. Think: "This call reveals..." not "In this call, they discussed..."]

[Name specific connections to other syncs, learnings, or dashboard context. "Combined with what James said about X, this means Y."]

[End with implications: what should change, what's confirmed, what new questions arise.]

</details>

## Key Learnings

Customer insights, positioning shifts, validated needs, and strategic decisions that move us toward the goal. Direct and concise — what we learned, where it came from, why it matters. Organized by category, not by source.

**Positioning:**
- [Learning] — [Source]. [Why it matters in one sentence.]

**Product — Validated Needs:**
- **[Need name].** [What was said/shown, by whom]. [Why it matters.]

**Segment Insights:**
- [Insight about a customer segment] — [Source]. [Implication.]

**Strategic:**
- [Decision or constraint] — [Source]. [How it shapes future work.]

## High Leverage Projects

Strategic projects surfaced by customer insights. Each one connects a learning to a concrete move toward the goal.

### [N]. [Project Name]

**Surfaced by:** [Which insight/call/learning created this — be specific about what was said and by whom]

[1-2 paragraphs explaining the project: what it is, why it matters, what "done" looks like. Connect it to the insight that surfaced it. These are strategic projects, not tasks — they move the needle.]

## Key Questions & Assumptions

Ranked by importance. Biggest unknowns first.

1. **[Question]** — [why it matters]
2. ...

*Resolved:*
- ~~[Question]~~ — [what we learned, date]

<details>
<summary><strong>Action Items</strong></summary>

[Tactical to-do items organized by phase. Collapsible because the High Leverage Projects section is where strategic focus lives — this is the operational checklist.]

**NOW phase:**
- [ ] [Item] — [context]

**NEXT phase:**
- [ ] [Item] — [context]

</details>
```

**Dashboard update rules:**

- **Roadmap**: Update phase status and content as things change. When a phase completes, shift the phases up (NEXT becomes NOW, THEN becomes NEXT, add a new THEN). Preserve the phased structure — the user thinks in phases.
- **Strategic Narrative**: INTEGRATE new information into the existing prose. Refine, don't replace. If the existing narrative mentions 5 things and the new brain dump only touches 1, the other 4 still matter.
- **Synthesis**: Append a new collapsible `<details>` entry for every brain dump processed. Never overwrite previous entries. Write as Claude's REACTION — what the brain dump reveals, not what it says. The user wants the "oh wow, this surfaces..." response, not notes.
- **Key Learnings**: Add new learnings to the appropriate category. These are concrete and attributed: "[Person] said [thing]" not abstract wisdom. Learnings can come from any source and should be organized by theme (positioning, product needs, segment insights, strategic), not chronologically. Update existing learnings if new data refines them.
- **High Leverage Projects**: Add new projects when insights surface them. A project connects an insight to a concrete strategic move. Update existing projects if new data changes the scope or priority. Remove projects when completed. These are NOT tasks — they're strategic initiatives derived from learnings.
- **Key Questions & Assumptions**: Merge new questions. Re-rank by importance. Move resolved ones down with what was learned.
- **Action Items**: Collapsible. Merge new items, mark completed ones. Carry forward incomplete items. These are the tactical checklist — the High Leverage Projects section is where strategic focus lives.

**Critical: The dashboard is append-and-update, not rewrite.** Synthesis entries are permanent. Key Learnings accumulate. High Leverage Projects evolve. A single brain dump about one call should not erase the strategic context of months of work.

### Step 8: Present results and offer next steps

Show a concise summary of what was produced:

```
## Sync Complete

**Brainstorm:** plans/brainstorm-{name}.md
**Synthesis:** [1-2 sentence highlight of the most interesting insight]
**Plan:** plans/{type}-{name}.md
**Learnings saved:** [N] to docs/knowledge/
**Dashboard updated:** docs/kw-dashboard.md

**Open questions carried forward:** [N]
**New action items:** [N]
```

Use AskUserQuestion:

**Question:** "Sync complete. What next?"

**Options:**
1. **Run `/kw:work`** — Start executing the plan
2. **Run `/kw:review`** — Quality check the plan before executing
3. **Dig deeper** — Explore a specific question or theme
4. **View dashboard** — Show the full dashboard
5. **Done** — Session complete

## Important Rules

* **Pipeline mode throughout.** The individual kw skills run without interactive prompts. The only interactive moment is the final Step 8.

* **A brain dump is ONE DATA POINT, not the whole picture.** A call transcript, meeting note, or brain dump is one input into a larger strategic narrative. The dashboard represents the FULL picture — all prior syncs, all prior context, all ongoing initiatives. Never let a single brain dump erase or overshadow the existing strategic context. If the dashboard has 10 themes and the brain dump only touches 2, the other 8 still matter.

* **Synthesis is Claude's REACTION, not note-taking.** Do not summarize what was discussed. The user can read the transcript. Instead, write what the brain dump REVEALS: "This call reveals X. Combined with what we know about Y, it means Z." Think: what would Claude Desktop say if the user pasted this transcript? Not notes — insight.

* **Key Learnings are concrete and attributed.** Not abstract wisdom. Each learning names a specific person, what they said or showed, and why it matters for the goal. "James said the report 'sounded like your dad' — the unvarnished voice is the positioning identity" not "methodology is important for trust."

* **High Leverage Projects connect insights to moves.** When a learning surfaces a strategic project, add it. Each project names the insight that surfaced it, explains what to do, and why it matters. These are NOT tasks — they're strategic initiatives. Action items go in the collapsible checklist.

* **Dashboard is sacred.** Always update it. Never lose data from it. Append and update, don't rewrite. A single sync should never make the dashboard SHORTER or NARROWER than before.

* **Open questions carry forward.** Unresolved questions from previous syncs stay on the dashboard until explicitly resolved. New brain dumps may add questions — they should NEVER silently drop existing ones.

* **Action items are collapsible and tactical.** They carry forward between syncs but live in a collapsed section. The High Leverage Projects section is where strategic focus lives — the action items are the operational checklist beneath it.

* **Don't force learnings.** If the session doesn't produce genuine insights, save zero learnings. The dashboard still gets updated.

* **Speed over perfection.** This is a single-call flow. Move fast through the pipeline. The user can always run individual skills for more depth.

* **Respect existing state.** When updating the dashboard, read it first IN FULL. Preserve the history. Integrate new information — don't replace the file. If in doubt, keep existing content and add to it.

## Partial Sync

If the user only wants part of the pipeline:

* `/kw:sync` with no args → Dashboard update only (Step 7)
* `/kw:sync [topic]` → Full pipeline (Steps 2-8)
* User says "just brainstorm and sync" → Steps 2, 3, 7, 8 (skip plan/compound)
* User says "compound and sync" → Steps 6, 7, 8 (compound current session + dashboard)

Read the user's intent and adjust. The dashboard update (Step 7) always runs.

## Pipeline Mode

When invoked with `disable-model-invocation` context (e.g., from an orchestrator or automation):

- Skip all AskUserQuestion prompts
- Use sensible defaults for all choices
- Write output files without waiting for confirmation
- Proceed to the next suggested skill automatically
- Output structured results that the calling context can parse
