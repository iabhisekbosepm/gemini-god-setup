# Gemini God Setup

> Multi-agent orchestration system with 21 specialized agents, automated workflows, and cost-optimized model routing — for Gemini CLI.

## Quick Start

### Option A: One-Command Install (Recommended)

```bash
npx gemini-god-setup
```

That's it. All 21 agents, 15 skills, 9 hooks, and 3 pattern rules are installed globally and work in every project.

> **Note:** Use `npx`, not `npm install`. This package is a CLI installer that sets up `~/.gemini/` — it's not a library dependency.

### Option B: Clone and Install

```bash
git clone https://github.com/iabhisekbosepm/gemini-god-setup.git
cd gemini-god-setup && ./setup.sh
```

### What Gets Installed

```
~/.gemini/
├── GEMINI.md          ← Global instructions (loaded every session)
├── settings.json      ← Global hooks configuration
├── agents/            ← 21 agents
├── skills/            ← 15 slash commands
├── rules/             ← 3 pattern files (auto-loaded)
└── hooks/             ← 9 hook scripts
```

Safe to run multiple times (idempotent). Existing `settings.json` is backed up if non-empty.

### Option C: Copy Into a Single Project

```bash
# Copy everything into your project
cp -r gemini-god-setup/ your-project/.gemini-god/

# Or just copy GEMINI.md to project root
cp gemini-god-setup/GEMINI.md your-project/GEMINI.md
```

Gemini CLI auto-reads `GEMINI.md` from the project root on every conversation start.

### What Goes Where (Global vs Project)

| Resource | Global (`~/.gemini/`) | Project (`.gemini/`) |
|----------|----------------------|---------------------|
| Agents | `agents/*.md` | `.gemini/agents/*.md` |
| Skills | `skills/*/SKILL.md` | `.gemini/skills/*/SKILL.md` |
| Patterns/Rules | `rules/*.md` (auto-loaded) | `patterns/*.md` (referenced) |
| Hooks | `settings.json` + `hooks/*.sh` | `.gemini/settings.json` + `.gemini/hooks/*.sh` |
| Instructions | `GEMINI.md` | `GEMINI.md` (project root) |

> **Note:** Project-level resources override globals with the same name. Both levels merge for hooks and rules.

## Project Structure

```
gemini-god-setup/
  setup.sh                  ← Global install script (run once)
  GEMINI.md                 ← AI instructions (loaded every session)
  README.md                 ← You are here (human docs)
  agents/                   ← 21 specialized agent definitions
  patterns/                 ← Shared coding standards & rules
  skills/
    skills.md               ← Skills routing matrix
  .gemini/
    settings.json           ← Hooks configuration
    hooks/                  ← 9 hook shell scripts
    skills/                 ← 15 slash command definitions
```

## Agents (21)

| Agent | Purpose | Model |
|-------|---------|-------|
| `architect` | System design, scalability, trade-offs | gemini-2.5-pro |
| `planner` | Implementation planning, phased delivery | gemini-2.5-pro |
| `code-architect` | Feature blueprints from existing patterns | gemini-2.5-flash |
| `code-explorer` | Deep codebase analysis, execution tracing | gemini-2.5-flash |
| `code-reviewer` | General code quality, React/Node patterns | gemini-2.5-flash |
| `typescript-reviewer` | TypeScript type safety, async, idiomatic TS/JS | gemini-2.5-flash |
| `python-reviewer` | PEP 8, type hints, Pythonic idioms | gemini-2.5-flash |
| `security-reviewer` | OWASP Top 10, secrets, auth, input validation | gemini-2.5-flash |
| `silent-failure-hunter` | Empty catches, swallowed errors | gemini-2.5-flash |
| `comment-analyzer` | Comment accuracy, staleness | gemini-2.5-flash |
| `build-error-resolver` | Fix type/build errors with minimal diffs | gemini-2.5-flash |
| `performance-optimizer` | Profiling, bundle, rendering, query optimization | gemini-2.5-flash |
| `code-simplifier` | Simplify without changing behavior | gemini-2.5-flash |
| `refactor-cleaner` | Dead code removal, duplicate consolidation | gemini-2.5-flash |
| `e2e-runner` | E2E tests via Playwright | gemini-2.5-flash |
| `doc-updater` | Codemaps, READMEs, API docs | gemini-2.5-flash-lite |
| `seo-specialist` | Technical SEO, meta tags, structured data | gemini-2.5-flash |
| `gan-planner` | Expand prompt to full product spec | gemini-2.5-pro |
| `gan-generator` | Build the app, iterate on feedback | gemini-2.5-pro |
| `eval-architect` | LLM eval pipeline: auto-detect, datasets, evaluators, CI | gemini-2.5-pro |
| `gan-evaluator` | Test live app, score, provide feedback | gemini-2.5-pro |

