---
name: quick-fix
description: "Fast bug fix: diagnose the issue, apply minimal fix, verify build passes, run targeted review."
argument-hint: "[bug-description]"
allowed-tools: read_file write_file replace run_shell_command search_files list_files
model: gemini-2.5-flash
---

# /quick-fix — Rapid Bug Fix

Fix: **$ARGUMENTS**

1. **Diagnose** — Read errors/stack traces, trace execution via `agents/code-explorer.md` approach, find root cause
2. **Fix** — Minimal change to root cause. No refactoring, no features, no "while I'm here" improvements.
3. **Verify** — `tsc --noEmit`, `npm run build`, run related tests
4. **Quick review** — Check fix for security issues, swallowed errors, edge cases
