{ inputs, ... }:

{
  flake-file.inputs.treefmt-nix.url = "gh:numtide/treefmt-nix";

  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem.treefmt = {
    projectRootFile = "flake.nix";
    settings.global.excludes = [
      ".envrc"
      ".tack/*"
    ];

    programs = {
      beautysh.enable = true;
      fnlfmt.enable = true;
      jsonfmt.enable = true;
      nixfmt.enable = true;
      statix.enable = true;
      stylua.enable = true;
    };

    # List of formatters available at https://github.com/numtide/treefmt-nix?tab=readme-ov-file#supported-programs
  };
}
