---
description: Live-environment design review of the current branch's UI changes — returns a triaged Blocker/High/Medium/Nit report
allowed-tools: Bash(git status:*), Bash(git diff:*), Bash(git log:*), Read, Grep, Glob, Task
---

You are running a design review of the pending front-end changes on the current branch.

GIT STATUS:
```
!`git status`
```

FILES MODIFIED (vs default branch):
```
!`git diff --name-only origin/HEAD... 2>/dev/null || git diff --name-only HEAD~1... 2>/dev/null || git diff --name-only`
```

DIFF:
```
!`git diff --merge-base origin/HEAD 2>/dev/null || git diff HEAD~1 2>/dev/null || git diff`
```

OBJECTIVE:
Use the **design-review** agent from the ali-kit plugin (Task tool) to run a comprehensive LIVE-environment design review of the changes above — booting the app in the in-app Browser pane and exercising interaction states, responsiveness (1280/768/375), accessibility (WCAG 2.1 AA), robustness, visual polish, and console health.

If there is no git diff (or no repo), review whatever running view or feature the user names in their message instead.

Resolve design standards from the project (`context/design-principles.md`, `.claude/design-principles.md`, or the repo CLAUDE.md), falling back to `~/.claude/design-principles.md` if the user has one, then to the checklist built into the agent.

Your final reply must be the agent's triaged markdown report and nothing else.
