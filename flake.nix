{
  description = "Set up JetBrains IDEs for Nix projects without touching version control";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    systems.url = "github:nix-systems/default";

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # The `flakeModules.devshellSkills` module for the dev shell. The dev
    # shell's skills live in the `skills-devshell/` sub-flake, run at
    # runtime, so this flake carries no skill inputs.
    agent-skill-flake = {
      url = "github:nhooey/agent-skill-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
    };

    document-skills = {
      url = "github:nhooey/document-skills";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        systems.follows = "systems";
        flake-parts.follows = "flake-parts";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
  };

  outputs =
    inputs@{
      self,
      flake-parts,
      systems,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import systems;

      imports = [
        inputs.agent-skill-flake.flakeModules.devshellSkills
        inputs.treefmt-nix.flakeModule
      ];

      agent-skill-flake.devshellSkills.name = "nix-jetbrains-project-setup";

      flake.homeModules.default = import ./nix/home-module.nix self;

      perSystem =
        {
          pkgs,
          config,
          system,
          ...
        }:
        {
          packages.default = pkgs.callPackage ./package.nix { };

          checks = {
            # The unittest suite runs in the package's checkPhase.
            package = config.packages.default;
            home-module = import ./nix/home-module-test.nix { inherit pkgs self; };
          };

          treefmt = {
            projectRootFile = "flake.nix";
            programs = {
              nixfmt.enable = true;
              ruff-format.enable = true;
            };
            settings.formatter.ruff-format.options = [ "--line-length=120" ];
            settings.formatter.markdown-sentence-per-line = {
              command = pkgs.lib.getExe inputs.document-skills.packages.${system}.markdown-sentence-per-line;
              includes = [ "*.md" ];
            };
          };

          devshells.default = {
            # The motd keeps the project's name, but the launcher must not
            # shadow the installed `nix-jetbrains-project-setup` command.
            name = "nix-jetbrains-project-setup-devshell";
            packages = [
              pkgs.python3
              pkgs.git
              pkgs.ruff
            ];
            commands = [
              {
                category = "dev";
                name = "nix-jetbrains-project-setup-dev";
                help = "test | check | fmt | run: the unittest suite, nix flake check, nix fmt, the command from the checkout";
                command = ''exec python3 "$PRJ_ROOT/dev/nix_jetbrains_project_setup_dev.py" "$@"'';
              }
            ];
          };
        };
    };
}
