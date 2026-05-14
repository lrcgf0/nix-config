{
  flake.modules.homeManager.shell = {
    programs.starship = {
      enable = true;

      enableZshIntegration = true;

      settings = {
        add_newline = false;
      };
    };

    programs.zsh.initContent = ''
      eval "$(starship init zsh)"
    '';
  };
}
