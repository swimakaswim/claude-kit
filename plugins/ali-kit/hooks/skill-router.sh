#!/usr/bin/env bash
# UserPromptSubmit hook: SKILL ROUTER.
# The user directs by product intent and should never have to name a skill. When a prompt is a
# product task (design/UX, build/functionality, or marketing/content), inject a short model-facing
# reminder to route through the ali-kit playbook and name the skill it picked in one line.
# Adds extract-design-system specifics when a design reference (URL / inspo) is present.
# Conditional + short, so a mis-fire is harmless. Plain stdout is added as context.

input="$(cat)"
prompt=""
if command -v jq >/dev/null 2>&1; then
  prompt="$(printf '%s' "$input" | jq -r '.prompt // empty' 2>/dev/null)"
fi
if [ -z "$prompt" ]; then
  # No jq: pull the "prompt" field out with sed (it is the last field), else fall back to the raw input.
  prompt="$(printf '%s' "$input" | tr '\n' ' ' | sed -n 's/.*"prompt"[[:space:]]*:[[:space:]]*"\(.*\)".*/\1/p')"
  [ -z "$prompt" ] && prompt="$input"
fi

# Background-task notifications arrive as prompts too; they aren't the user asking for anything.
case "$prompt" in
  *"<task-notification>"*) exit 0 ;;
esac

lc="$(printf '%s' "$prompt" | tr '[:upper:]' '[:lower:]')"

design=0
printf '%s' "$lc" | grep -Eq '(design|redesign|\bui\b|\bux\b|frontend|front-end|layout|styling|restyle|polish|aesthetic|responsive|animation|animate|motion|transition|\btheme\b|typography|spacing|make it look|looks? off|looks? bad|hero section|landing page|mockup)' && design=1

build=0
printf '%s' "$lc" | grep -Eq '(add (a |the )?feature|implement |build (a|the|out)|refactor|change (how|the) |functionality|fix (it|this|the|a |that|these)|\bbroken\b|not working|new endpoint|migration|database schema)' && build=1

content=0
printf '%s' "$lc" | grep -Eq '(marketing|go.?to.?market|\bgtm\b|launch (post|email|campaign|plan|sequence|thread)|newsletter|\bthread\b|\btweet|linkedin|email sequence|lead magnet|content (calendar|plan|strategy)|\bseo\b|social post|blog post|repurpose|\bcopy\b|copywriting|headline|tagline|proofread|rewrite (this|the|my)|sounds? (like )?ai|\bslop\b|wording|release notes|announcement|button (label|text|copy)|\blabels?\b|microcopy|error message|empty state|placeholder|tooltip|notification|\btoast\b|app (message|text)|subhead|\bcta\b)' && content=1

has_url=0
printf '%s' "$lc" | grep -Eq 'https?://' && has_url=1
inspo=0
printf '%s' "$lc" | grep -Eq '(design inspo|scrape .*(inspo|inspiration|design)|inspiration reference|inspo reference|make it (look )?like|similar to .*(site|design)|reference (site|design|page))' && inspo=1

if [ "$design" -eq 1 ] || [ "$build" -eq 1 ] || [ "$content" -eq 1 ]; then
  note="Skill router: this is a product task. Consult the 'Route by what the user asks for' and 'When several overlap' sections of the ali-kit routing playbook (loaded at session start), use the best-fit installed skill(s) for this intent, and name which you're using in one short line. The user directs by product intent and should not have to name skills."
  if [ "$design" -eq 1 ] && { [ "$has_url" -eq 1 ] || [ "$inspo" -eq 1 ]; }; then
    note="$note Design reference detected: treat it as a STARTING POINT. Run extract-design-system on the URL for tokens and screenshot it with a browser tool, then build (never clone 1:1)."
  fi
  note="$note Words: this job will put words in front of people. Every user-visible string it creates or changes (headlines, body, button labels, one-line messages, errors, empty states, emails, texts) owes the words pass from the Writing / copy section before you show the work or call it done: craft skill, then avoid-ai-writing to strip the junk, then the voice skill last. No string is too short. End your report with the one-line 'Words pass: ...' note."
  printf '%s\n' "$note"
fi

exit 0
