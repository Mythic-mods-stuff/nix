{ pkgs, ... }:
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      background = [
        {
          monitor = "";
          path = "screenshot";
          blur_passes = 3;
          blur_size = 8;
        }
      ];

      label = [
        {
          monitor = "";
          text = "$TIME";

          color = "rgb(cdd6f4)";
          font_size = 96;
          font_family = "JetBrainsMono Nerd Font";

          position = "0, 100";
          halign = "center";
          valign = "center";
        }

        {
          monitor = "";
          text = "cmd[update:60000] date +'%A, %d %B'";

          color = "rgb(a6adc8)";
          font_size = 18;
          font_family = "JetBrainsMono Nerd Font";

          postion = "0, 30";
          halign = "center";
          valign = "center";
        }
      ];

      "input-field" = [
        {
          monitor = "";

          size = "320, 60";
          postion = "0, -80";

          outline_thickness = 2;

          dots_size = 0.25;
          dots_spacing = 0.3;
          dots_center = true;

          outer_color = "rgb(cba6f7)";
          inner_color = "rgb(1e1e2e)";
          font_color = "rgb(cdd6f4)";

          fail_color = "rgb(f38ba8)";
          check_color = "rgb(a6e3a1)";

          fade_on_empty = false;
          placeholder_text = "Enter password...";
          fail_text = "$FAIL";

          rounding = 12;
          shadow_passes = 2;

          halign = "center";
          valign = "center";
        }
      ];
    };
  };

  services.hypridle = {
    enable = true;
    systemdTarget = "graphical-session.target";

    settings = {
      general = {
        lock_cmd = "${pkgs.procps}/bin/pidof hyprlock || ${pkgs.hyprlock}/bin/hyprlock";

        before_sleep_cmd = "loginctl lock-session";

        after_sleep_cmd = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
      };

      listener = [
        {
          timeout = 300;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 600;

          on-timeout = "hyprctl dispatch 'hl.dsp.dpms({ action = \"disable\" })'";

          on-resume = "hyprctl dispatch 'hl.dsp.dpms({ action = \"enable\" })'";
        }
      ];
    };
  };

  services.hyprpolkitagent = {
    enable = true;
  };
}
