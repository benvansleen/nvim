{ inputs, ... }:

{
  systems = inputs.nixpkgs.lib.systems.flakeExposed;

  perSystem =
    {
      self',
      lib,
      system,
      ...
    }:
    {
      _module.args.pkgs = import inputs.nixpkgs {
        inherit system;
        config.allowUnfreePredicate =
          pkg:
          builtins.elem (lib.getName pkg) [
            "copilot-language-server"
            "replace"
          ];
        overlays = [
          (final: prev: {
            vimPlugins = final.lib.recursiveUpdate prev.vimPlugins {
              inherit (self'.packages) refer-nvim;
            };
          })
        ];
      };
    };
}
