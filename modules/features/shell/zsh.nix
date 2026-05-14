{
  flake.modules.nixos.shell = 
  { pkgs, ... }: {
    programs.zsh.enable = true;

    users.users.baunaa = {
      shell = pkgs.zsh;
    };
  };

  flake.modules.homeManager.shell = {
    programs.zsh = {
      enable = true;

      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      autocd = true;

      history = {
        size = 10000;
	path = "$HOME/.zsh_history";
	ignoreDups = true;
	share = true;
      };

      initContent = ''
        bindkey "^[[1;5C" forward-word
	bindkey "^[[1;5D" backward-word
      '';
    };
  };
}
