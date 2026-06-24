{
  flake.modules.homeManager.editors = {
    programs.nixvim = {
      plugins.nvim-autopairs = {
        enable = true; 
      };
    };
  };
}
