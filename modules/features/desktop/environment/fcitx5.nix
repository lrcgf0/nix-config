{
  flake.modules.homeManager.desktop = 
  { pkgs, ... } : {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";

      fcitx5 = {
        addons = with pkgs; [
	  fcitx5-mozc-ut
	  fcitx5-hangul
	];

        waylandFrontend = true;

	settings = {
	  inputMethod = {
	    "Group/0" = {
	      Nmae = "Default";
	      "Default Layout" = "us";
	      DefaultIM = "keyboard-us";
	    };

	    "Group/0/Items/0".Name = "keyboard-us";
	    "Group/0/Items/1".Name = "keyboard-fr-bepo";
	    "Group/0/Items/2".Name = "keyboard-gr-polytonic";
	  };
	};
      };
    };
  };
}
