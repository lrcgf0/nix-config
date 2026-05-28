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

      flavors =  { tokyo-night = ./tokyo-night.yazi;
      };

      theme = {
        flavor = { 
	  light = "tokyo-night";
	  dark = "tokyo-night";
	};
      };
    };
  };
}
