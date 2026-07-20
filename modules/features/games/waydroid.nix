{
  flake.modules.nixos.games = 
    { pkgs, ... }: {
      virtualisation.waydroid.enable = true;
      virtualisation.waydroid.package = pkgs.waydroid-nftables;
      environment.systemPackages = with pkgs; [ 
        android-tools
        wl-clipboard
        evtest
      ];

      users.users.baunaa.extraGroups = [ "input" ];
      boot.kernelModules = [ "uinput" ];
    };
}
