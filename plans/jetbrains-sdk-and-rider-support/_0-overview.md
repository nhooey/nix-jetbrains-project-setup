---
state: proposed
needs:
  - sdks-in-jdk-table
  - project-sdk-in-misc-xml
  - rider-idea-layout
---

# JetBrains SDK and Rider support

Complete zero-manual-click JetBrains setup by registering Nix-linked SDKs in `jdk.table.xml`, selecting each project's SDK in `.idea/misc.xml`, and writing Rider excludes under `.idea/.idea.<name>/`.

| Before | After |
| --- | --- |
| `.nix/sdk/<name>` symlinks are created, but SDKs must be registered and selected manually in each IDE | SDKs are registered once in IDE-wide `jdk.table.xml` (while the IDE is closed) and selected in `.idea/misc.xml` |
| Rider projects without `modules.xml` skip excluded folders and patterns | Rider's `.idea/.idea.<name>/` layout receives the same excludes as `modules.xml` projects |

**Scope:** Feature · Targets `src/nix_jetbrains_project_setup/cli.py` and test suite · Only modifies `jdk.table.xml` when the target IDE is not running.

## Desired state

- Every SDK declared in `sdks` is registered once in each IDE's `jdk.table.xml` under a stable name pointing at `.nix/sdk/<name>`, written only when that IDE is closed.
- Each project's `.idea/misc.xml` selects one of the registered SDKs so opening the project requires no manual SDK selection.
- Rider projects using `.idea/.idea.<name>/` without `modules.xml` receive the same excluded folders and patterns as standard `modules.xml` projects.

### Check

- `nix flake check` passes unit and fixture tests covering `jdk.table.xml` registration (including closed-IDE guards), `.idea/misc.xml` updates, and Rider layout excludes.

## Scope boundaries

### Non-Goals

- Changing `.nix/sdk/<name>` symlink layout or Nix module option names.

### Rabbit Holes

- Never write `jdk.table.xml` while the target JetBrains IDE is running, because an open IDE rewrites `jdk.table.xml` on exit and drops externally written entries.

## Architecture and domains

- [`sdks-in-jdk-table.md`](sdks-in-jdk-table.md): register SDKs in IDE-wide `jdk.table.xml` when the IDE is closed.
- [`project-sdk-in-misc-xml.md`](project-sdk-in-misc-xml.md): select the registered SDK in `.idea/misc.xml`.
- [`rider-idea-layout.md`](rider-idea-layout.md): apply excluded folders and patterns to Rider's `.idea/.idea.<name>/` layout.
