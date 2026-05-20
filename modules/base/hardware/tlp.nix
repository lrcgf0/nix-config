{
  flake.modules.nixos.base = {
    services.tlp = {
      enable = true;

      settings = {
        #DEVICES_TO_ENABLE_ON_STARTUP = "bluetooth nfc wifi wwan";
        USB_AUTOSUSPEND = "0";
        #USB_EXCLUDE_BTUSB="1";
      };
    };
  };
}
