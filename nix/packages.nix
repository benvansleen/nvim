{ inputs, self, ... }:

{
  flake-file.inputs = {
    "plugins-blood-nvim" = {
      url = "github:anomalyco/blood";
      flake = false;
    };
    "plugins-lisette-nvim" = {
      url = "github:ivov/lisette";
      flake = false;
    };
    "plugins-refer-nvim" = {
      url = "github:juniorsundar/refer.nvim";
      flake = false;
    };
  };

  imports = [
    inputs.flake-parts.flakeModules.easyOverlay
  ];

  perSystem =
    {
      self',
      config,
      pkgs,
      ...
    }:
    {
      overlayAttrs = {
        # Use the standalone wrapper so its dependencies don't resolve back to pkgs.neovim.
        inherit (self'.packages) neovim;
        inherit (config.packages) nvim-treesitter;
      };

      packages = {
        neovim = self.wrappers.neovim.config.wrap { inherit pkgs; };
        default = self'.packages.neovim;

        refer-nvim =
          let
            pname = "refer-nvim";
            src = inputs."plugins-${pname}";
          in
          pkgs.vimUtils.buildVimPlugin {
            inherit src pname;
            version = toString (src.lastModifiedDAte or "master");
            patches = [
              ./patches/refer-find-file.patch
              ./patches/refer-hide-count.patch
            ];
          };
        nvim-treesitter = pkgs.vimPlugins.nvim-treesitter.overrideAttrs (old: {
          passthru = old.passthru // {
            allGrammars = old.passthru.allGrammars ++ [
              config.packages.tree-sitter-blood
              config.packages.tree-sitter-lisette
            ];
          };
        });
        tree-sitter-blood = pkgs.tree-sitter.buildGrammar {
          language = "blood";
          version = "0.1.0";
          src = "${inputs."plugins-blood-nvim"}/editors/tree-sitter";
          generate = true;
        };
        tree-sitter-lisette = pkgs.tree-sitter.buildGrammar {
          language = "lisette";
          version = "0.1.0";
          src = "${inputs."plugins-lisette-nvim"}/editors/tree-sitter-lisette";
          generate = false;
        };
      };
    };
}
