{ ... }:
{
  programs.waybar = {
    enable = true;

    systemd.enable = true;

    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 36;
      spacing = 8;

      modules-left = [
        "hyprland/workspaces"
      ];

      modules-center = [
        "hyprland/window"
      ];

      modules-right = [
        "network"
        "pulseaudio"
        "battery"
        "clock"
        "tray"
      ];

      "hyprland/workspaces" = {
        disable-scroll = true;
        all-outputs = false;
        format = "{name}";
      };

      "hyprland/window" = {
        max-length = 45;
      };

      network = {
        format-wifi = "WIFI {essid}";
        format-ethernet = "LAN";
        format-disconnected = "OFFLINE";
        tooltip = false;
      };

      pulseaudio = {
        format = "VOL {volume}%";
        format-muted = "MUTED";
        scroll-step = 5;
      };

      battery = {
        states = {
          warning = 30;
          critical = 15;
        };

        format = "BAT {capacity}%";
        format-charging = "CHG {capacity}%";
        format-full = "BAT FULL";
      };

      clock = {
        format = "{:%a %d %b %H:%M}";
        tooltip = false;
      };

      tray = {
        icon-size = 16;
        spacing = 8;
      };
    };

    style = ''
      * {
        font-family: monospace;
        font-size: 13px;
        min-height: 0;
      }

      window#waybar {
        background: rgba(30, 30, 46, 0.96);
        color: #cdd6f4;
        border-bottom: 1px solid #45475a;
      }

      #workspaces button {
        padding: 0 10px;
        color: #a6adc8;
        border-radius: 8px;
      }

      #workspaces button.active {
        background: #cba6f7;
        color: #1e1e2e;
      }

      #workspaces button:hover {
        background: #313244;
        color: #cdd6f4;
        box-shadow: none;
      }

      #window,
      #network,
      #pulseaudio,
      #battery,
      #clock,
      #tray {
        padding: 0 10px;
        margin: 4px 2px;
        background: #313244;
        border-radius: 8px;
      }

      #battery.warning {
        color: #f9e2af;
      }

      #battery.critical {
        color: #f38ba8;
      }
    '';
  };
}
