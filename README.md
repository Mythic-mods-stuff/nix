# ❄️ NixOS Configuration

A personal, flake-based NixOS configuration built around **Nixpkgs unstable**, **Home Manager**, **Nixvim**, **Hyprland**, and a custom **Quickshell** setup.

The repository currently defines one machine: `laptop` (`x86_64-linux`). System-level configuration is kept under `hosts/` and `modules/nixos/`, while user applications and desktop settings are managed through Home Manager modules under `modules/home/`.

This is an evolving personal configuration and a practical exploration of the Nix language, NixOS modules, Home Manager, and declarative desktop setup. It is not a generic installer: the current host contains machine-specific hardware and filesystem settings.

---

## Contents

- [Highlights](#highlights)
- [System overview](#system-overview)
- [Flake inputs](#flake-inputs)
- [Current host: laptop](#current-host-laptop)
- [Desktop environment](#desktop-environment)
  - [Hyprland](#hyprland)
  - [Desktop applications and services](#desktop-applications-and-services)
  - [Waybar](#waybar)
  - [Quickshell](#quickshell)
  - [Appearance and fonts](#appearance-and-fonts)
  - [Clipboard and screenshots](#clipboard-and-screenshots)
  - [Locking and idle behavior](#locking-and-idle-behavior)
  - [Audio](#audio)
  - [Hyprland keybindings](#hyprland-keybindings)
- [Neovim](#neovim)
  - [Editor defaults](#editor-defaults)
  - [Plugins and capabilities](#plugins-and-capabilities)
  - [Completion, language tooling, and formatting](#completion-language-tooling-and-formatting)
  - [Neovim keybindings](#neovim-keybindings)
- [Repository structure](#repository-structure)
- [Getting started](#getting-started)
- [Rebuilding and updating](#rebuilding-and-updating)
- [Adding another host](#adding-another-host)
- [Configuration notes and caveats](#configuration-notes-and-caveats)
- [Roadmap](#roadmap)
- [Documentation](#documentation)
- [License](#license)

---

## Highlights

- **Flake-based NixOS configuration** with a committed `flake.lock`.
- **One host profile** separated from reusable system and user modules.
- **Home Manager integrated into NixOS** for the `user` account.
- **Hyprland** configured through Home Manager, with UWSM and XWayland enabled at the NixOS level.
- **Two panel implementations are present:** Waybar is enabled as a Home Manager systemd service, while a custom Quickshell bar and notification interface are also defined.
- **Nixvim-managed Neovim** with LSP, completion, Treesitter, formatting, diagnostics, Git tools, and yank history.
- **Modular layout:** desktop components and editor features are split into focused Nix files.
- **A shared desktop palette** for Hyprland, GTK overrides, and Quickshell, alongside Catppuccin styling in several other applications.

## System overview

| Area | Configured implementation |
|---|---|
| Operating system | NixOS |
| Package source | Nixpkgs `nixpkgs-unstable` |
| Configuration | Nix Flakes |
| User environment | Home Manager, integrated into NixOS |
| Editor | Neovim, configured with Nixvim |
| Window manager / compositor | Hyprland |
| Session integration | UWSM; XWayland enabled |
| Display manager | SDDM |
| Terminal | Kitty |
| Application launcher | Rofi |
| Status bar | Waybar; a separate Quickshell bar is also defined |
| Notifications | Quickshell notification implementation; Mako is configured but disabled |
| File manager | Thunar |
| Audio | PipeWire, ALSA support, PulseAudio compatibility |
| Power reporting | UPower |
| Clipboard history | cliphist |
| Screenshot workflow | grim, slurp, satty |
| Wallpaper | Hyprpaper |
| Screen locker / idle manager | Hyprlock / Hypridle |
| Theme | Mixed Catppuccin Mocha styling and a custom dark neutral palette |
| Bootloader | systemd-boot |
| Firmware mode | UEFI |

The only output in `flake.nix` is `nixosConfigurations.laptop`. There are no additional host profiles, packages, development shells, or custom flake checks defined in the current `flake.nix`.

## Flake inputs

The top-level inputs declared in `flake.nix` are:

| Input | Purpose |
|---|---|
| `nixpkgs` | NixOS package set, tracking `nixpkgs-unstable` |
| `home-manager` | Declarative per-user configuration, following the main `nixpkgs` input |
| `nixvim` | Declarative Neovim module |
| `catppuccin` | Catppuccin theme modules, following the main `nixpkgs` input |

`flake.lock` records the resolved revisions, including transitive inputs. The input declarations describe where dependencies come from; the lock file records the exact revisions used by a checkout. Keep intentional lock-file changes under version control.

---

## Current host: `laptop`

The host definition lives in `hosts/laptop/`.

| Setting | Configured value |
|---|---|
| Hostname | `laptop` |
| System architecture | `x86_64-linux` |
| Bootloader | systemd-boot |
| Boot mode | UEFI |
| Root filesystem | ext4 |
| EFI filesystem | FAT (mounted at `/boot`) |
| Swap | No swap devices are declared |
| Time zone | `Europe/Berlin` |
| XKB layout | German (`de`) |
| Console keymap | German (`de`) |
| Default locale | `en_US.UTF-8` |
| Additional locale settings | German (`de_DE.UTF-8`) |
| Networking | NetworkManager |
| Kernel package set | `linuxPackages_latest` |
| CPU configuration | Intel microcode update support |
| Unfree packages | Allowed |
| Nix experimental features | `nix-command`, `flakes` |
| NixOS state version | `26.11` |
| Home Manager state version | `26.11` |

Home Manager is integrated into the NixOS configuration and applied to the account named `user`. That account is configured as a normal user and belongs to the `wheel` and `networkmanager` groups.

The host imports its generated hardware configuration, the shared NixOS modules, the Catppuccin NixOS module, and the Home Manager NixOS module. The Home Manager user imports Nixvim, Catppuccin, and the repository's Neovim, Hyprland, and Quickshell modules.

The system package module declares `neovim`, `git`, `tokei`, `ripgrep`, and `librewolf` as system-wide packages.

### Hardware configuration warning

`hosts/laptop/hardware-configuration.nix` is specific to the machine for which it was generated. It contains filesystem identifiers, boot-device details, and hardware module settings. **Do not copy this file unchanged to another computer.** Generate a new hardware configuration on each target machine and review its filesystem and boot settings before rebuilding.

---

## Desktop environment

### Hyprland

Hyprland is enabled in the NixOS system module with:

- UWSM integration.
- XWayland support.
- Polkit enabled.
- A PAM configuration entry for Hyprlock.

The Home Manager configuration enables Hyprland and uses its Lua configuration type. It sets the compositor package and portal package to `null`, and disables Home Manager's Hyprland systemd integration; the system-level Hyprland module is responsible for enabling the compositor.

The window layout uses `dwindle`, preserves splits, and disables the Hyprland logo and splash screen. The shared palette controls gaps, borders, rounding, opacity, and blur.

### Desktop applications and services

| Component | Role and configuration |
|---|---|
| SDDM | Graphical login manager, using the KDE package and Catppuccin SDDM theming |
| Kitty | Terminal emulator; Iosevka Term Slab Nerd Font, 11 px, 8 px window padding |
| Rofi | Application (`drun`), command (`run`), and window launcher; fuzzy matching and icons enabled |
| Waybar | Top panel with workspaces, focused window title, network, volume, battery, clock, and tray |
| Quickshell | Custom QML shell with workspace, clock, status, and notification components |
| Thunar | File manager |
| GVFS | Virtual filesystem support for Thunar |
| Tumbler | Thumbnail service for Thunar |
| Xfconf | Thunar configuration support |
| Hyprpaper | Wallpaper service using the NixOS artwork Catppuccin Mocha wallpaper |
| Hyprlock | Screen locker |
| Hypridle | Idle handling, locking, and display power management |
| hyprpolkitagent | Polkit authentication agent |
| UPower | Power and battery information service |
| cliphist | Clipboard history, with image support enabled |
| grim + slurp + satty | Select, capture, annotate, save, and copy screenshots |
| pavucontrol | Graphical audio mixer |
| libnotify | Notification command-line utilities |

The NixOS portal module adds `xdg-desktop-portal-gtk` and configures Hyprland to use the Hyprland and GTK portals, with GTK selected for the file chooser.

### Waybar

Waybar is configured in `modules/home/hyprland/waybar.nix`.

- Runs as a top panel with a configured height of 36 px.
- Left: Hyprland workspaces.
- Center: focused window title.
- Right: network, PulseAudio volume, battery, clock, and system tray.
- Battery warning state begins at 30%; critical state begins at 15%.
- The clock displays the abbreviated weekday, date, and time.

Home Manager's Waybar systemd integration is enabled.

### Quickshell

The Quickshell configuration lives in `modules/home/quickshell/` and is assembled from Nix-generated QML components. The configured shell is named `void`.

**Bar and status components**

- Creates a panel for each detected screen.
- Shows clickable indicators for the active and occupied Hyprland workspaces on that monitor.
- Displays a centered clock on the focused monitor.
- Shows Wi-Fi connection state, audio state and volume, battery state when a laptop battery is present, and a Bluetooth indicator when Bluetooth devices are exposed by Quickshell.
- Expands additional connection, volume, and battery information on hover.
- Shows a notification indicator when notification history exists or Do Not Disturb is enabled.

**Notifications**

- Uses Quickshell's `NotificationServer`.
- Displays notification popups.
- Provides a notification-history panel.
- Supports a Do Not Disturb toggle. Enabling it dismisses currently tracked notifications and prevents new notifications from being tracked for display.
- Keeps up to 50 history entries in the in-memory QML list.
- Provides a Clear All action.

The notification history is held in the running shell's `ListModel`; the configuration does not define persistent notification-history storage.

**Important startup detail:** `programs.quickshell.activeConfig` is set to `void`, but `programs.quickshell.systemd.enable` is `false`. The Hyprland settings in this repository do not contain a Quickshell startup command either. Therefore, this repository defines the Quickshell configuration but does **not** wire it to a Home Manager systemd autostart service or an explicit Hyprland autostart binding. Waybar, by contrast, has its systemd integration enabled.

### Appearance and fonts

The repository uses more than one visual palette:

- `modules/home/theme/palette.nix` defines the shared neutral palette used by Hyprland settings, GTK CSS overrides, and Quickshell.
- Catppuccin Mocha with Mauve accents is enabled for SDDM and Neovim.
- Rofi, Waybar, and Hyprlock contain Catppuccin-like color values directly in their configuration.
- GTK uses Adwaita-dark with custom CSS overrides; the icon theme and cursor are Adwaita.
- Qt uses the GTK platform theme.

The shared palette is:

| Token | Value |
|---|---|
| Background | `#050505` |
| Panel | `#0B0B0B` |
| Elevated surface | `#141414` |
| Border | `#3A3A3A` |
| Primary text | `#EEEEEE` |
| Secondary text | `#858585` |

Other shared appearance values include 4 px inner gaps, 7.5 px outer gaps, 1 px window borders, 3 px window rounding, enabled blur (size 8, 2 passes), and panel opacity of 0.82.

The NixOS font module installs:

- Noto fonts.
- Noto Color Emoji.
- Iosevka Term Slab Nerd Font.
- Font Awesome.

Iosevka Term Slab Nerd Font is the configured monospace default and is also used by Kitty, GTK, and Quickshell.

### Clipboard and screenshots

**Clipboard history**

- `cliphist` is enabled with image support.
- `Super + Shift + V` launches the `cliphist-picker` script.
- The script presents clipboard entries through Rofi. Selecting an entry decodes it and copies it with `wl-copy`; paste it into the target application separately.

**Screenshots**

- `Print` launches `screenshot-select`.
- `slurp` selects the capture region.
- `grim` captures the selected area.
- `satty` opens the capture for annotation.
- The output is saved under `~/pictures/screenshots/` using a timestamped filename.
- The screenshot helper also configures Satty to copy the output through `wl-copy`.

### Locking and idle behavior

Hyprlock is configured with a screenshot background, blur, a large clock, a date label, and a password input field.

Hypridle is configured to:

- Request a session lock after **300 seconds** of inactivity.
- Turn displays off after **600 seconds** of inactivity.
- Re-enable displays when activity resumes.
- Request a lock before system sleep.

`Super + L` requests a session lock.

### Audio

The NixOS audio module enables PipeWire, ALSA support (including 32-bit ALSA), PulseAudio compatibility, and RTKit. `pavucontrol` is available as a graphical mixer.

The multimedia keys control the default PipeWire audio sink:

- Volume up/down in 5% steps.
- Mute/unmute the default sink.
- Mute/unmute the default microphone source.

### Hyprland keybindings

`Super` is the configured modifier.

| Shortcut | Action |
|---|---|
| `Super + Enter` | Open Kitty |
| `Super + Shift + Enter` | Open LibreWolf |
| `Super + Space` | Open the Rofi application launcher |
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
| Volume keys | Adjust the default audio sink |
| Audio mute key | Toggle default sink mute |
| Microphone mute key | Toggle default microphone source mute |

---

## Neovim

Neovim is configured declaratively with Nixvim through Home Manager. The setup is a custom configuration inspired by the ergonomics of distributions such as LazyVim; it is **not** LazyVim itself.

The entry point is `modules/home/neovim/default.nix`, which imports feature-focused modules.

### Editor defaults

| Setting | Value |
|---|---|
| Default editor | Enabled |
| `vi` / `vim` aliases | Enabled |
| Leader key | Space |
| Line numbers | Absolute and relative |
| Mouse | Enabled |
| True color | Enabled |
| Sign column | Always shown |
| Indentation | 2 spaces; expand tabs |
| Search | Case-insensitive with smart-case |
| Update time | 250 ms |
| Clipboard | `wl-copy` provider; unnamed-plus register |

### Plugins and capabilities

| Area | Plugin / implementation |
|---|---|
| Colorscheme | Catppuccin |
| Status line | Lualine |
| Icons | nvim-web-devicons |
| File search and navigation | Telescope |
| File explorer | Neo-tree |
| Startup screen | Alpha |
| Completion | Blink.cmp |
| Snippets | friendly-snippets |
| Language server protocol | Nixvim LSP support with `nixd` |
| Syntax highlighting and indentation | nvim-treesitter |
| Formatting | conform.nvim |
| Diagnostics UI | Built-in Neovim diagnostics and Trouble |
| Git signs and hunk actions | Gitsigns |
| Diff review | Diffview |
| Keybinding discovery | Which-Key |
| Command line and message UI | Noice.nvim and nui.nvim |
| Yank history | Yanky with Telescope integration |
| Editing helpers | nvim-autopairs, Comment.nvim, nvim-surround |
| Indentation guides | indent-blankline and mini.indentscope |

### Completion, language tooling, and formatting

**Completion**

Blink.cmp uses its Super-Tab keymap preset. Its configured sources are:

- LSP.
- File paths.
- Snippets.
- Buffer text.

Completion documentation opens automatically after a 300 ms delay, and signature help is enabled.

**Language server and syntax support**

- `nixd` is the configured language server.
- Treesitter highlighting and indentation are enabled.
- Configured Treesitter grammars: Nix, Bash, JSON, Lua, Markdown, TOML, and YAML.

**Formatting**

- `nixfmt` from `nixfmt-rfc-style` is configured for Nix files through conform.nvim.
- Format-on-save is enabled with a 3000 ms timeout.
- conform.nvim is configured not to use LSP formatting.
- `<leader>F` invokes the configured Conform formatter.
- `<leader>f` is also mapped to the LSP buffer-format action.

**Diagnostics**

Built-in diagnostics show virtual text, signs, and underlines; diagnostics are not updated while typing in insert mode and are sorted by severity. Trouble provides workspace diagnostics, current-buffer diagnostics, document symbols, LSP information, the location list, and the quickfix list.

**Git integration**

Gitsigns displays signs for added, changed, deleted, and untracked lines, and enables current-line blame. Its mappings support hunk preview, navigation, staging, resetting, and undoing a staged hunk. Telescope provides Git status, commit, branch, and stash pickers. Diffview is used for reviewing diffs.

**Yank history**

Yanky is configured with a 100-entry ring stored through ShaDa, synchronization with numbered registers and the system clipboard, and highlighting after yanks and puts. Telescope integration exposes the yank history.

### Neovim keybindings

The leader key is Space. For example, `<leader>ff` means press Space, then `f`, then `f`.

**Files and search**

| Mapping | Action |
|---|---|
| `<leader>e` | Toggle Neo-tree |
| `<leader>ff` | Find files |
| `<leader>fg` | Search text in the project |
| `<leader>fb` | Find open buffers |
| `<leader>fh` | Search Neovim help |

**Formatting and LSP**

| Mapping | Action |
|---|---|
| `<leader>F` | Format current file with conform.nvim |
| `<leader>f` | Format current buffer through the LSP action |
| `gd` | Go to definition |
| `gr` | Find references |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `K` | Show hover documentation |
| `<leader>rn` | Rename symbol |

**Diagnostics and symbols**

| Mapping | Action |
|---|---|
| `<leader>xx` | Toggle workspace diagnostics |
| `<leader>xX` | Toggle current-buffer diagnostics |
| `<leader>cs` | Toggle document symbols |
| `<leader>cl` | Toggle LSP information |
| `<leader>xL` | Toggle location list |
| `<leader>xQ` | Toggle quickfix list |

**Git**

| Mapping | Action |
|---|---|
| `<leader>gd` | Open Git diff |
| `<leader>gD` | Compare against HEAD |
| `<leader>gq` | Close Git diff |
| `<leader>gs` | Open Git status picker |
| `<leader>gc` | Open Git commits picker |
| `<leader>gb` | Open Git branches picker |
| `<leader>gS` | Open Git stashes picker |
| `<leader>hp` | Preview Git hunk |
| `<leader>hn` / `<leader>hN` | Next / previous Git hunk |
| `<leader>hs` | Stage Git hunk |
| `<leader>hr` | Reset Git hunk |
| `<leader>hu` | Undo staging a hunk |

**Yanky**

| Mapping | Action |
|---|---|
| `y` | Yank through Yanky |
| `p` | Put after the cursor |
| `P` | Put before the cursor |
| `gp` | Put after the cursor and move the cursor |
| `gP` | Put before the cursor and move the cursor |
| `<C-p>` | Previous yank-history entry |
| `<C-n>` | Next yank-history entry |
| `<leader>p` | Open yank history in Telescope |

Which-Key is configured with the Helix-style preset, a 300 ms delay, rounded borders, and named leader-key groups.

---

## Repository structure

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
    │   ├── desktop/
    │   │   ├── audio/
    │   │   │   └── default.nix
    │   │   ├── file-manager/
    │   │   │   └── default.nix
    │   │   ├── fonts/
    │   │   │   └── default.nix
    │   │   ├── hyprland/
    │   │   │   └── default.nix
    │   │   ├── login/
    │   │   │   └── default.nix
    │   │   └── portals/
    │   │       └── default.nix
    │   └── services/
    │       └── upower/
    │           └── default.nix
    └── home/
        ├── theme/
        │   └── palette.nix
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
        ├── neovim/
        │   ├── default.nix
        │   ├── appearance.nix
        │   ├── completion.nix
        │   ├── core.nix
        │   ├── dashboard.nix
        │   ├── diagnostics.nix
        │   ├── editing.nix
        │   ├── file-explorer.nix
        │   ├── formatting.nix
        │   ├── git.nix
        │   ├── lsp.nix
        │   ├── navigation.nix
        │   ├── noice.nix
        │   ├── snippets.nix
        │   ├── treesitter.nix
        │   ├── ui.nix
        │   ├── which-key.nix
        │   └── yanky.nix
        └── quickshell/
            ├── default.nix
            └── components/
                ├── bar.nix
                ├── notifications.nix
                └── status.nix
```

### Module responsibilities

- `flake.nix` declares inputs and exposes `nixosConfigurations.laptop`.
- `hosts/laptop/` contains the host-specific NixOS entry point and generated hardware configuration.
- `modules/nixos/` contains system-wide packages, desktop services, fonts, portals, login manager, and hardware-related services.
- `modules/home/` contains user-level application and desktop configuration managed through Home Manager.
- `modules/home/hyprland/` separates compositor settings and desktop utilities into individual modules.
- `modules/home/neovim/` separates Nixvim configuration by editor feature.
- `modules/home/quickshell/` builds the custom Quickshell QML shell from smaller components.
- `modules/home/theme/palette.nix` is the shared palette consumed by multiple desktop modules.
- Directory-level `default.nix` files aggregate imports for their modules.

---

## Getting started

### Requirements

- A NixOS installation.
- Nix with `nix-command` and `flakes` enabled.
- Git.
- A machine compatible with the host definition, or the willingness to adapt the host and hardware settings before building.

The configuration enables `nix-command` and `flakes` in `hosts/laptop/default.nix`. On an existing system where flakes are not enabled yet, pass the experimental-feature flags to the initial Nix commands or enable them in that system's Nix configuration first.

### Clone the repository

Using HTTPS:

```bash
git clone https://github.com/Mythic-mods-stuff/nix.git
cd nix
```

Or using SSH:

```bash
git clone git@github.com:Mythic-mods-stuff/nix.git
cd nix
```

### Before applying the configuration

This repository is tailored to the `laptop` host. Before using it on a different machine:

1. Inspect `hosts/laptop/default.nix`.
2. Generate a hardware configuration for the target machine; do not reuse the checked-in laptop hardware file.
3. Review the filesystem, bootloader, kernel, CPU, locale, keyboard, and networking settings.
4. Confirm the configured Home Manager username (`user`) matches the account you intend to configure.
5. Review the unfree-package setting and all imported modules.
6. Build the target configuration before activating it.

Do not apply a personal hardware configuration blindly to another computer.

### Evaluate the flake

```bash
nix flake check
```

If flakes are not yet enabled in the current Nix configuration:

```bash
nix --extra-experimental-features "nix-command flakes" flake check
```

### Build without activating

From the repository root:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

A dry build evaluates and builds the configuration without switching the running system to it. Review evaluation or build errors before proceeding.

### Activate the configuration

Only after checking that the host and hardware settings are correct and the dry build succeeds:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

The name after `#` must match an entry under `nixosConfigurations` in `flake.nix`.

---

## Rebuilding and updating

Run these commands from the repository root.

### Rebuild after changing configuration

```bash
git status
git diff
sudo nixos-rebuild dry-build --flake .#laptop
```

After reviewing the build and the changes, activate them:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

### Update flake inputs

Update the locked dependencies:

```bash
nix flake update
```

Review the lock-file changes:

```bash
git diff -- flake.lock
```

Then rebuild before activating the updated inputs:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

Nixpkgs tracks the unstable branch, so updates can introduce package changes or incompatibilities. Updating the lock file and changing the input declarations are separate operations; commit the lock file whenever an intentional update is made.

### Commit changes

A typical review-and-commit workflow is:

```bash
git status
git diff
sudo nixos-rebuild dry-build --flake .#laptop
sudo nixos-rebuild switch --flake .#laptop
git add <files-you-reviewed>
git diff --cached
git commit -m "Describe the configuration change"
git push
```

Stage only the files you intend to commit. Do not accidentally add generated files, local secrets, or unrelated machine-specific changes.

---

## Adding another host

The repository currently defines only `laptop`. To add a second machine, for example `desktop`:

1. Create `hosts/desktop/`.
2. Generate a fresh hardware configuration on the target machine.
3. Create `hosts/desktop/default.nix` with that machine's settings and hardware import.
4. Reuse shared modules from `modules/nixos/` and `modules/home/` where appropriate.
5. Add a `nixosConfigurations.desktop` output in `flake.nix`.
6. Keep hostname, filesystems, boot settings, CPU options, and other hardware-specific values in the new host directory.
7. Build and verify `.#desktop` before activating it.

The laptop hardware file must not be copied to the new host. Keep each machine's `system.stateVersion` and Home Manager `home.stateVersion` appropriate to the system's original installation; do not change state versions merely to follow a newer Nixpkgs revision.

---

## Configuration notes and caveats

These points describe the current source, including a few details that are easy to miss when reading only the high-level module names.

1. **Quickshell is configured but not wired to autostart here.** Its active config is named `void`, but Home Manager's Quickshell systemd integration is disabled and the Hyprland settings do not start it explicitly. Waybar's systemd integration is enabled.
2. **Mako is disabled.** `modules/home/hyprland/notifications.nix` contains Mako settings, but `services.mako.enable` is `false`. The custom notification server is implemented in Quickshell.
3. **The theme is mixed rather than globally uniform.** Hyprland, GTK overrides, and Quickshell use the shared dark neutral palette. Catppuccin styling is also enabled or hard-coded for SDDM, Neovim, Rofi, Waybar, and Hyprlock.
4. **There is a font-package mismatch.** The system font module installs Iosevka Term Slab Nerd Font, Noto, emoji, and Font Awesome. SDDM and parts of the Hyprlock configuration refer to `JetBrainsMono Nerd Font`, which is not included in that font package list.
5. **Two Hyprlock settings appear to contain a spelling error.** The date label and input-field settings use `postion` rather than `position`; their intended offsets may therefore not be applied.
6. **Hardware settings are machine-specific.** The checked-in `hardware-configuration.nix` describes the laptop's hardware and filesystems; create a new one for every additional host.
7. **Unfree packages are allowed.** This is set in the laptop host configuration; review the setting before reusing the profile.
8. **No secrets-management module is configured.** Keep passwords, private keys, API tokens, recovery codes, and other secrets out of the repository.

The notes above document the checked-in configuration; they are not a guarantee that every component is started or behaves identically on every machine.

## Roadmap

The checked-in README and configuration snapshot do not define a formal roadmap or list specific future milestones. No future features have been presented here as committed plans.

The documented multi-host procedure is an extension guide, not evidence that additional host profiles already exist. For new planned work, use the repository's issue tracker or update this section once a plan has actually been chosen.

## Documentation

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [NixOS Wiki](https://wiki.nixos.org/)
- [Nix Flakes](https://wiki.nixos.org/wiki/Flakes)
- [Home Manager](https://github.com/nix-community/home-manager)
- [Nixvim](https://github.com/nix-community/nixvim)
- [Hyprland Wiki](https://wiki.hypr.land/)
- [Quickshell Documentation](https://quickshell.org/)
- [Catppuccin for Nix](https://github.com/catppuccin/nix)
- [Waybar](https://github.com/Alexays/Waybar)
- [Rofi](https://github.com/davatorium/rofi)
- [Neovim](https://neovim.io/)
- [Blink.cmp](https://github.com/Saghen/blink.cmp)
- [Noice.nvim](https://github.com/folke/noice.nvim)
- [Which-Key.nvim](https://github.com/folke/which-key.nvim)
- [Yanky.nvim](https://github.com/gbprod/yanky.nvim)

## License

No `LICENSE` file is included in the repository snapshot inspected for this README. Unless a license is added to the repository, reuse and redistribution terms are not explicitly specified.

---

*Built with ❄️ NixOS, Nix, and a lot of experimentation.*
