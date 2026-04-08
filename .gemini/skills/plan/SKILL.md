---
name: plan
description: "Create a detailed implementation plan for a feature or task. Explores codebase first, then produces phased steps."
argument-hint: "[feature-description]"
allowed-tools: read_file search_files list_files run_shell_command
model: gemini-2.5-pro
---

# /plan — Implementation Planning

Create a comprehensive plan for: **$ARGUMENTS**

1. **Explore** — `agents/code-explorer.md` approach: existing patterns, related files, dependencies
2. **Architect** — `agents/architect.md` thinking: trade-offs, patterns, scalability
3. **Plan** — `agents/planner.md` format: phases (MVP → Core → Edge Cases → Optimization), each step with file path, action, why, dependencies, risk level, testing strategy, success criteria
