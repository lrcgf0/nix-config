{
  flake.modules.homeManager.shell = {
    programs.kitty = {
      enable = true;

      settings = {
        confirm_os_window_close = 0;

    	font_family = "JetBrainsMono Nerd Font";
    	font_size = 12;

    	background_opacity = 0.6;

    	enable_audio_bell = false;
      };
    };
  };
}
