{
  flake.modules.homeManager.editor = 
  { config, ... }: {
    programs.nixvim = {
      plugins.treesitter = {
        enable = true;
        highlight.enable = true;
        indent.enable = true;
        folding.enable = true;
      };
    };
  };
}
