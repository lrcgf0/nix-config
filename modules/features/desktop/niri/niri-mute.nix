{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }:
 let
  toggleTargetMute = pkgs.writeShellScriptBin "toggle-target-mute" ''
    set -euo pipefail

    TARGET_FILE="$HOME/.config/niri/mute-target.txt"

    if [ ! -f "$TARGET_FILE" ]; then
        mkdir -p "$(dirname "$TARGET_FILE")"
        echo "game" > "$TARGET_FILE"
    fi

    TARGET_NAME=$(tr -d '[:space:]' < "$TARGET_FILE" | tr '[:upper:]' '[:lower:]')

    if [ -z "$TARGET_NAME" ]; then
        exit 0
    fi

    node_id=$(${pkgs.pipewire}/bin/pw-dump | ${pkgs.jq}/bin/jq -r --arg target "$TARGET_NAME" '
      .[]
      | select(.type == "PipeWire:Interface:Node" and .info.props["media.class"] == "Stream/Output/Audio")
      | select(
          ((.info.props["node.name"] // "") | tostring | ascii_downcase | contains($target)) or
          ((.info.props["application.name"] // "") | tostring | ascii_downcase | contains($target)) or
          ((.info.props["application.process.binary"] // "") | tostring | ascii_downcase | contains($target))
        )
      | .id
    ' | head -n 1)

    if [ -n "$node_id" ] && [ "$node_id" != "null" ]; then
        ${pkgs.wireplumber}/bin/wpctl set-mute "$node_id" toggle
    fi
  '';
in
{
  home.packages = [ toggleTargetMute ];

  programs.niri.settings = {
    binds = {
        # Pressing Mod+M will mute whatever app name is currently written in the text file
        "Mod+period".action.spawn = "${toggleTargetMute}/bin/toggle-target-mute";
        "Mod+Shift+period".action.spawn = "~/.config/niri/toggle-focused-audio";
    };
  };
};
}
