{ lib, ... }:
let
  mkBind = key: action: {
    _args = [
      (lib.generators.mkLuaInline key)
      (lib.generators.mkLuaInline action)
    ];
  };

  workspaceBindings = map (
    workspace:
    mkBind "mod .. ' + ${toString workspace}'" "hl.dsp.focus({ workspace = ${toString workspace} })"
  ) (lib.range 1 9);

  moveWindowBindings = map (
    workspace:
    mkBind "mod .. ' + SHIFT + ${toString workspace}'" "hl.dsp.window.move({ workspace = ${toString workspace} })"
  ) (lib.range 1 9);

  mkMouseBind = key: action: {
    _args = [
      (lib.generators.mkLuaInline key)
      (lib.generators.mkLuaInline action)
      { mouse = true; }
    ];
  };
in
{
  wayland.windowManager.hyprland = {
    configType = "lua";

    settings = {
      mod._var = "SUPER";

      config = {
        general = {
          gaps_in = 5;
          gaps_out = 12;
          border_size = 2;

          "col.active_border" = "#cba6f7";
          "col.inactive_border" = "#45475a";

          layout = "dwindle";
        };

        decoration = {
          rounding = 8;
          active_opacity = 1.0;
          inactive_opacity = 1.0;

          shadow.enabled = false;
          blur.enabled = false;
        };

        input = {
          kb_layout = "de";
          follow_mouse = 1;
          sensitivity = 0;
        };

        dwindle = {
          preserve_split = true;
        };

        misc = {
          disable_hyprland_logo = true;
          disable_splash_rendering = true;
        };
      };

      bind = [
        (mkBind "mod .. ' + Return'" "hl.dsp.exec_cmd('kitty')")
        (mkBind "mod .. ' + Space'" "hl.dsp.exec_cmd('rofi -show drun')")
        (mkBind "mod .. ' + SHIFT + A'" "hl.dsp.exec_cmd('pavucontrol')")
        (mkBind "mod .. ' + E'" "hl.dsp.exec_cmd('thunar')")
        (mkBind "mod .. ' + SHIFT + V'" "hl.dsp.exec_cmd('cliphist-picker')")
        (mkBind "'Print'" "hl.dsp.exec_cmd('screenshot-select')")
        (mkBind "mod .. ' + L'" "hl.dsp.exec_cmd('hyprlock')")

        (mkBind "mod .. ' + Q'" "hl.dsp.window.close()")
        (mkBind "mod .. ' + F'" "hl.dsp.window.fullscreen()")
        (mkBind "mod .. ' + V'" "hl.dsp.window.float()")

        (mkBind "mod .. ' + left'" "hl.dsp.focus({ direction = 'left' })")
        (mkBind "mod .. ' + down'" "hl.dsp.focus({ direction = 'down' })")
        (mkBind "mod .. ' + up'" "hl.dsp.focus({ direction = 'up' })")
        (mkBind "mod .. ' + right'" "hl.dsp.focus({ direction = 'right'})")

        (mkBind "mod .. ' + SHIFT + left'" "hl.dsp.window.move({ direction = 'left' })")
        (mkBind "mod .. ' + SHIFT + down'" "hl.dsp.window.move({ direction = 'down' })")
        (mkBind "mod .. ' + SHIFT + up'" "hl.dsp.window.move({ direction = 'up' })")
        (mkBind "mod .. ' + SHIFT + right'" "hl.dsp.window.move({ direction = 'right'})")

        (mkBind "'XF86AudioRaiseVolume'" "hl.dsp.exec_cmd('wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+')")
        (mkBind "'XF86AudioLowerVolume'" "hl.dsp.exec_cmd('wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-')")
        (mkBind "'XF86AudioMute'" "hl.dsp.exec_cmd('wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle')")
        (mkBind "'XF86AudioMicMute'" "hl.dsp.exec_cmd('wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle')")

        (mkMouseBind "mod .. ' + mouse:272'" "hl.dsp.window.drag()")
        (mkMouseBind "mod .. ' + mouse:273'" "hl.dsp.window.resize()")

      ]
      ++ workspaceBindings
      ++ moveWindowBindings;
    };
  };
}
