{
  flake.modules.homeManager.editors = {
    programs.nixvim = {
      plugins.web-devicons.enable = true;
      plugins.telescope = {
        enable = true;

        extensions = {
          fzf-native.enable = true;
          ui-select.enable = true;
        };

        keymaps = {
          "<leader>ff" = {
            mode = "n";
            action = "find_files";
            options = {
              desc = "Find Files";
            };
          };
          "<leader>fg" = {
            mode = "n";
            action = "live_grep";
            options = {
              desc = "Find by Grep";
            };
          };
          "<leader>fb" = {
            mode = "n";
            action = "buffers";
            options = {
              desc = "Find Buffers";
            };
          };
          "<leader>fh" = {
            mode = "n";
            action = "help_tags";
            options = {
              desc = "Find Help";
            };
          };
        };
      };
    };
  };
}
