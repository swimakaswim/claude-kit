# ali-kit: my Claude Code building setup, in one install

This is the toolkit I build with in Claude Code: about two dozen plugins for design, building features, debugging, code review, databases, writing, marketing, SEO and ads, **plus the playbook that tells Claude which one to use for what.**

You don't need to learn the tools. Say what you want, like "make this page look better", "this signup form is broken", or "write a launch thread", and Claude picks the right tool and tells you in one line which one it used.

## Install

You need [Claude Code](https://code.claude.com/docs). Run these three lines in a terminal:

```bash
claude plugin marketplace add anthropics/claude-plugins-official
claude plugin marketplace add swimakaswim/claude-kit
claude plugin install ali-kit@ali-kit
```

It takes about a minute. Then start a new Claude Code session. Installing once covers the terminal, the Claude desktop app's Code tab, and VS Code on that computer.

The first line makes sure Anthropic's official catalog is there (several tools come from it). If you already have it, the line just says so.

### Optional: plain-talk mode

If you'd rather Claude explain progress in plain language (what changed, what works now, what's blocked, what's next) and skip the jargon unless it changes a decision you need to make:

```bash
claude plugin install plain-talk@ali-kit
```

## What you get

| When you ask for… | Claude reaches for |
| :- | :- |
| A design, redesign, or "this looks off" | [impeccable](https://impeccable.style) and frontend-design |
| Animation and motion | motion-design, then impeccable; 3D, WebGL and scroll effects via the design skillstack |
| "Show me a few directions" | [superdesign](https://superdesign.dev) |
| "Make it feel like this site" | extract-design-system |
| "Does this look right?" before shipping | `/design-review`: drives your running app in a real browser and returns a Blocker / High / Medium / Nit report |
| A new feature or a change in how something works | superpowers brainstorming, then Every's compound-engineering plan and build |
| "It's broken" | superpowers systematic debugging |
| Code review, commits, pull requests | `/code-review`, compound-engineering review and commit helpers |
| Database / Supabase work | the Supabase plugin |
| A new dependency | Trail of Bits' supply-chain risk check |
| Posts, threads, newsletters, emails, lead magnets | OpenClaudia's marketing skills |
| Page copy, headlines, "tighten this" | Corey Haines' copywriting and copy-editing skills |
| Guides, docs, emails, anything in plain prose | Strunk's Elements of Style (`writing-clearly-and-concisely`) |
| "This sounds like AI" | avoid-ai-writing checks every draft for AI tells before it ships; humanizer does the full rewrite |
| SEO and AI-search visibility | claude-seo (`/seo`) |
| Paid ads | claude-ads (`/ads`) |
| A formal strategy doc or plan | Every's compound-knowledge (`kw-plan`, `kw-work`, `kw-sync`) |
| "Learn how the best people do X so you can help me with it" | ai-mba: studies the top practitioners' own work, tests what it learned, and saves it as a new skill |

Everything except the playbook, `/design-review`, `kw-sync` and `ai-mba` installs straight from its original creator, so you get their latest versions and fixes.

## The first time you use some tools

Installing gives you the tools. A few need your own account or a key the first time:

- **Supabase**: sign in when Claude asks.
- **superdesign**: a free account at superdesign.dev.
- **claude-ads image generation, some claude-seo data sources**: optional API keys. The tools tell you when they need one.
- **`/design-review`** drives the desktop app's built-in browser. In a plain terminal it falls back to a code-only review.
- **The two browser tools** need their command-line apps: `npm install -g dev-browser agent-browser`, then `agent-browser install`. Claude can run these for you the first time it needs them.
- **TypeScript code intelligence** needs `npm install -g typescript-language-server typescript`.

Heads-up: this is a big toolkit (about 200 tools). Claude only loads a short description of each until it uses one, but if you never touch ads or SEO you can switch those off in `/plugin` → **Installed**.

## Staying up to date

Catalogs from outside Anthropic don't update on their own unless you turn that on. In a Claude Code session, run `/plugin`, open the **Marketplaces** tab, select **ali-kit**, then **Enable auto-update**. Or update by hand:

```bash
claude plugin marketplace update ali-kit
claude plugin update ali-kit@ali-kit
```

## If something's off

- **"ali-kit failed to load … dependency is not installed"**: the official catalog was missing when you installed. Run the first install line, then:
  ```bash
  claude plugin uninstall ali-kit@ali-kit
  claude plugin install ali-kit@ali-kit
  ```
- **A tool shows up twice**: you already had it from its original catalog. Keep one and disable the other in `/plugin` → **Installed**.
- **Your project has its own CLAUDE.md**: that project's rules win wherever they disagree with the playbook.

## Credits

Every plugin here belongs to its creator and installs from their repository:
[Every's compound-engineering](https://github.com/EveryInc/compound-engineering-plugin) (MIT) and [compound-knowledge](https://github.com/EveryInc/compound-knowledge-plugin) ·
[superpowers](https://github.com/obra/superpowers) (MIT) ·
[impeccable](https://github.com/pbakaus/impeccable) (Apache-2.0) ·
[superdesign](https://github.com/superdesigndev/superdesign-skill) (MIT) ·
[motion-design](https://github.com/LottieFiles/motion-design-skill) (MIT) ·
[extract-design-system](https://github.com/arvindrk/extract-design-system) (MIT) ·
[Claude Design Skillstack](https://github.com/freshtechbro/claudedesignskills) (MIT) ·
[dev-browser](https://github.com/sawyerhood/dev-browser) (MIT) ·
[agent-browser](https://github.com/vercel-labs/agent-browser) (Apache-2.0) ·
[claude-seo](https://github.com/AgriciDaniel/claude-seo) and [claude-ads](https://github.com/AgriciDaniel/claude-ads) (MIT) ·
[OpenClaudia skills](https://github.com/OpenClaudia/openclaudia-skills) (MIT) ·
[humanizer](https://github.com/blader/humanizer) (MIT) ·
[avoid-ai-writing](https://github.com/conorbronsdon/avoid-ai-writing) (MIT) ·
[The Elements of Style skill](https://github.com/obra/the-elements-of-style) (public-domain text) ·
[marketingskills](https://github.com/coreyhaines31/marketingskills) (MIT) ·
[Trail of Bits skills](https://github.com/trailofbits/skills) (CC-BY-SA-4.0) ·
and plugins from Anthropic's official catalog (Supabase, frontend-design, TypeScript LSP, Ralph loop, Claude Code setup, CLAUDE.md management).

`/design-review` is adapted from [OneRedOak's claude-code-workflows](https://github.com/OneRedOak/claude-code-workflows) (MIT), including its S-Tier design checklist. `ai-mba` is Michael Houck's AI MBA field guide from Hockeystick (MIT, see its own `LICENSE.txt`), with a trigger and a short ali-kit section added. The playbook, plain-talk and `kw-sync` are mine, MIT licensed (see [LICENSE](LICENSE)).
