# https://just.systems
# Bun and typos are pinned in .mise.toml. Run `mise install` before using these recipes.

default:
  @just --choose

lint:
    #!/bin/sh
    bun run lint:docs

# Confirm each linter still detects the known violations in lint-fixtures/.
lint-effectiveness:
    #!/bin/sh
    bun run lint:effectiveness

format:
    #!/bin/sh
    bun run format:docs

gitignore:
    gitignore.in
