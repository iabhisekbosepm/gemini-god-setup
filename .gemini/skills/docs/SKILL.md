---
name: docs
description: "Update documentation and codemaps from the current codebase state."
allowed-tools: read_file write_file replace run_shell_command search_files list_files
model: gemini-2.5-flash-lite
---

# /docs — Documentation Update

See `agents/doc-updater.md`.

1. **Analyze** — Map directory structure, entry points, framework patterns
2. **Generate codemaps** — Create/update `docs/CODEMAPS/` (INDEX, frontend, backend, database, integrations)
3. **Update docs** — README, API docs, environment variables
4. **Validate** — All paths exist, examples compile, links work, freshness timestamps updated

Principles: Generate from code (single source of truth). Under 500 lines per codemap.
Run after: new features, API changes, dependency changes, architecture changes.
