---
name: fix-build
description: "Fix build errors and type errors with minimal changes. No refactoring — just get the build green."
allowed-tools: read_file write_file replace run_shell_command search_files list_files
model: gemini-2.5-flash
---

# /fix-build — Build Error Resolution

Fix all build/type errors with **minimal diffs only**. See `agents/build-error-resolver.md`.

1. **Collect** — `npx tsc --noEmit --pretty 2>&1` and `npm run build 2>&1`
2. **Categorize** — type inference, missing types, imports, config, deps
3. **Fix** — Add type annotations, null checks, fix imports, install deps. No refactoring.
4. **Verify** — Re-run build after each batch

Success: build exits 0, minimal lines changed (<5% of affected file).
