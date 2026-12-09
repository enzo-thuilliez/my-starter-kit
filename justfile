# Checks for the kit itself. `just check` runs what CI's `check` job runs.

shell_scripts := "install.sh scripts/*.sh templates/common/.claude/hooks/*.sh templates/common/.devcontainer/*.sh templates/privacy/scripts/*.sh"

# List the recipes
default:
    @just --list

# Shellcheck every script, templates included
shellcheck:
    shellcheck {{shell_scripts}}

# Lint every workflow, templates included: actionlint (syntax, expressions) and zizmor (security)
workflows:
    uvx --from actionlint-py==1.7.12.25 actionlint .github/workflows/*.yml templates/*/.github/workflows/*.yml
    uvx zizmor@1.33.1 --offline .github/workflows templates/*/.github/workflows

# Validate the plugin and the marketplace manifests
validate:
    claude plugin validate .

# Parse every YAML and JSON file (templates with placeholders skipped)
parse:
    #!/usr/bin/env python3
    import json, pathlib, yaml
    for p in pathlib.Path(".").rglob("*"):
        if not p.is_file() or ".git" in p.parts:
            continue
        if p.suffix in (".yml", ".yaml"):
            yaml.safe_load(p.read_text())
        elif p.suffix == ".json" and "{" * 2 not in p.read_text():
            json.loads(p.read_text())
    print("YAML and JSON ok")

# Self-test of the README diagram checker shipped in the templates
diagram:
    python3 templates/common/.github/scripts/check-diagram.py --self-test

# Dry run of install.sh with every option
dry-run:
    ./install.sh --dry-run --with-omniroute --windows-too

# Everything CI's `check` job runs: before every PR
check: shellcheck workflows validate parse diagram dry-run
