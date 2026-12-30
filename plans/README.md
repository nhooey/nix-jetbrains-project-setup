# Plans

Active multi-step plans for `nix-jetbrains-project-setup` live under `plans/` as declarative Markdown graphs.
Run `plans status` for rollups and `plans ready` for unblocked work waves.

## Active plans

| Plan | Kind | Essence |
| --- | --- | --- |
| [JetBrains SDK and Rider support](jetbrains-sdk-and-rider-support/_0-overview.md) | Feature | Register Nix-linked SDKs in IDE-wide `jdk.table.xml`, wire project SDKs in `.idea/misc.xml`, and apply excludes to Rider's `.idea/.idea.<name>/` layout. |

## Boundaries & cross-plan order

- **JetBrains SDK and Rider support:** Scoped to JetBrains IDE metadata files (`jdk.table.xml`, `.idea/misc.xml`, and Rider `.idea/.idea.<name>/` excludes) managed by `src/nix_jetbrains_project_setup/cli.py`.
