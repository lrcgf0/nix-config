{
  flake.modules.nixos.base =
  { pkgs, ... }: {
    services.gnome.gnome-keyring.enable = true;

    programs.firefox.enable = true;

    nixpkgs.config.allowUnfree = true;

    environment.systemPackages = with pkgs; [
      vim
      git
      wev
    ];
  };
}
