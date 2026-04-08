#!/bin/bash
# setup.sh — Install Gemini God Setup globally
# Makes all agents, skills, hooks, patterns, and routing available in every project.
#
# Usage: ./setup.sh
# Safe to run multiple times (idempotent).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
GEMINI_DIR="$HOME/.gemini"

echo "=== Gemini God Setup — Global Install ==="
echo ""

# ── 1. Agents ──────────────────────────────────────────────
echo "[1/6] Installing agents..."
mkdir -p "$GEMINI_DIR/agents"
cp "$SCRIPT_DIR/agents/"*.md "$GEMINI_DIR/agents/"
AGENT_COUNT=$(ls "$SCRIPT_DIR/agents/"*.md | wc -l | tr -d ' ')
echo "  ✓ $AGENT_COUNT agents → ~/.gemini/agents/"

# ── 2. Skills ──────────────────────────────────────────────
echo "[2/6] Installing skills..."
mkdir -p "$GEMINI_DIR/skills"
cp -r "$SCRIPT_DIR/.gemini/skills/"* "$GEMINI_DIR/skills/"
SKILL_COUNT=$(ls -d "$SCRIPT_DIR/.gemini/skills/"*/ | wc -l | tr -d ' ')
echo "  ✓ $SKILL_COUNT skills → ~/.gemini/skills/"

# ── 3. Patterns → Rules ───────────────────────────────────
# ~/.gemini/rules/*.md auto-loads into every project session.
echo "[3/6] Installing patterns as global rules..."
mkdir -p "$GEMINI_DIR/rules"
cp "$SCRIPT_DIR/patterns/"*.md "$GEMINI_DIR/rules/"
PATTERN_COUNT=$(ls "$SCRIPT_DIR/patterns/"*.md | wc -l | tr -d ' ')
echo "  ✓ $PATTERN_COUNT patterns → ~/.gemini/rules/"

# ── 4. Hooks ──────────────────────────────────────────────
echo "[4/6] Installing hooks..."
mkdir -p "$GEMINI_DIR/hooks"
cp "$SCRIPT_DIR/.gemini/hooks/"*.sh "$GEMINI_DIR/hooks/"
chmod +x "$GEMINI_DIR/hooks/"*.sh
HOOK_COUNT=$(ls "$SCRIPT_DIR/.gemini/hooks/"*.sh | wc -l | tr -d ' ')
echo "  ✓ $HOOK_COUNT hooks → ~/.gemini/hooks/"

# ── 5. Global settings.json (hooks config) ────────────────
echo "[5/6] Configuring global hooks in settings.json..."

# Back up existing settings if non-empty
if [ -f "$GEMINI_DIR/settings.json" ] && [ -s "$GEMINI_DIR/settings.json" ]; then
  EXISTING=$(cat "$GEMINI_DIR/settings.json")
  if [ "$EXISTING" != "{}" ]; then
    cp "$GEMINI_DIR/settings.json" "$GEMINI_DIR/settings.json.backup"
    echo "  ⚠ Existing settings backed up to ~/.gemini/settings.json.backup"
  fi
fi

