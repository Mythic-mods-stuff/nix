{ ... }:
{
  programs.kitty = {
    enable = true;

    settings = {
      remember_window_size = false;

      enable_audio_bell = false;
      confirm_os_window_close = 0;
      window_padding_width = 8;

      font_family = "Iosevka Term Slab Nerd Font";
      font_size = 11;
    };
  };
}
