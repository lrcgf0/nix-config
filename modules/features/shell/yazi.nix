{
  flake.modules.homeManager.shell = 
    { pkgs, ...}: {
    home.packages = with pkgs; [
      file
      ffmpeg
      _7zz
      jq
      poppler
      resvg
      imagemagick
      wl-clipboard
    ];

    programs.yazi = {
      enable = true;

      enableZshIntegration = true;

      shellWrapperName = "y";

      settings = {
        mgr = {
	      show_hidden = true;
	      linemode = "size";
	    };

        opener = {
          image = [
            { 
              run = "viewer \"$@\"";
              orphan = true;
              desc = "viewer";
            }
          ];
        };

        open = {
          prepend_rules = [
            {
              mime = "image/*";
              use = "image";
            }
          ];
        };
      };

      flavors =  { tokyo-night = ./tokyo-night.yazi; };

      theme = {
        flavor = { 
	      light = "tokyo-night";
	      dark = "tokyo-night";
	    };
      };
    };
  };
}
