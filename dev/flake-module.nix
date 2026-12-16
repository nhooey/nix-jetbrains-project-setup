{
  inputs,
  self,
  ...
}:
{
  imports = [
    inputs.devshell.flakeModule
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    {
      pkgs,
      system,
      ...
    }:
    {
      checks = {
        # The unittest suite runs in the package's checkPhase.
        package = self.packages.${system}.default;
        home-module = import ../tests/integration/home-module.nix { inherit pkgs self; };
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
            command = ''exec python3 "$PRJ_ROOT/scripts/nix_jetbrains_project_setup_dev.py" "$@"'';
          }
        ];
      };
    };
}
