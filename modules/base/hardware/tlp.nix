{
  flake.modules.nixos.base = {
    services.tlp = {
      enable = true;

      settings = {
 	TLP_AUTO_SWITCH = 2;

        TLP_PROFILE_AC = "BAL";
	TLP_PROFILE_BAT = "SAV";
      };
    };
  };
}
