{ inputs, ... }:

{
  flake-file.inputs.git-hooks.url = "gh:cachix/git-hooks.nix";

  perSystem =
    {
      self',
      lib,
      system,
      ...
    }:
    {
      checks = {
        pre-commit-check = inputs.git-hooks.lib.${system}.run {
          src = lib.cleanSource ../.;
          hooks = {
            check-added-large-files.enable = true;
            check-merge-conflicts.enable = true;
            deadnix.enable = true;
            detect-private-keys.enable = true;
            end-of-file-fixer.enable = true;
            ripsecrets.enable = true;
            statix = {
              enable = true;
              settings.ignore = [ ".tack/*" ];
            };
            trim-trailing-whitespace.enable = true;
            treefmt = {
              enable = true;
              packageOverrides.treefmt = self'.formatter;
            };
          };
        };
      };
    };
}
