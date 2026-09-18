{
  lib,
  config,
  pkgs,
  ...
}:
{
  home.username = "jbmelberg";
  home.homeDirectory = "/home/jbmelberg";
  home.stateVersion = "26.05";

  programs.git = {
    enable = true;
    settings.user = {
      name = "Joseph Melberg";
      email = "josephbmelbergthird@outlook.com";
    };
  };

  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true; # Fixes common issues with GTK 3 apps
    config = rec {
      modifier = "Mod4";
      window = {
        titlebar = false;
      };

      input = {
        "type:touchpad" = {
          # Enables or disables tap for specified input device.
          tap = "enabled";
          # Enables or disables natural (inverted) scrolling for the specified input device.
          natural_scroll = "enabled";
          # Enables or disables disable-while-typing for the specified input device.
          dwt = "enabled";
        };
      };
      keybindings =
        let
          modifier = config.wayland.windowManager.sway.config.modifier;
        in
        lib.mkOptionDefault {
          # Brightness Controls
          "XF86MonBrightnessDown" = "exec brightnessctl set 1%-";
          "XF86MonBrightnessUp" = "exec brightnessctl set 1%+";

          # Volume Controls
          "XF86AudioRaiseVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ +1%";
          "XF86AudioLowerVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ -1%";
          "XF86AudioMute" = "exec pactl set-sink-mute @DEFAULT_SINK@ toggle";
          "${modifier}+l" = "exec swaylock & systemctl hibernate";
        };
    };
  };

}
