{
  description = "Development-only flake inputs for nix-jetbrains-project-setup";

  inputs = {
    # Named with a `dev-` prefix so `flake-parts` `partitions` (`inputs //
    # extraInputs`) does not shadow the root flake's `nixpkgs`, `flake-parts`,
    # or `systems` inside the `dev` partition, while still deduplicating those
    # transitive inputs within `dev/flake.lock`.
    dev-nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    dev-flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "dev-nixpkgs";
    };

    dev-systems.url = "github:nix-systems/default";

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "dev-nixpkgs";
    };

    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "dev-nixpkgs";
    };

    document-skills = {
      url = "github:nhooey/document-skills";
      inputs = {
        nixpkgs.follows = "dev-nixpkgs";
        systems.follows = "dev-systems";
        flake-parts.follows = "dev-flake-parts";
        agent-skills-nix.inputs = {
          nixpkgs.follows = "dev-nixpkgs";
          flake-parts.follows = "dev-flake-parts";
          systems.follows = "dev-systems";
          devshell.follows = "devshell";
        };
      };
    };
  };

  outputs = _: { };
}
