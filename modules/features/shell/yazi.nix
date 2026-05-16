{
  flake.modules.homeManager.shell = 
    { pkgs, ...}: {
    home.packages = with pkgs; [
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
      };

      flavors =  { kanagawa-dragon = ./kanagawa-dragon;
      };

      theme = {
        flavor = { 
	  light = "kanagawa-dragon";
	  dark = "kanagawa-dragon";
	};
      };
    };
  };
}
