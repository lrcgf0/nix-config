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
              run = "viewer %s";
              orphan = true;
              desc = "viewer";
            }
          ];

          ts = [
            {
              run = "mpv %s";
              orphan = true;
              desc = "ts";
            }
          ];

          pdf = [
            {
              run = "soffice --draw %s";
              orphan = true;
              desc = "pdf";
            }
          ];
        };

        open = {
          prepend_rules = [
            {
              mime = "image/*";
              use = "image";
            }

            {
              url = "*.ts";
              use = "ts";
            }

            { 
              url = "*.pdf";
              use = "pdf";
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
