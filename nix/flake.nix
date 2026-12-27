{ inputs, config, ... }:

{
  flake-file.inputs = {
    nixpkgs.url = "gh:nixos/nixpkgs/nixpkgs-unstable";
    flake-file.url = "gh:vic/flake-file";
    flake-parts = {
      url = "gh:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    import-tree.url = "gh:denful/import-tree";
  };

  imports = [
    inputs.flake-file.flakeModules.tack
  ];

  flake-file.tack = {
    allFollow = {
      nixpkgs = [
        "nixpkgs"
        "nixpkgs-lib"
      ];
    };
    omitInputs = [ "flake-compat" ];
    shorturls = {
      gh = "github:{path}";
    };

    ## do not automatically update inputs on write-lock
    package =
      pkgs:
      pkgs.writeShellApplication {
        name = "tack";
        text = /* sh */ ''
          if [ "''${1:-}" = update ]; then
            echo "warning: tack update stubbed; pins.toml regenerated, lock untouched" >&2
            exit 0
          fi
          exec ${pkgs.tack}/bin/tack "$@"
        '';
      };
  };

  perSystem =
    { pkgs, ... }:
    {
      packages.write-lock = config.flake-file.apps.write-lock pkgs;
      checks.check-tack = config.flake-file.check-tack pkgs;
    };
}
