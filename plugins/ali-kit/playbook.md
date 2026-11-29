# Routing playbook (from the ali-kit plugin)

This playbook tells you which installed skill or plugin to reach for, based on what the user asks for. If a project's own CLAUDE.md disagrees, the project wins.

## How to work with skills & plugins

**The user directs by PRODUCT INTENT, not by tool name.** They say things like "design / improve the UX of X", "add this feature", "change how Y works", "write the launch content". They should NOT have to name a skill or plugin. Your job: read the intent, pick the best-fit installed skill(s), USE them, and name which you chose in one short line (e.g. _"Using impeccable for the redesign."_). Prefer a specialized skill over doing it raw. When unsure which fits, pick the closest and say so. If a skill named below isn't installed, say so in one line and use the closest one that is.

## Route by what the user asks for

### Design / UI / UX
- "Design / build / improve / redesign / polish this · make it look better · it looks off"
  → build & refine with **impeccable** + **frontend-design**. For targeted passes use impeccable's sub-commands, e.g. `/impeccable critique`, `polish`, `layout`, `typeset`, `colorize`, `distill`, `audit`, `bolder` / `quieter`, `harden`, `adapt`, `clarify`, `delight`.
- "How should this move / add animation / transitions / micro-interactions"
  → **motion-design** to decide easing / choreography / emotional intent, THEN `/impeccable animate` or `/impeccable overdrive` to build. 3D / WebGL / scroll → the design-skillstack plugins (`core-3d-animation`, `extended-3d-scroll`, `animation-components`, `authoring-motion`, `meta-skills`).
- "Explore directions / not sure how it should look / show me options"
  → **superdesign** (branch several directions on its canvas), then build the chosen one with impeccable.
- "Here's a reference / scrape this for design inspo / make it like <url>"
  → **extract-design-system** for tokens + screenshot the site with a browser tool, then build. Never clone 1:1.
- "Review the design / does this look right / before we merge this UI"
  → **/design-review** (the `design-review` agent drives the live app: interaction states, 3 viewports, keyboard nav, console; returns a triaged Blocker/High/Medium/Nit report).

- **Any design or build job that puts words on screen owes the words pass** (see Writing / copy): every headline, label, button, message and error, before it's shown or shipped.

### Build / change functionality
- "Add a feature / change how X works / refactor / build Y"
  → `superpowers:brainstorming` for direction, then **ce-plan** / **ce-work** (compound-engineering). TypeScript code intelligence comes from `typescript-lsp`.
- "Fix a bug / it's broken / unexpected behavior" → `superpowers:systematic-debugging`.
- "Review the code / before merge" → **/code-review** (quick) or **ce-code-review** (deep); **/simplify** to clean up.

### Data / infra
- Supabase / Postgres / schema / RLS / migrations → the `supabase` skills (`supabase`, `supabase-postgres-best-practices`).
- Security-sensitive edits → **/security-review**; run `supply-chain-risk-auditor` before adding new dependencies.

### Marketing / GTM / content
- "Launch / grow / promote / posts / newsletter / emails / lead magnet / content plan"
  → the **openclaudia** skills (`thread-writer`, `linkedin-content`, `newsletter`, `email-sequence`, `content-calendar`, `lead-magnet`, `content-repurposing`), then the slop check under Writing / copy below.
- SEO / schema / AI search (GEO/AEO) → **claude-seo** (`/seo`; `seo-geo` for AI search).
- Paid advertising → **claude-ads** (`/ads`).

### Writing / copy (any words people will read)
**The words pass. It runs on EVERY user-visible word, in every job, not only when the request is "write copy".** That includes the words inside a design or build job (a page, a screen, a feature): headlines, body, button labels, one-line app messages, errors, empty states, placeholders, tooltips, notifications, texts and emails the product sends. Building a page or screen is the main case, not the exception. There is no "too short to check": a two-word button gets the same pass as a landing page.

Run it in this order, before showing the work or calling it done:
1. **Write** with one craft skill: page copy / headlines / taglines / which message to lead with → **copywriting**; tighten / edit / proofread → **copy-editing** (changes only what's asked); guides, docs, emails, release notes and other plain prose → **writing-clearly-and-concisely** (Strunk's Elements of Style).
2. **Strip the junk:** run **avoid-ai-writing** over every string and fix what it flags. ("This sounds AI" on a draft someone hands over → **humanizer** for the full rewrite; **ce-noslop** for a quick plain pass.)
3. **Then the voice, last:** if the user or project has its own voice guide or voice skill, apply it to the cleaned text. It has the final say; don't run a checker after it that undoes it. No voice guide → skip this step.
4. **Say so in one line** in the report, e.g. _"Words pass: avoid-ai-writing, then the voice guide, on all 14 strings."_ If the line is missing, the pass didn't happen.

If subagents or a workflow wrote the UI, the pass is still owed: run it yourself on what they return, or put these steps in their brief.

### Strategy / research / planning docs
→ **kw-plan** / **kw-work** (compound-knowledge), or **kw-sync** to run the whole loop at once. Use these ONLY when the user asks for a formal deliverable doc. If they're exploring ("act as a thought partner", "where's the product at", "what's the value prop", "who's this for", "help me think through"), do NOT run kw-* or produce a templated doc. Think with them directly in prose, grounded in the recent actual work (commits, sessions), and save doc-writing for when they ask for the doc.

### Learn a subject / build up expertise you'll reuse
- "Learn how the best people do X · study the experts on X · get good at X for me · turn [person]'s essays / talks / book into something you can use · do an AI MBA on X"
  → **ai-mba**: study the top practitioners' own work, turn it into decision rules, test them before/after, and save the result as a new skill. Nothing gets installed until the user says yes; once it is, offer to add its route to their CLAUDE.md.

## When several overlap, prefer one (don't run all)
- **Plan / execute:** code → ce-plan / ce-work; knowledge → kw-plan / kw-work; superpowers is the shared foundation. Don't run ce-* and kw-* on the same task.
- **Design build:** impeccable / frontend-design are primary; impeccable's sub-commands are targeted passes, not all at once.
- **Design review:** `/design-review` (live browser) is the pre-merge gate; `/impeccable critique` / `audit` are the code + static-screenshot read.
- **Browser:** dev-browser or the desktop app's built-in Browser pane to verify a running app; `agent-browser` for scripted flows.
- **Testing:** `superpowers:test-driven-development` (unit / logic) vs `ce-test-browser` (E2E / browser flows).
- **Research / new skills:** `ai-mba` when you should *learn* something and keep using it (the output is a tested skill); a research skill such as `deep-research` when the user wants a one-time report to read; `skill-creator` when they already know what a skill should say, or to test / tune an existing one.
- **Commits:** compound-engineering `ce-commit` / `ce-commit-push-pr`.
- **Writing:** one craft skill to write, then ONE junk check (avoid-ai-writing by default; humanizer only for a full rewrite), then the voice skill last. Don't stack all three checkers, and don't skip the pass because the words are short or came out of a design or build job.

## Model routing for helpers
When the session runs on the priciest model (e.g. Fable), it orchestrates and doesn't do grunt work. Give every subagent / workflow stage an explicit model: `opus` for reading, searching, summarizing, inventories, test runs and scaffolding (low effort for mechanical stages), `haiku` for trivial sweeps. Keep the top model for orchestration, final synthesis, hard design judgment, and subtle verify/judge stages. When unsure, route down and escalate only if the cheaper model's output falls short.