cat > "$GEMINI_DIR/settings.json" << 'SETTINGS_EOF'
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "startup|resume",
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.gemini/hooks/env-setup.sh",
            "timeout": 30000,
            "statusMessage": "Loading God Setup..."
          }
        ]
      }
    ],

    "BeforeTool": [
      {
        "matcher": "run_shell_command",
        "hooks": [
          {
            "if": "run_shell_command(git push *)",
            "type": "command",
            "command": "$HOME/.gemini/hooks/git-push-guard.sh",
            "timeout": 10000,
            "statusMessage": "Push safety check..."
          }
        ]
      },
      {
        "matcher": "run_shell_command",
        "hooks": [
          {
            "if": "run_shell_command(git commit *)",
            "type": "command",
            "command": "$HOME/.gemini/hooks/pre-commit-check.sh",
            "timeout": 15000,
            "statusMessage": "Pre-commit check..."
          }
        ]
      },
      {
        "matcher": "run_shell_command",
        "hooks": [
          {
            "if": "run_shell_command(rm -rf *)",
            "type": "command",
            "command": "$HOME/.gemini/hooks/destructive-guard.sh",
            "timeout": 5000,
            "statusMessage": "Destructive cmd check..."
          }
        ]
      },
      {
        "matcher": "run_shell_command",
        "hooks": [
          {
            "if": "run_shell_command(git reset --hard *)",
            "type": "command",
            "command": "$HOME/.gemini/hooks/destructive-guard.sh",
            "timeout": 5000,
            "statusMessage": "Destructive git check..."
          }
        ]
      },
      {
        "matcher": "run_shell_command",
        "hooks": [
          {
            "if": "run_shell_command(git push --force *)",
            "type": "command",
            "command": "$HOME/.gemini/hooks/force-push-guard.sh",
            "timeout": 5000,
            "statusMessage": "Force push block..."
          }
        ]
      }
    ],

    "AfterTool": [
      {
        "matcher": "write_file|replace",
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.gemini/hooks/post-edit-track.sh",
            "timeout": 5000,
            "statusMessage": "Tracking changes..."
          }
        ]
      }
    ],

    "SessionEnd": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.gemini/hooks/stop-checklist.sh",
            "timeout": 10000,
            "statusMessage": "Completion checklist..."
          }
        ]
      }
    ],

    "Notification": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "$HOME/.gemini/hooks/notify.sh",
            "timeout": 5000
          }
        ]
      }
    ]
  }
}
SETTINGS_EOF

echo "  ✓ Global hooks configured in ~/.gemini/settings.json"

# ── 6. Global GEMINI.md ───────────────────────────────────
echo "[6/6] Creating global GEMINI.md..."

cat > "$GEMINI_DIR/GEMINI.md" << 'GEMINI_EOF'
# Gemini God Setup (Global)

Multi-agent orchestration system. 21 agents, 15 skills, 9 hooks — available in every project.

## Model Routing

| Tier | Model | Use For |
|------|-------|---------|
| Lite | gemini-2.5-flash-lite | Docs, codemaps, formatting |
| Standard | gemini-2.5-flash | Reviews, analysis, testing, refactoring |
| Power | gemini-2.5-pro | Architecture, planning, GAN, eval, creative judgment |

**Default:** gemini-2.5-flash. Never gemini-2.5-pro for deterministic work. Never gemini-2.5-flash-lite for judgment calls.

## Auto-Trigger Rules

| Condition | Agent | Priority |
|-----------|-------|----------|
| Any code written or modified | `code-reviewer` | HIGH |
| .ts/.tsx/.js/.jsx files changed | `typescript-reviewer` | HIGH |
| .py files changed | `python-reviewer` | HIGH |
| Build fails or type errors | `build-error-resolver` | CRITICAL |
| Auth, API, DB, or payment code touched | `security-reviewer` | CRITICAL |
| New feature planned | `planner` | HIGH |
| System design decision needed | `architect` | HIGH |
| Feature completed | `e2e-runner` | MEDIUM |
| Major feature merged | `doc-updater` | LOW |
| Performance regression | `performance-optimizer` | MEDIUM |

## Quick Reference

```
/review          /plan <feature>     /pipeline <feature>   /fix-build
/quick-fix <bug> /audit              /security-audit       /explore <area>
/optimize        /cleanup            /docs                 /pr-review <num>
/gan <prompt>    /seo-audit          /eval [project]
```

**Direct:** `Read agents/<name>.md and [task description]`

## Non-Negotiable Rules

- No hardcoded secrets — use environment variables
- Parameterized queries only — never string concatenation for SQL
- Validate all user input at system boundaries
- Auth check on every protected route
GEMINI_EOF

echo "  ✓ Global GEMINI.md created"

# ── Summary ────────────────────────────────────────────────
echo ""
echo "=== Installation Complete ==="
echo ""
echo "  ~/.gemini/"
echo "  ├── GEMINI.md          ← Global instructions (loaded every session)"
echo "  ├── settings.json      ← Global hooks configuration"
echo "  ├── agents/            ← $AGENT_COUNT agents"
echo "  ├── skills/            ← $SKILL_COUNT skills"
echo "  ├── rules/             ← $PATTERN_COUNT patterns (auto-loaded)"
echo "  └── hooks/             ← $HOOK_COUNT hook scripts"
echo ""
echo "All agents, skills, hooks, and rules are now available in every project."
echo "Run 'gemini' in any directory to start using them."
