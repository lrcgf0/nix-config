{
  flake.modules.homeManager.ai = 
  { pkgs, ... }: {
    systemd.user.services = {
      comfyui = {
        Unit = {
          Description = "ComfyUI Server";
        };

        Service = {
          Type = "simple";
          WorkingDirectory = "/home/baunaa/ComfyUI-Installs/ComfyUI/ComfyUI";
          ExecStart = "${pkgs.steam-run}/bin/steam-run ./.venv/bin/python main.py --cpu";
        };
      };

      easygen = {
        Unit = {
          Description = "EasyGen Server";
        };

        Service = {
          Type = "simple";
          WorkingDirectory = "/home/baunaa/sisyphe/shion/game/HL_wayward_forNewbie_20261105/wml/mods/easygen";
          ExecStart = "${pkgs.nix}/bin/nix develop -c ${pkgs.bash}/bin/sh ./easygen-server.sh";
        };
      };
    };
  };
}
