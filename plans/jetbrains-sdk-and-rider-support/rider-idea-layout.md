---
state: proposed
touches:
  - src/nix_jetbrains_project_setup/cli.py
observed-commit: 13cfa94
---

# Apply excludes to Rider's `.idea/.idea.<name>/` layout

## Observed state

`src/nix_jetbrains_project_setup/cli.py` skips excluded folders and patterns whenever `.idea/` lacks `modules.xml`, even though Rider stores project settings under `.idea/.idea.<name>/`.

## Desired state

- A Rider project whose settings live in `.idea/.idea.<name>/` with no `modules.xml` receives the same excluded folders and patterns as a `modules.xml` project.

### Check

- Unit tests verify exclude entries are written idempotently into a Rider `.idea/.idea.<name>/` fixture without disturbing SDK symlinks or unrelated Rider settings.

## Transition

1. Detect `.idea/.idea.<name>/` directories in `src/nix_jetbrains_project_setup/cli.py` when `modules.xml` is absent.
2. Write the configured excluded folders and patterns into the Rider layout file format and add fixture tests.
