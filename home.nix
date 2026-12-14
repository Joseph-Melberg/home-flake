{
  lib,
  config,
  pkgs,
  nixvim,
  ...
}:
{
  imports = [ ./vim/vim.nix ];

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

          # Screenshot
          # Takes a manual screenshot that shows options after selection.
          "${modifier}+Shift+s" = "exec selection=$(slurp) && grim -g \"$selection\" - | tee ~/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy";

          "Print" = "exec flameshot gui";
        };
    };
  };
  services.flameshot = {
  enable = true;
  settings = {
    General = {
        

      # More settings may be found on the Flameshot Github

      # Save Path
      savePath = "/home/jbmelberg/Pictures";
      # Tray
      disabledTrayIcon = true;

      # Greeting message   
      showStartupLaunchMessage = false;
      # Default file extension for screenshots (.png by default)
      saveAsFileExtension = ".png";
      # Desktop notifications
      showDesktopNotification = true;
      # Notification for cancelled screenshot
      showAbortNotification = false;
      # Whether to show the info panel in the center in GUI mode
      showHelp = true;
      # Whether to show the left side button in GUI mode
      showSidePanelButton = true;
      # Whether to enable legacy (pre-xdg-desktop-portal) screenshotting on X11
      useX11LegacyScreenshot = true;
      # Whether to skip display selection prompt (X11-only)
      captureActiveMonitor = true;


      # Color Customization
      uiColor = "#740096";
      contrastUiColor = "#270032";
      drawColor = "#ff0000";

      # For Wayland (Install Grim seperately)
      useGrimAdapter = true;
      # Stops warnings for using Grim
      disabledGrimWarning = true;
    };
  };
};

}
