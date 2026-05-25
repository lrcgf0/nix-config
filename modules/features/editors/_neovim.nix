{
  flake.modules.nixos.editors = {
    environment.variables = {
      EDITOR = "nvim";
    };
  };

  flake.modules.homeManager.editors = {
    programs.neovim = {
      enable = true;
      viAlias = true;
      vimAlias = true;

      withRuby = false;
      withPython3 = false;
    };

    xdg.configFile."nvim".source = ./nvim;
  };
}
