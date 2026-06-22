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
	      globalOptions = {
	        "Hotkey/EnumerateForwardKeys" = {
	          "0" = "Control+Super+space";
	        };

	        "Behavior" = {
	          "ActiveByDefault" = true;
	          "resetStateWhenFocusIn" = "No";
	          "ShareInputState" = "All";

	          "OverrideXkbOption" = true;
	          "CustomXkbOption" = "caps:backspace,lv3:switch";
	        };
	      };

          addons.hangul.globalSection = {
            Keyboard = "Sebeolsik Final";
          };

	      inputMethod = {
	        "Groups/0" = {
	          Name = "Default";
	          "Default Layout" = "us";
	          DefaultIM = "keyboard-us";
	        };
            "Groups/1" = {
              Name = "2";
              "Default Layout" = "us";
              DefaultIM = "keyboard-us";
            };

	        "Groups/0/Items/0".Name = "keyboard-us";
	        "Groups/0/Items/1".Name = "keyboard-fr-ergol";
	        "Groups/0/Items/2".Name = "keyboard-gr-polytonic";

            "Groups/1/Items/0".Name = "keyboard-us";
            "Groups/1/Items/1".Name = "mozc";
            "Groups/1/Items/2".Name = "hangul";

	        "GroupOrder" = {
	          "0" = "Default";
              "1" = "2";
	        };
	      };
	    };  
      };
    };
  };
}
