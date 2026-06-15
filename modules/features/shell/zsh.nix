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

      sessionVariables = {
        EDITOR = "nvim";
      };

      setOptions = [
        "EXTENDED_GLOB"
      ];

      shellAliases = {
        "cf" = "find . -type f | wc -l";
      };

      initContent = ''
        bindkey '^E' autosuggest-accept
        bindkey "^[[1;5C" forward-word
	    bindkey "^[[1;5D" backward-word

        mpvv() {
          local -a cover

          zparseopts -D -E c:=cover

          mpv "$@" \
            --cover-art-file="''${cover[2]}" \
            --audio-display=external-first
        }

        alarm() {
          local minutes=$1
          local t=$EPOCHSECONDS
          local t_fmt=$(strftime "%H:%M" $t)
          local end_fmt=$(strftime "%H:%M" $((t + minutes*60)))
          echo "''${t_fmt} - ''${end_fmt}"
          sleep $((minutes*60)) && viewer -rs ~/nai/output/costume
        }
      '';
    };
  };
}
