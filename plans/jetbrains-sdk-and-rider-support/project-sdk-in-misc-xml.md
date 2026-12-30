---
state: proposed
needs:
  - sdks-in-jdk-table
touches:
  - src/nix_jetbrains_project_setup/cli.py
observed-commit: 13cfa94
---

# Set the project SDK in `.idea/misc.xml`

## Observed state

`src/nix_jetbrains_project_setup/cli.py` does not read or write `.idea/misc.xml`, so users must pick a project SDK manually on first open.

## Desired state

- Each project's `.idea/misc.xml` references one of the SDKs registered in `jdk.table.xml`, so opening the project requires no manual SDK selection.

### Check

- Unit tests verify `.idea/misc.xml` creation and idempotent updates without clobbering unrelated `ProjectRootManager` attributes or sibling components.

## Transition

1. Extend `src/nix_jetbrains_project_setup/cli.py` to read `.idea/misc.xml` (or create a minimal document when absent) and set the configured project SDK reference.
2. Add fixture tests verifying existing `.idea/misc.xml` settings are preserved.
