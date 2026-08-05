{
  flake.modules.homeManager.editors = {
    programs.nixvim = {
      plugins.nvim-tree = {
        enable = true;

        settings = {
          disable_netrw = true;
          hijack_netrw = true;

          hijack_cursor = true;

          renderer = {
            group_empty = true;
            highlight_git = true;
            highlight_opened_files = "name";
          };
        };
      };

      keymaps = [
        {
          mode = "n";
          key = "<leader>e";
          action = "<cmd>NvimTreeToggle<CR>";
          options.desc = "Toggle nvim-tree";
        }
      ];
    };
  };
}
