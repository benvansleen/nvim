{ inputs, ... }:

{
  flake-file.inputs = {
    "plugins-refer-nvim" = {
      url = "github:juniorsundar/refer.nvim";
      flake = false;
    };
    "plugins-blood-nvim" = {
      url = "github:anomalyco/blood";
      flake = false;
    };
  };

  systems = inputs.nixpkgs.lib.systems.flakeExposed;

  perSystem =
    {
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
              nvim-treesitter.allGrammars = final.lib.flatten [
                prev.vimPlugins.nvim-treesitter.allGrammars
                (prev.tree-sitter.buildGrammar {
                  language = "blood";
                  version = "0.1.0";
                  src = "${inputs."plugins-blood-nvim"}/editors/tree-sitter";
                  generate = true;
                })
                (prev.tree-sitter.buildGrammar {
                  language = "lisette";
                  version = "0.1.0";
                  src = "${inputs."plugins-lisette-nvim"}/editors/tree-sitter-lisette";
                  generate = false;
                })
              ];
            };
          })
        ];
      };
    };
}
