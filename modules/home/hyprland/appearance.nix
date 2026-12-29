{ pkgs, ... }:
let
  theme = import ../theme/palette.nix;
in
{
  gtk = {
    enable = true;
    colorScheme = "dark";

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    font = {
      name = "Iosevka Term Slab Nerd Font";
      size = 10;
    };

    gtk3 = {
      extraCss = ''
        @define-color theme_bg_color ${theme.colors.background};
        @define-color theme_fg_color ${theme.colors.primary};

        @define-color theme_base_color #080808;
        @define-color theme_text_color ${theme.colors.primary};

        @define-color theme_selected_bg_color ${theme.colors.primary};
        @define-color theme_selected_fg_color ${theme.colors.background};

        @define-color borders ${theme.colors.border};
        @define-color insensitive_bg_color ${theme.colors.panel};
        @define-color insensitive_fg_color ${theme.colors.secondary};

        window {
         background-color: @theme_bg_color;
          color: @theme_fg_color;
        }

        headbar,
        .titlebar {
          background-color: ${theme.colors.panel};
          background-image: none;
          color: ${theme.colors.primary};
          border-bottom: 1px solid ${theme.colors.border};
          box-shadow: none;
        }

        button {
          background-color: ${theme.colors.elevated};
          background-image: none;
          color: ${theme.colors.primary};
          border: 1px solid ${theme.colors.border};
          border-radius: 3px;
        }

        button:hover {
          background-color: #202020;
        }

        button:checked,
        button:active {
          background-color: ${theme.colors.primary};
          color: ${theme.colors.background};
        }

        entry {
          background-color: ${theme.colors.panel};
          color: ${theme.colors.primary};
          border-color: ${theme.colors.border};
        }
      '';
    };

    gtk4 = {
      colorScheme = "dark";

      extraCss = ''
        window {
          --window-bg-color: ${theme.colors.background};
          --window-fg-color. ${theme.colors.primary};

          --view-bg-color: #080808;
          --view-fg-color: ${theme.colors.primary};

          --headbar-bg-color: ${theme.colors.panel};
          --headbar-fg-color: ${theme.colors.primary};

          --sidebar-bg-color: ${theme.colors.panel};
          --sidebar-fg-color: ${theme.colors.primary};

          --card-bg-color: ${theme.colors.elevated};
          --card-fg-color: ${theme.colors.primary};

          --popover-bg-color: #101010;
          --popover-fg-color: ${theme.colors.primary};

          --dialog-bg-color: ${theme.colors.panel};
          --dialog-fg-color: ${theme.colors.primary};

          --accent-bg-color: ${theme.colors.primary};
          --accent-fg-color: ${theme.colors.background};
          --accent-color: ${theme.colors.primary};
        }
      '';
    };
  };

  home.pointerCursor = {
    enable = true;

    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;

    gtk.enable = true;
    x11.enable = true;

    size = 24;
  };

  qt = {
    enable = true;

    platformTheme.name = "gtk";
  };
}
