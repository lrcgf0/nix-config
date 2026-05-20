{
  flake.modules.nixos.base = {
    services.tlp = {
      enable = true;

      settings = {
        #DEVICES_TO_ENABLE_ON_STARTUP = "bluetooth nfc wifi wwan";
        USB_AUTOSUSPEND = "0";
        USB_EXCLUDE_BTUSB="1";
        #RUNTIME_PM_DRIVER_DENYLIST_="mei_me nouveau radeon xhci_hcd btusb";
        RESTORE_DEVICE_STATE_ON_STARTUP="1";
      };
    };
  };
}