## Slash Commands (15)

| Command | What It Does |
|---------|-------------|
| `/review` | Full code review pipeline |
| `/plan <feature>` | Create implementation plan |
| `/pipeline <feature>` | Full dev pipeline: explore to docs |
| `/fix-build` | Fix build/type errors |
| `/quick-fix <bug>` | Diagnose, fix, verify a bug |
| `/audit` | Run ALL quality gates |
| `/security-audit` | OWASP Top 10 + secrets scan |
| `/explore <area>` | Deep-dive codebase area |
| `/optimize <target>` | Profile and fix performance |
| `/cleanup` | Remove dead code, simplify |
| `/docs` | Update documentation |
| `/pr-review <number>` | Review GitHub PR |
| `/gan <prompt>` | GAN harness from prompt |
| `/seo-audit` | Technical SEO audit |
| `/eval [project]` | Generate Langfuse evaluation pipeline |

## Hooks (9)

| Hook | Event | Effect |
|------|-------|--------|
| `force-push-guard` | BeforeTool | BLOCKS `git push --force` |
| `destructive-guard` | BeforeTool | BLOCKS `rm -rf /`, `git reset --hard` |
| `git-push-guard` | BeforeTool | WARNS on push to main/master |
| `pre-commit-check` | BeforeTool | WARNS about secrets, console.log, TODOs |
| `env-setup` | SessionStart | Loads environment, lists commands |
| `post-edit-track` | AfterTool | Tracks edited files for review |
| `stop-checklist` | SessionEnd | Reminds about pending reviews |
| `notify` | Notification | macOS notification when input needed |
| `prompt-context` | UserPromptSubmit | Extension point |

## Automated Workflows

### Build a Feature
`code-explorer` → `architect` → `planner` → build → `build-error-resolver` → `code-reviewer` → `typescript/python-reviewer` → `security-reviewer` → `silent-failure-hunter` → `performance-optimizer` → `e2e-runner` → `doc-updater`

### Fix a Bug
`code-explorer` → fix → `build-error-resolver` → `code-reviewer` → `security-reviewer` → `e2e-runner`

### Code Review (PR)
`code-reviewer` → `typescript/python-reviewer` → `security-reviewer` → `silent-failure-hunter` → `comment-analyzer` → `performance-optimizer`

### Refactoring Sprint
`code-explorer` → `refactor-cleaner` → `code-simplifier` → `build-error-resolver` → `code-reviewer` → `e2e-runner` → `doc-updater`

### GAN Harness
`gan-planner` → `gan-generator` → `gan-evaluator` → (iterate until 7.0/10) → `code-reviewer` → `security-reviewer` → `doc-updater`

### SEO Audit
`seo-specialist` → `performance-optimizer` → fix → `seo-specialist` (verify)

### Eval Pipeline
`code-explorer` (detect app type) → `eval-architect` (generate evals/) → verify → optionally `setup_langfuse.py`

## Model Routing

| Tier | Model | Use For |
|------|-------|---------|
| Lite | gemini-2.5-flash-lite | Docs, codemaps, formatting |
| Standard | gemini-2.5-flash | Reviews, analysis, testing, refactoring |
| Power | gemini-2.5-pro | Architecture, planning, GAN, creative judgment |

## Extending This Setup

### Add a New Agent

1. Create `agents/your-agent.md` with frontmatter:
   ```yaml
   ---
   name: your-agent
   description: "What it does"
   tools: ["read_file", "write_file", "replace", "run_shell_command", "search_files", "list_files"]
   model: gemini-2.5-flash
   ---
   ```
2. Write agent instructions in the body
3. Add to Skills Matrix in `skills/skills.md`

### Add a New Slash Command

1. Create `.gemini/skills/your-command/SKILL.md`:
   ```yaml
   ---
   name: your-command
   description: "When to use this"
   argument-hint: "[argument]"
   allowed-tools: read_file write_file replace run_shell_command search_files list_files
   model: gemini-2.5-flash
   ---
   ```
2. Use `$ARGUMENTS` for user input
3. Reference `agents/*.md` for methodology

### Add a New Hook

1. Create `.gemini/hooks/your-hook.sh` (`chmod +x`)
2. Read JSON from stdin, write JSON to stdout
3. Exit 0 = continue, exit 2 = block
4. Register in `.gemini/settings.json`

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Slash command not found | Verify `.gemini/skills/<name>/SKILL.md` exists |
| Hook not firing | Check settings.json, verify matcher pattern |
| Hook blocking unexpectedly | Check exit code (2 = block) |
| Agent not triggering | Reference agent file directly |
| Wrong model | Check agent/skill frontmatter `model` field |
| GAN stuck in loop | Check if score is improving, adjust spec |
| Build agent over-changing | Tell it: "minimal diffs only" |
