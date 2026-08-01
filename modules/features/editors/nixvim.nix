{
  flake.modules.homeManager.editors = 
  { inputs, pkgs, ... }: {
    imports = [
      inputs.nixvim.homeModules.nixvim
    ];

    programs.nixvim = {
      enable = true;

      extraPlugins = with pkgs.vimPlugins; [
        vim-surround
      ];

      viAlias = true;
      vimAlias = true;

      colorschemes.catppuccin.enable = true;
      plugins.lualine.enable = true;
    
      plugins.nvim-tree.enable = true;

      globals = {
        mapleader = " ";
      };

      opts = {
        number = true;
	    relativenumber = true;

	    scrolloff = 13;
	    signcolumn = "yes";

    	expandtab = true;
    	shiftwidth = 4;
    	tabstop = 4;
    	smartindent = true;

    	ignorecase = true;
    	smartcase = true;
    	hlsearch = true;
    	incsearch = true;

    	clipboard = "unnamedplus";

    	splitright = true;
    	splitbelow = true;

    	undofile = true;
      };

      keymaps = [
        {
          mode = "n";
          key = "<C-h>";
          action = "<C-w>h";
        }
        {
          mode = "n";
          key = "<C-j>";
          action = "<C-w>j";
        }
        {
          mode = "n";
          key = "<C-k>";
          action = "<C-w>k";
        }
        {
          mode = "n";
          key = "<C-l>";
          action = "<C-w>l";
        }
        {
          mode = "n";
          key = "<Esc>";
          action = "<cmd>nohlsearch<CR>";
        }
        {
          mode = "v";
          key = "J";
          action = ":m '>+1<CR>gv=gv";
        }
        {
          mode = "v";
          key = "K";
          action = ":m '<-2<CR>gv=gv";
        }
        { 
          mode = "i";
          key = "jk";
          action = "<ESC>";
        }
      ];

      extraConfigLua = ''
        if vim.g.neovide then
          local function save() vim.cmd.write() end
          local function copy() vim.cmd([[normal! "+y]]) end
          local function paste() vim.api.nvim_paste(vim.fn.getreg("+"), true, -1) end
          vim.keymap.set({ "n", "i", "v" }, "<C-s>", save, { desc = "Save" })
          vim.keymap.set("v", "<C-c>", copy, { silent = true, desc = "Copy" })
          vim.keymap.set({ "n", "i", "v", "c", "t" }, "<C-v>", paste, { silent = true, desc = "Paste" })
        end
  '';
    };
  };
}
