# Skills Registry

## Skills Matrix

| # | Skill | Agent(s) | Model |
|---|-------|----------|-------|
| 1 | Architecture Design | architect, code-architect | gemini-2.5-pro, gemini-2.5-flash |
| 2 | Implementation Planning | planner | gemini-2.5-pro |
| 3 | Code Review (General) | code-reviewer | gemini-2.5-flash |
| 4 | TypeScript Review | typescript-reviewer | gemini-2.5-flash |
| 5 | Python Review | python-reviewer | gemini-2.5-flash |
| 6 | Security Audit | security-reviewer | gemini-2.5-flash |
| 7 | Performance Optimization | performance-optimizer | gemini-2.5-flash |
| 8 | Build Error Resolution | build-error-resolver | gemini-2.5-flash |
| 9 | E2E Testing | e2e-runner | gemini-2.5-flash |
| 10 | Codebase Exploration | code-explorer | gemini-2.5-flash |
| 11 | Code Simplification | code-simplifier | gemini-2.5-flash |
| 12 | Refactoring & Cleanup | refactor-cleaner | gemini-2.5-flash |
| 13 | Comment Analysis | comment-analyzer | gemini-2.5-flash |
| 14 | Silent Failure Hunting | silent-failure-hunter | gemini-2.5-flash |
| 15 | Documentation & Codemaps | doc-updater | gemini-2.5-flash-lite |
| 16 | SEO Audit | seo-specialist | gemini-2.5-flash |
| 17 | GAN Planning | gan-planner | gemini-2.5-pro |
| 18 | GAN Generation | gan-generator | gemini-2.5-pro |
| 19 | GAN Evaluation | gan-evaluator | gemini-2.5-pro |
| 20 | Eval Architecture | eval-architect | gemini-2.5-pro |

## Agent Routing

| Task | Agent | Model |
|------|-------|-------|
| Design a new system | architect | gemini-2.5-pro |
| Plan feature implementation | planner | gemini-2.5-pro |
| Design from existing patterns | code-architect | gemini-2.5-flash |
| Understand existing code | code-explorer | gemini-2.5-flash |
| Review code (general) | code-reviewer | gemini-2.5-flash |
| Review TypeScript/JavaScript | typescript-reviewer | gemini-2.5-flash |
| Review Python | python-reviewer | gemini-2.5-flash |
| Find security vulnerabilities | security-reviewer | gemini-2.5-flash |
| Optimize performance | performance-optimizer | gemini-2.5-flash |
| Fix build/type errors | build-error-resolver | gemini-2.5-flash |
| Write/run E2E tests | e2e-runner | gemini-2.5-flash |
| Simplify complex code | code-simplifier | gemini-2.5-flash |
| Remove dead code | refactor-cleaner | gemini-2.5-flash |
| Audit comments | comment-analyzer | gemini-2.5-flash |
| Find silent failures | silent-failure-hunter | gemini-2.5-flash |
| Update docs/codemaps | doc-updater | gemini-2.5-flash-lite |
| SEO audit | seo-specialist | gemini-2.5-flash |
| GAN: spec from prompt | gan-planner | gemini-2.5-pro |
| GAN: build app | gan-generator | gemini-2.5-pro |
| GAN: test and score | gan-evaluator | gemini-2.5-pro |
| Design LLM evaluation pipeline | eval-architect | gemini-2.5-pro |

## Cost Optimization

| Tier | Model | Use For |
|------|-------|---------|
| Low | gemini-2.5-flash-lite | Docs, codemaps, simple updates |
| Balanced | gemini-2.5-flash | Reviews, analysis, testing, optimization |
| High | gemini-2.5-pro | Architecture, planning, GAN, creative judgment |

Default: gemini-2.5-flash. gemini-2.5-pro only for deep reasoning/creative tasks. gemini-2.5-flash-lite for deterministic work.

## Shared Patterns

Cross-cutting rules referenced by multiple agents:
- `patterns/coding-standards.md` — file/function/naming rules
- `patterns/security-rules.md` — OWASP, secrets, input validation
- `patterns/error-handling.md` — catch patterns, propagation, anti-patterns
