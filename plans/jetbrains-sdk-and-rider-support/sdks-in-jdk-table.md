---
state: proposed
touches:
  - src/nix_jetbrains_project_setup/cli.py
observed-commit: 13cfa94
---

# Register each SDK in the IDE-wide `jdk.table.xml`

## Observed state

`src/nix_jetbrains_project_setup/cli.py` links `.nix/sdk/<name>` in each project and does not update IDE-wide `jdk.table.xml` files.

## Desired state

- Each SDK in `sdks` is registered once in each target IDE's `jdk.table.xml` under a stable name pointing at `.nix/sdk/<name>`, so the IDE lists it without manual configuration.
- `jdk.table.xml` is written only when that IDE is not running so an open IDE cannot overwrite the entry on exit.

### Check

- Unit tests verify idempotent XML registration in `jdk.table.xml` fixtures and confirm writes are skipped when the target IDE process is active.

## Transition

1. Detect target JetBrains IDE config directories and check whether the corresponding IDE process is running before writing.
2. Parse and idempotently upsert `<jdk>` entries pointing at `.nix/sdk/<name>` in `src/nix_jetbrains_project_setup/cli.py`.
3. Add fixture tests covering fresh registration, idempotent reruns, and running-IDE skipping.
