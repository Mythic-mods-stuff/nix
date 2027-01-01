# ❄️ NixOS Configuration (outdated)

A modular, flake-based NixOS configuration using **Nixpkgs unstable**, **Home Manager**, **Nixvim**, **Hyprland**, and **Catppuccin**.

This repository currently configures one machine, `laptop`. It separates host-specific settings from reusable NixOS and Home Manager modules, with application configuration kept in focused files wherever practical.

The project is also a hands-on exploration of the Nix language, the NixOS module system, Home Manager, and declarative configuration.

---

## Contents

- [Overview](#overview)
- [Current host](#current-host)
- [Desktop environment](#desktop-environment)
- [Neovim](#neovim)
- [Repository layout](#repository-layout)
- [Rebuild and maintain the system](#rebuild-and-maintain-the-system)
- [Adding another host](#adding-another-host)
- [Configuration principles and safety](#configuration-principles-and-safety)
- [Useful documentation](#useful-documentation)

---

## Overview

| Component | Implementation |
|---|---|
| Operating system | NixOS |
| Package source | Nixpkgs unstable |
| Configuration entry point | Nix Flakes |
| User configuration | Home Manager, integrated into NixOS |
| Editor | Nixvim |
| Window manager / compositor | Hyprland |
| Login manager | SDDM |
| Theme | Catppuccin Mocha, Mauve accent |
| Terminal | Kitty |
| Application launcher | Rofi |
| Status bar | Waybar |
| Notifications | Mako |
| Audio | PipeWire |
| File manager | Thunar |
| Bootloader | systemd-boot |
| Firmware | UEFI |

The flake currently exposes one NixOS configuration:

```text
nixosConfigurations.laptop
```

The laptop host imports its own hardware configuration and the shared NixOS and Home Manager modules.

### Flake inputs

`flake.nix` declares these inputs:

- **nixpkgs** — `nixpkgs-unstable`
- **home-manager** — follows the main `nixpkgs` input
- **nixvim**
- **catppuccin** — follows the main `nixpkgs` input

`flake.lock` records the resolved revisions of the flake inputs. Updating the input declarations and updating the lock file are separate operations; the lock file is what makes a checkout use the recorded revisions.

---

## Current host

### `laptop`

| Setting | Configured value |
|---|---|
| Hostname | `laptop` |
| System architecture | `x86_64-linux` |
| Bootloader | systemd-boot |
| Boot mode | UEFI |
| Root filesystem | ext4 |
| Time zone | `Europe/Berlin` |
| Keyboard layout | German (`de`) |
| Default locale | `en_US.UTF-8` |
| Additional locale settings | German (`de_DE.UTF-8`) |
| Network management | NetworkManager |
| Kernel package set | `linuxPackages_latest` |
| Unfree packages | Allowed |
| Nix experimental features | `nix-command`, `flakes` |
| NixOS state version | `26.11` |
| Home Manager state version | `26.11` |

The configured normal user is `user`, with membership in the `wheel` and `networkmanager` groups.

The host-specific configuration lives in `hosts/laptop/`. In particular, `hardware-configuration.nix` contains machine-specific filesystem and hardware settings and must not be copied to another computer.

---

## Desktop environment

Hyprland is enabled by the NixOS module with UWSM and XWayland. Its user configuration is managed through Home Manager and uses the Lua configuration type.

The desktop is styled around Catppuccin Mocha with Mauve accents.

### Desktop components

| Component | Role |
|---|---|
| Hyprland | Wayland compositor and tiling window manager |
| SDDM | Graphical login manager, themed with Catppuccin |
| Kitty | Terminal emulator |
| Rofi | Application, command, and window launcher |
| Waybar | Top panel and system status |
| Mako | Desktop notifications |
| Hyprpaper | Wallpaper service |
| Hyprlock | Screen locker |
| Hypridle | Idle handling and automatic locking |
| hyprpolkitagent | Polkit authentication agent |
| Thunar | File manager |
| PipeWire | Audio server |
| pavucontrol | Graphical audio mixer |
| cliphist | Clipboard history |
| grim + slurp + satty | Screenshot selection and annotation |

The system also configures XDG desktop portals, including the GTK portal and GTK file chooser implementation.

### Appearance and fonts

The NixOS font module installs:

- Noto fonts
- Noto Color Emoji
- JetBrainsMono Nerd Font
- Font Awesome

Home Manager configures Catppuccin-related GTK, Qt/Kvantum, cursor, and Kitty theming. The Waybar, Mako, Rofi, Hyprland, and Hyprlock configurations also use the Mocha palette.

### Clipboard and screenshots

- `Super + Shift + V` opens the Rofi-based clipboard picker. Selecting an entry copies it to the clipboard; paste it in the target application separately.
- `Print` starts an area-selection screenshot workflow using `slurp`, `grim`, and `satty`.
- The screenshot helper writes images under `~/pictures/screenshots`.

### Screen locking and idle behavior

- `Super + L` launches Hyprlock.
- Hyprlock uses a blurred screenshot background, a clock, a date label, and a password input field.
- Hypridle is configured to request a lock after 300 seconds of inactivity and to turn displays off after 600 seconds.

### Hyprland keyboard shortcuts

`Super` is the configured modifier key.

| Shortcut | Action |
|---|---|
| `Super + Enter` | Open Kitty |
| `Super + Space` | Open Rofi application launcher |
| `Super + E` | Open Thunar |
| `Super + Shift + A` | Open pavucontrol |
| `Super + Shift + V` | Open clipboard history |
| `Print` | Select and capture a screenshot |
| `Super + L` | Lock the session |
| `Super + Q` | Close the focused window |
| `Super + F` | Toggle fullscreen |
| `Super + V` | Toggle floating for the focused window |
| `Super + Arrow` | Focus a window in that direction |
| `Super + Shift + Arrow` | Move the focused window in that direction |
| `Super + 1` … `Super + 9` | Switch to workspace 1–9 |
| `Super + Shift + 1` … `Super + Shift + 9` | Move the focused window to workspace 1–9 |
| `Super + Left Mouse` | Drag a window |
| `Super + Right Mouse` | Resize a window |

The multimedia keys adjust the default audio sink volume in 5% steps, mute or unmute the default sink, and mute or unmute the default microphone source.

---

## Neovim

Neovim is configured declaratively with Nixvim through Home Manager. The configuration is split by feature, with `modules/home/neovim/default.nix` importing the individual modules.

The setup is inspired by the ergonomics of distributions such as LazyVim, but it is a custom Nixvim configuration rather than LazyVim itself.

### Features

| Area | Configuration |
|---|---|
| Core editor | Line numbers, relative numbers, mouse support, two-space indentation, smart-case search |
| Leader key | Space |
| Colorscheme | Catppuccin |
| Status line | Lualine |
| Icons | nvim-web-devicons |
| File navigation | Telescope |
| File explorer | Neo-tree |
| Startup screen | Alpha |
| Completion | Blink.cmp |
| Snippets | friendly-snippets |
| Language server support | nvim-lspconfig with `nixd` configured |
| Syntax and indentation | nvim-treesitter |
| Formatting | conform.nvim with `nixfmt-rfc-style` for Nix |
| Diagnostics | Built-in diagnostic configuration and Trouble |
| Git integration | Gitsigns and Diffview |
| Keybinding helper | Which-Key |
| Command-line and message UI | Noice.nvim and nui.nvim |
| Editing helpers | nvim-autopairs, Comment.nvim, nvim-surround |
| Indentation guides | indent-blankline and mini.indentscope |

### Completion

Blink.cmp is configured with its Super-Tab keymap preset. Its completion sources are:

- LSP
- File paths
- Snippets
- Buffer text

Completion documentation is shown automatically after a short delay, and signature help is enabled.

### Language tooling

The Nix language server configured in this repository is `nixd`.

Treesitter grammars are configured for:

- Nix
- Bash
- JSON
- Lua
- Markdown
- TOML
- YAML

Conform.nvim uses `nixfmt` from `nixfmt-rfc-style` for Nix files and is configured to format on save. A manual formatting mapping is also provided.

### Diagnostics and Git

Trouble provides mappings for workspace diagnostics, current-buffer diagnostics, document symbols, LSP information, the location list, and the quickfix list.

Gitsigns shows current-line blame and signs changes in the sign column. The Git mappings include hunk preview, navigation, staging and resetting, plus Telescope pickers for status, commits, branches, and stashes. Diffview is configured for reviewing diffs.

### Which-Key and Noice

Which-Key uses the Helix-style layout, a 300 ms delay, a rounded border, and group labels for leader-key prefixes such as buffer, code, file/find, Git, search, UI, and diagnostics.

Noice.nvim is configured with the NUI dependency, command-palette and search presets, long-message splitting, a minimal route for selected routine messages, and improved Markdown rendering for LSP documentation.

### Existing Neovim mappings

Some of the mappings explicitly defined in the modules:

| Mapping | Action |
|---|---|
| `<leader>e` | Toggle Neo-tree |
| `<leader>ff` | Find files |
| `<leader>fg` | Search text in the project |
| `<leader>fb` | Find open buffers |
| `<leader>fh` | Search Neovim help |
| `<leader>F` | Format current file |
| `<leader>xx` | Toggle workspace diagnostics |
| `<leader>xX` | Toggle current-buffer diagnostics |
| `<leader>cs` | Toggle document symbols |
| `<leader>cl` | Toggle LSP information |
| `<leader>gd` | Open Git diff |
| `<leader>gD` | Compare against HEAD |
| `<leader>gq` | Close Git diff |
| `<leader>gs` | Git status |
| `<leader>gc` | Git commits |
| `<leader>gb` | Git branches |
| `<leader>gS` | Git stashes |
| `<leader>hp` | Preview Git hunk |
| `<leader>hn` / `<leader>hN` | Next / previous Git hunk |
| `<leader>hs` | Stage Git hunk |
| `<leader>hr` | Reset Git hunk |
| `<leader>hu` | Undo staging a hunk |

The LSP mappings include `gd` for definition, `gr` for references, `gi` for implementation, `gt` for type definition, `K` for hover, and `<leader>rn` for rename.

The leader key is Space, so for example `<leader>ff` is entered by pressing `Space`, then `f`, then `f`.

---

## Repository layout

```text
.
├── flake.nix
├── flake.lock
├── hosts/
│   └── laptop/
│       ├── default.nix
│       └── hardware-configuration.nix
└── modules/
    ├── nixos/
    │   ├── packages/
    │   │   └── default.nix
    │   └── desktop/
    │       ├── audio/
    │       │   └── default.nix
    │       ├── file-manager/
    │       │   └── default.nix
    │       ├── fonts/
    │       │   └── default.nix
    │       ├── hyprland/
    │       │   └── default.nix
    │       ├── login/
    │       │   └── default.nix
    │       └── portals/
    │           └── default.nix
    └── home/
        ├── hyprland/
        │   ├── default.nix
        │   ├── appearance.nix
        │   ├── audio.nix
        │   ├── clipboard.nix
        │   ├── lockscreen.nix
        │   ├── notifications.nix
        │   ├── rofi.nix
        │   ├── rofi-theme.rasi
        │   ├── screenshots.nix
        │   ├── settings.nix
        │   ├── terminal.nix
        │   ├── wallpaper.nix
        │   └── waybar.nix
        └── neovim/
            ├── default.nix
            ├── appearance.nix
            ├── completion.nix
            ├── core.nix
            ├── dashboard.nix
            ├── diagnostics.nix
            ├── editing.nix
            ├── file-explorer.nix
            ├── formatting.nix
            ├── git.nix
            ├── lsp.nix
            ├── navigation.nix
            ├── noice.nix
            ├── snippets.nix
            ├── treesitter.nix
            ├── ui.nix
            └── which-key.nix
```

### Module responsibilities

- `hosts/laptop/` contains the laptop-specific NixOS configuration and generated hardware configuration.
- `modules/nixos/` contains system-level modules, including packages, Hyprland, portals, audio, fonts, login manager, and file-manager support.
- `modules/home/` contains user-level application and desktop configuration managed by Home Manager.
- `modules/home/neovim/` is split into feature-oriented Nixvim modules.
- `modules/home/hyprland/` separates compositor settings and desktop applications into focused modules.
- Each `default.nix` acts as an import aggregator for its directory.

---

## Rebuild and maintain the system

Run commands from the repository root.

### Clone the repository

Using SSH:

```bash
git clone git@github.com:Mythic-mods-stuff/nix.git
cd nix
```

Or using HTTPS:

```bash
git clone https://github.com/Mythic-mods-stuff/nix.git
cd nix
```

### Check the flake

```bash
nix flake check
```

### Test the laptop configuration

Build the system without activating it:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

Activate it after the build succeeds:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

The name after `#` must match an entry under `nixosConfigurations` in `flake.nix`.

### Update flake inputs

Updates are manual. To update the locked inputs:

```bash
nix flake update
```

Review the lock-file changes:

```bash
git diff -- flake.lock
```

Then test the configuration before switching:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

Commit the updated `flake.lock` together with any intentional input changes.

### Commit configuration changes

A typical workflow is:

```bash
git status
git diff
sudo nixos-rebuild dry-build --flake .#laptop
sudo nixos-rebuild switch --flake .#laptop
git add .
git commit -m "Describe the configuration change"
git push
```

Review `git diff` and the staged changes before committing. Avoid adding generated files, local secrets, or unrelated changes by accident.

---

## Adding another host

The repository currently defines only `laptop`. To add another machine:

1. Create a new directory under `hosts/`, for example `hosts/desktop/`.
2. Generate a hardware configuration on that target machine. Do not copy the laptop's `hardware-configuration.nix`.
3. Create that host's `default.nix`, importing its own hardware configuration and the reusable modules it needs.
4. Add a corresponding `nixosConfigurations` entry in `flake.nix`.
5. Keep machine-specific settings—such as hostname, filesystem, boot, hardware and host-specific options—in that host's configuration.
6. Reuse shared NixOS and Home Manager modules where the machines should have the same behavior.

After adding a host named `desktop`, its rebuild target would be `.#desktop`.

---

## Configuration principles and safety

### Declarative configuration

Prefer NixOS and Home Manager options, Nixvim settings, and Nix-generated scripts over manual changes to managed configuration files whenever practical.

### Keep host-specific configuration separate

Hardware configuration is generated for a particular machine. Generate it on each target system and review its filesystem and boot settings before rebuilding.

### Preserve state versions

`system.stateVersion` and `home.stateVersion` describe compatibility baselines for an installed system and Home Manager configuration. Do not change them merely because the package channel or flake inputs have been updated.

### Review changes before switching

Use `git diff` and a dry build before activating larger changes. A successful evaluation or dry build does not replace checking that the resulting behavior is what you intended.

### Protect secrets

Do not commit passwords, private SSH keys, API tokens, recovery codes, or other secrets. This repository is a configuration repository, not a secret store. The current source snapshot does not configure a secrets-management module.

### Understand the hardware and network assumptions

The current laptop configuration enables NetworkManager. It does not configure a pure-iwd networking setup. The hardware configuration and user-group membership also reflect that current choice.

---

## Useful documentation

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [NixOS Wiki](https://wiki.nixos.org/)
- [Nix Flakes](https://wiki.nixos.org/wiki/Flakes)
- [Home Manager](https://github.com/nix-community/home-manager)
- [Nixvim](https://github.com/nix-community/nixvim)
- [Hyprland Wiki](https://wiki.hypr.land/)
- [Catppuccin](https://github.com/catppuccin/nix)
- [Noice.nvim](https://github.com/folke/noice.nvim)
- [Which-Key.nvim](https://github.com/folke/which-key.nvim)
- [Blink.cmp](https://github.com/Saghen/blink.cmp)

---

*Built with ❄️ NixOS, Nix, and a lot of experimentation.*
