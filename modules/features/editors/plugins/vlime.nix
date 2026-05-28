{
  flake.modules.homeManager.editors = 
  { pkgs, ... }: 
  let
    vlime = pkgs.vimUtils.buildVimPlugin {
      name = "vlime";
      src = pkgs.fetchFromGitHub {
        owner = "vlime";
        repo = "vlime";
        rev = "e276e9a6f37d2699a3caa63be19314f5a19a1481";
        hash = "sha256-tCqN80lgj11ggzGmuGF077oqL5ByjUp6jVmRUTrIWJA=";
      };
    };

    paredit = pkgs.vimUtils.buildVimPlugin {
      name = "paredit";
      src = pkgs.fetchFromGitHub {
        owner = "vim-scripts";
        repo = "paredit.vim";
        rev = "791c3a0cc3155f424fba9409a9520eec241c189c";
        hash = "sha256-6b8UpQ65gGAggxifesdd5OHaVcxW4WBnlE6d/dYYj5Y=";
      };
    };

  in {
    programs.nixvim = {
      extraPlugins = [ 
        vlime
        paredit
      ];

      extraConfigVim = ''
        set runtimepath+=${vlime}/vim
      '';
    };
  };
}
