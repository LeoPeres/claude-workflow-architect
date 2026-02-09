# Claude Workflow Architect

A meta-agent slash command for [Claude Code](https://claude.ai/code) that analyzes any software project and generates installable **workflow orchestrators** with **independent specialist agents**.

## What it does

When you run `/workflow` in Claude Code, it:

1. **Analyzes your project** — stack, architecture, maturity, gaps, risks
2. **Recommends workflows** — from a catalog of 30+ options (QA, Security, Performance, etc.)
3. **Generates a complete workflow** — an orchestrator + specialized agents tailored to YOUR codebase
4. **Installs everything** — `.claude/commands/` orchestrator + `.claude/agents/` subagents

Each generated workflow produces:

```
.claude/
  commands/
    [workflow].md          <- orchestrator (slash command)
  agents/
    [workflow]/
      agent-1.md           <- independent specialist agent
      agent-2.md           <- independent specialist agent
      agent-N.md           <- independent specialist agent
```

## Install

### macOS / Linux

**One-liner:**

```bash
curl -sL https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/install.sh | bash
```

**Clone & install:**

```bash
git clone https://github.com/LeoPeres/claude-workflow-architect.git
cd claude-workflow-architect
bash install.sh
```

**Manual:**

```bash
mkdir -p ~/.claude/commands
curl -sL https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md \
  -o ~/.claude/commands/workflow.md
```

### Windows

**PowerShell one-liner:**

```powershell
irm https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/install.ps1 -OutFile $env:TEMP\install-wfa.ps1; & $env:TEMP\install-wfa.ps1
```

**Clone & install:**

```powershell
git clone https://github.com/LeoPeres/claude-workflow-architect.git
cd claude-workflow-architect
.\install.ps1
```

**Manual (PowerShell):**

```powershell
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.claude\commands"
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md" `
  -OutFile "$env:USERPROFILE\.claude\commands\workflow.md"
```

**Manual (CMD):**

```cmd
mkdir %USERPROFILE%\.claude\commands
curl -sL https://raw.githubusercontent.com/LeoPeres/claude-workflow-architect/main/commands/workflow.md -o %USERPROFILE%\.claude\commands\workflow.md
```

## Usage

Open Claude Code in any project and type:

```
/workflow                        — analyze project, show workflow catalog
/workflow qa                     — generate QA workflow (test coverage, e2e, quality)
/workflow performance            — generate Performance workflow (bundle, render, db, assets)
/workflow security-hardening     — generate Security workflow (auth, data exposure, input, infra)
/workflow api-design             — generate API Design workflow
/workflow docs                   — generate Documentation workflow
```

The generated orchestrators support:

```
/[workflow]                      — full analysis
/[workflow] scope=quick          — critical checks only
/[workflow] scope=feature target=src/...  — specific feature
/[workflow] fix=true             — auto-fix LOW/MEDIUM issues
```

## Features

- **Stack-aware** — agents reference real technologies, folders, and patterns from YOUR project
- **tmux split panes** — when tmux is available, agents run in visible split panes for real-time monitoring
- **Scoring system** — each workflow produces a score (0-100) with APPROVED/CAUTION/BLOCKED status
- **Auto-fix** — optional automatic fixes for low-severity issues
- **Composable** — workflows suggest complementary follow-ups

## Workflow Catalog

| Category | Workflows |
|---|---|
| **PRD & Discovery** | prd, user-stories, competitive-analysis, requirements |
| **Feasibility & Risks** | feasibility, risk-assessment, cost-estimation, tech-debt-audit |
| **Planning** | spec, ux-audit, architecture, db-design |
| **Development** | dev-standards, api-design, refactor, sync-strategy, code-review |
| **Quality** | qa, testing, a11y, performance, security-hardening |
| **Deploy & Ops** | cicd, deploy-checklist, monitoring, incident-response |
| **Evolution** | docs, onboarding, scale-prep, migration |

## How it works

The Workflow Architect is a **meta-agent** — it doesn't run checks itself. Instead, it:

1. Profiles your project (stack, maturity, gaps)
2. Selects the right agents from a catalog of 40+ specialists
3. Generates each agent with project-specific context
4. Creates an orchestrator that spawns agents via `claude -p` in tmux panes
5. Agents run independently, produce structured reports
6. Orchestrator consolidates into a scored summary

## Requirements

- [Claude Code](https://claude.ai/code) CLI
- `tmux` (optional, recommended for split-pane agent visibility — macOS/Linux only)

## Uninstall

**macOS / Linux:**

```bash
rm ~/.claude/commands/workflow.md
```

**Windows (PowerShell):**

```powershell
Remove-Item "$env:USERPROFILE\.claude\commands\workflow.md"
```

## License

MIT
