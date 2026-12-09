<div align="center">

# my-starter-kit

**Everything in its place before you code.**

My Claude Code setup in one repo: one script installs the agent tooling on a machine,
and one command turns an idea into a repository that is ready for agent-driven work.

[![CI](https://img.shields.io/github/actions/workflow/status/enzo-thuilliez/my-starter-kit/ci.yml?branch=main&style=flat-square&label=CI)](https://github.com/enzo-thuilliez/my-starter-kit/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/enzo-thuilliez/my-starter-kit?style=flat-square&color=111)](https://github.com/enzo-thuilliez/my-starter-kit/releases)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/enzo-thuilliez/my-starter-kit/badge)](https://scorecard.dev/viewer/?uri=github.com/enzo-thuilliez/my-starter-kit)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-D97757?style=flat-square)](https://code.claude.com/docs)
[![License: MIT](https://img.shields.io/badge/license-MIT-111?style=flat-square)](LICENSE)
![Stacks](https://img.shields.io/badge/templates-Python%20%7C%20Next.js%20%7C%20Rust-111?style=flat-square)

[Why](#why) · [What's inside](#whats-inside) · [Built with it](#built-with-this-kit) · [Install](#install) · [Kickoff](#kitkickoff) · [Code intel](#kitcode-intel) · [Fork it](#fork-and-customize)

</div>

<!-- demo: docs/demo.gif, one sentence to an open bootstrap PR. Record it with `vhs docs/demo.tape`. -->

## Why

I kept starting repos and repeating the same things to my agents: the folder structure, a README
that sells, tests and evals, the About description, and above all the **issue → branch → PR**
flow with CI. This kit writes all of that down once.

It is opinionated and personal. It is public so you can fork it and swap in your own choices.

## How it fits together

```mermaid
flowchart TB
    subgraph machine["1 · Machine, once: install.sh"]
        direction LR
        plugins["Plugins"] ~~~ graphs["Code graphs"] ~~~ mcp["MCP servers"] ~~~ rules["Global rules"]
    end
    subgraph repo["2 · Repo, per project: /kit:kickoff"]
        direction LR
        tpl["Templates"] ~~~ docs["README + AGENTS"] ~~~ index["Graph index"] ~~~ gh["GitHub setup"]
    end
    subgraph flow["3 · Every change"]
        direction LR
        issue["Issue"] --> branch["Branch"] --> pr["PR + CI"] --> merge["Squash"] --> release["Release"]
    end
    machine --> repo --> flow
```

<sub>Plugins: workflow skills, Ponytail, Floorplan, kit · Code graphs: GitNexus, Graphify · MCP: Context7, Playwright · CI on every PR: tests, `ci-pass`, PR-title lint, secret scan.</sub>

## What's inside

The core, installed by `install.sh` or used by every template:

| Tool | What it does here | Level |
|---|---|---|
| **kit** (this plugin) | `/kit:kickoff` (new repo, with vetted skill and MCP suggestions from skills.sh and the MCP registry), `/kit:audit` (check a repo against the conventions), `/kit:sync` (port template updates to existing repos), `/kit:code-intel` | Global |
| [agent-skills](https://github.com/addyosmani/agent-skills) *or* [ECC](https://github.com/affaan-m/ECC) | Engineering workflow skills (spec → plan → test → review → ship). Pick one with `--workflow` | Global |
| [GitNexus](https://www.npmjs.com/package/gitnexus) | Code graph + impact analysis before changes (MCP, hooks) | Global + per repo |
| [Context7](https://github.com/upstash/context7) | Up-to-date library docs in context (MCP) | Global |
| [Playwright MCP](https://github.com/microsoft/playwright-mcp) | Lets the agent drive a real browser to check the UI | Global |
| [just](https://github.com/casey/just) | One `just check` per repo: what agents, contributors and CI all run | Global + per repo |
| [pre-commit](https://pre-commit.com) | Lint, format, secret and workflow checks before each commit | Global + per repo |
| [promptfoo](https://github.com/promptfoo/promptfoo) | LLM evals and a red-team suite, wired into the LLM templates | Global + per repo |
| [release-please](https://github.com/googleapis/release-please) | Changelog, version and release from Conventional Commits | Per repo |

<details>
<summary>Also installed, and opt-in extras</summary>

| Tool | What it does here | Level |
|---|---|---|
| [Ponytail](https://github.com/DietrichGebert/ponytail) | Makes the agent write the least code that does the job | Global |
| [Floorplan](https://github.com/haydenschmitty/floorplan) | Human-readable map of an app's architecture, on demand | Global |
| [Graphify](https://github.com/safishamsi/graphify) | Graph of code **and** docs, PDFs, images; `/kit:code-intel` picks it over GitNexus for doc-heavy repos | Global + per repo |
| [ccusage](https://github.com/ryoppippi/ccusage) | Measures token usage, to check what the rest actually saves | Global |
| [Langfuse](https://github.com/langfuse/langfuse) | LLM tracing in the templates; self-host with `--with-langfuse` | Per repo |
| [OmniRoute](https://github.com/diegosouzapw/OmniRoute) | Local LLM gateway, opt-in with `--with-omniroute` | Optional |

</details>

**Templates** (copied by `/kit:kickoff`):

- `common` — `AGENTS.md` (+ `CLAUDE.md` → `@AGENTS.md`), `.agents/skills/` shared by every agent
  (`.claude/skills` links to it), `DECISIONS.md` (ADRs), issue forms
  (bug, feature, task), PR template, `type:*` / `priority:*` / `area:*` labels, CODEOWNERS,
  Dependabot, SHA-pinned workflows (PR-title lint, release-please, gitleaks, label sync, an
  opt-in agent PR review driven by `AGENTS.md`), `.claude/settings.json` (agents can't push
  `main`, force-push or merge) with Claude Code hooks (block `.env` and keys; lint and run the
  related tests after each edit), a dev container, a CI check that the README diagram still
  matches the code, pre-commit with a commit-msg hook, CONTRIBUTING, SECURITY, LICENSE.
  A `.gitattributes` (LF line endings, generated files folded in diffs).
  Every stack has a `justfile`: `just check` runs exactly what CI runs. Security: OpenSSF
  Scorecard, dependency review on PRs, zizmor on workflows (pre-commit), CodeQL default setup
  and immutable releases turned on by kickoff.
- `python` — uv, FastAPI, pydantic-settings, LiteLLM + Langfuse LLM layer (hosted or local via
  Ollama), versioned prompt files, a runtime guardrail that blocks numbers not found in the
  input data, committed OpenAPI schema, Ruff, mypy strict, pytest with coverage, Hypothesis
  property tests, recorded LLM calls (VCR), pip-audit, promptfoo evals gated against `main` with
  a cost budget, a prompt-injection red-team suite, Dockerfile, CI.
- `typescript` — Next.js (App Router) overlay: Tailwind + shadcn/ui, Biome, Zod env validation,
  Vercel AI SDK (Anthropic, OpenAI, local Ollama) + Langfuse, versioned prompt files, Vitest,
  Playwright, pnpm audit, promptfoo evals gated against `main`, red-team suite, CI with e2e.
  In a monorepo, API types are generated from the committed OpenAPI schema.
- `rust` — edition 2024 CLI + library (clap, anyhow, thiserror, tracing), clippy pedantic
  with `-D warnings`, rustfmt, cargo-deny (licences, advisories), integration test, CI.
- Python and TypeScript together as a monorepo (`apps/api` + `apps/web`).
- `privacy` — opt-in overlay for projects with real data: a CI check that fails on any term
  from a secret denylist (never printed), `private/` ignored, AGENTS.md rules and ADRs for
  pseudonymizing outbound calls.

## Built with this kit

Four of my own repos follow the same templates, CI and issue → PR flow:

| Repo | What it is | Stack | Specific to it |
|---|---|---|---|
| [rag-hive](https://github.com/enzo-thuilliez/rag-hive) | Multi-agent swarm that benchmarks RAG pipelines on your PDFs | Python · React | Releases off until the project works |
| [pillbox](https://github.com/enzo-thuilliez/pillbox) | AI-assisted staff scheduling for pharmacies | TypeScript · Python | CI check that fails on any real name (denylist kept in a secret) |
| [orderup](https://github.com/enzo-thuilliez/orderup) | Claude Code sessions as cooks in a 3D kitchen, `npx orderup-cli` | TypeScript · three.js | Keeps its own Changesets and npm release |
| [etf-replication-engine](https://github.com/enzo-thuilliez/etf-replication-engine) | Rust optimizer for index replication, driven by an LLM agent over MCP | Rust · Python · React | Cargo workspace with shared clippy lints and cargo-deny |

Each has the same `AGENTS.md` shape, `ci-pass` / PR-title / secret-scan checks, labels as code
and a protected `main`, so an agent dropped into any of them already knows the rules.

## Install

Requirements: Linux or WSL (Ubuntu), Node 22+, [Claude Code](https://code.claude.com/docs),
[GitHub CLI](https://cli.github.com). The script installs the rest (uv, build tools) and asks
for `sudo` only for apt packages.

```bash
git clone https://github.com/enzo-thuilliez/my-starter-kit.git
cd my-starter-kit
./install.sh --dry-run     # see what it would do
./install.sh               # do it
```

Options:

| Flag | Effect |
|---|---|
| `--workflow=agent-skills` | Default workflow layer. Uninstalls ECC if present |
| `--workflow=ecc` | ECC instead, with `ECC_HOOK_PROFILE=minimal`. Uninstalls agent-skills |
| `--with-omniroute` | Install the OmniRoute gateway (Node 22 or 24) |
| `--with-langfuse` | Run a self-hosted Langfuse with Docker on `localhost:3000` |
| `--windows-too` | Print the PowerShell steps for Claude Code on the Windows side |
| `--dry-run` | Print every command, change nothing |

The script is **idempotent**: run it again any time to update everything. Your global rules
go into a delimited block of `~/.claude/CLAUDE.md`; anything else in that file is left alone,
and a `.bak` is kept on every change.

Only want the skills? `claude plugin marketplace add enzo-thuilliez/my-starter-kit && claude plugin install kit@my-starter-kit`.

## `/kit:kickoff`

Run it in an empty folder, an empty GitHub repo, or a repo that already has code.

1. **Detects** where you start. Existing code is never overwritten (retrofit mode).
2. **Asks one sentence**, then **two rounds of pre-filled questions** (name, features, stack,
   LLM, deploy, visibility, evals, admin bypass) and shows the **spec**; nothing is created
   before you say `go`.
3. Opens a **"Bootstrap repository"** issue and a `chore/<n>-bootstrap` branch.
4. **Applies the templates** and scaffolds the stack.
5. Writes **AGENTS.md** for the project and a **selling README**.
6. Gets lint, types and tests **green**, installs pre-commit, runs `/kit:code-intel`.
7. Opens the **bootstrap PR** — you review and merge it.
8. Sets the **About and topics**, squash-only merges, branch auto-delete, labels, and
   a **ruleset** on `main` kept in `.github/rulesets/main.json`: PR, `ci-pass`, PR title and
   secret scan required (skipped for private repos on a free plan, which GitHub doesn't allow).
9. Creates a **v0.1 milestone** with one issue per feature: the milestones are the roadmap,
   linked from the README (no `ROADMAP.md` to keep in sync).
10. Leaves **releases off**: a "first release" issue explains how to turn them on
    (`gh variable set RELEASES_ENABLED --body true`) once the project actually works.

A Python project ends up like this:

```
my-project/
├── .github/
│   ├── ISSUE_TEMPLATE/        bug · feature · task
│   ├── workflows/             ci · evals · pr-title · release-please · secrets · labels · scorecard · dependency-review
│   ├── rulesets/main.json     rules for main, applied by kickoff
│   ├── CODEOWNERS  dependabot.yml  labels.yml  pull_request_template.md
├── src/app/                   main.py · config.py · llm.py
├── tests/                     test_api.py · test_llm.py
├── evals/                     promptfooconfig.yaml · provider.py
├── AGENTS.md  CLAUDE.md  README.md  CONTRIBUTING.md  SECURITY.md  LICENSE
├── .agents/skills/            project skills (.claude/skills links here)
├── Dockerfile  pyproject.toml  justfile  .pre-commit-config.yaml  .env.example  .gitattributes
└── release-please-config.json
```

## `/kit:code-intel`

GitNexus and Graphify overlap, so each repo gets **one** primary graph tool. The skill measures
the repo: mostly code → **GitNexus** (call chains, impact before a refactor); docs, PDFs or
notes that matter as much as code → **Graphify**. It tells you why, indexes, and writes the
"Code intelligence" section of `AGENTS.md`. You can always overrule it.

## Global rules

`global/CLAUDE.md` is what I used to repeat in every session:

- English everywhere.
- Never push to `main`; issue → `type/<n>-desc` branch → PR with `Closes #n`; Conventional Commits; squash.
- The agent opens the PR and stops. Merging is mine.
- Tests with every change, `just check` green before a PR, never skip a test.
- Impact analysis before refactors, Context7 for library docs.
- Selling README, About in sync, no secrets in git.

## Fork and customize

1. Fork, then replace `enzo-thuilliez/my-starter-kit` in `install.sh` (`REPO=`) and in
   `.claude-plugin/marketplace.json`.
2. Edit `global/CLAUDE.md` — it is your rulebook.
3. Change the tool list in `install.sh` (each step is a small function).
4. Add a stack: create `templates/<stack>/` with its files and a `_kit.md` (scaffold commands,
   AGENTS.md command table, monorepo notes). `/kit:kickoff` reads it.
5. Template rules (see `scripts/apply-template.sh --help`): stack files overwrite `common` ones,
   `*.append` files are appended, `_kit.md` is never copied, only `{{UPPER_CASE}}` variables you
   pass are replaced.

## Contributing

Issues and PRs welcome. The kit follows its own rules: see [AGENTS.md](AGENTS.md).
Before a PR: `just check` (shellcheck, workflow lint, plugin validation, YAML/JSON, install dry run).

## License

[MIT](LICENSE) © 2026 Enzo Thuilliez. Each tool listed above keeps its own license.
