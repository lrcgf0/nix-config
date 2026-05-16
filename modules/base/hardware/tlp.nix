{
  flake.modules.nixos.base = {
    services.power-profiles-daemon.enable = false;
    systemd.services.power-profiles-daemon.enable = false;

    services.tlp = {
      enable = true;

      settings = {
 	TLP_AUTO_SWITCH = 2;

        PLATFORM_PROFILE_ON_AC = "balanced";
	PLATFORM_PROFILE_ON_BAT = "low-power";

	CPU_SCALING_GOVERNOR_ON_AC = "powersave";
	CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

	RESTORE_DEVICE_STATE_ON_STARTUP = 1;
      };
    };
  };
}
