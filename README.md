# ❄️ NixOS Configuration

A modular, declarative NixOS configuration built with **Nix Flakes**, **Home Manager** and **Nixvim**.

The goal of this project is to maintain multiple machines from one repository, keep configuration reproducible, and manage as much of the system as possible declaratively through Nix.

This is a personal, continuously evolving configuration. It is also a learning project for exploring the Nix language and the NixOS module system.

---

## ✨ Features

| Component | Description |
|---|---|
| Nix Flakes | Reproducible configuration and pinned dependencies |
| Nixpkgs unstable | Up-to-date packages |
| Home Manager | Declarative user-level configuration |
| Nixvim | Fully declarative Neovim environment |
| Hyprland | Wayland compositor and tiling window manager |
| Git | Version-controlled configuration |
| Modular architecture | Separate, reusable modules for applications and system components |

### Neovim

The Neovim configuration is managed entirely through Nixvim and is split into feature-oriented modules.

Current features include:

- Catppuccin theme and Lualine
- Telescope and Which-key
- Neo-tree file explorer and Alpha dashboard
- Blink.cmp completion
- LSP support with nixd
- Treesitter syntax highlighting
- nixfmt formatting through Conform
- Diagnostics and Trouble
- Gitsigns and Diffview
- Automatic pairs, commenting and surround editing
- Indentation guides and mini.indentscope

### Desktop environment

Hyprland is installed through the NixOS module and configured through Home Manager.

The desktop is being developed around a Catppuccin Mocha aesthetic, with separate modules for its applications and utilities.

---

## 📁 Repository structure

```text
.
├── flake.nix
├── flake.lock
│
├── hosts/
│   └── laptop/
│       ├── default.nix
│       └── hardware-configuration.nix
│
└── modules/
    ├── nixos/
    │   ├── packages/
    │   │   └── default.nix
    │   └── desktop/
    │       └── hyprland/
    │           └── default.nix
    │
    └── home/
        ├── neovim/
        │   ├── default.nix
        │   ├── core.nix
        │   ├── appearance.nix
        │   ├── navigation.nix
        │   ├── file-explorer.nix
        │   ├── dashboard.nix
        │   ├── completion.nix
        │   ├── lsp.nix
        │   ├── treesitter.nix
        │   ├── formatting.nix
        │   ├── diagnostics.nix
        │   ├── snippets.nix
        │   ├── git.nix
        │   ├── editing.nix
        │   └── ui.nix
        │
        └── hyprland/
            ├── default.nix
            ├── settings.nix
            └── terminal.nix
```

The structure follows a separation between system-wide configuration and user-level configuration.

- `hosts/` contains individual machine configurations.
- `modules/nixos/` contains system-level modules.
- `modules/home/` contains Home Manager application and user configuration.
- `flake.nix` defines the inputs and system configurations.
- `flake.lock` records the exact revisions of flake inputs.

Application modules are designed to be independently importable wherever practical.

---

## 🖥️ Hosts

### Laptop

| Property | Configuration |
|---|---|
| Hostname | `laptop` |
| OS | NixOS |
| Architecture | x86_64-linux |
| Bootloader | systemd-boot |
| Firmware | UEFI |
| Filesystem | ext4 |
| Desktop | Hyprland |
| User configuration | Home Manager |

The laptop is currently the primary development machine.

### Future hosts

The repository is designed to accommodate additional machines, including a desktop.

Each machine will receive its own host directory and hardware configuration while sharing reusable modules where appropriate.

---

## 🚀 Rebuilding

Clone the repository:

```bash
git clone git@github.com:Mythic-mods-stuff/nix.git
cd nix
```

Test a configuration before activating it:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

Apply the configuration:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

The host name after `#` must match an entry in `nixosConfigurations` in `flake.nix`.

---

## 🔄 Updating dependencies

Flake inputs are pinned through `flake.lock`.

To update them manually:

```bash
nix flake update
```

Review the resulting changes:

```bash
git diff -- flake.lock
```

Then test the configuration before activating it:

```bash
sudo nixos-rebuild dry-build --flake .#laptop
```

Updates are intentionally performed manually rather than automatically.

---

## 🧩 Design principles

**Declarative first**

Prefer Nix expressions over imperative configuration whenever practical.

**Modularity**

Applications and system components should have their own focused modules rather than accumulating everything in a single configuration file.

**Host separation**

Hardware-specific settings belong to individual hosts. Shared functionality belongs in reusable modules.

**Reproducibility**

Flakes and the lock file provide a consistent record of the dependencies used by the configuration.

**Maintainability**

Keep modules understandable, independently importable and easy to extend.

---

## ⚠️ Important notes

This repository is tailored to its own machines and is not a universal NixOS installation configuration.

In particular:

- Do not reuse `hardware-configuration.nix` from another machine. Generate it for the target system.
- Review hostnames, usernames, filesystem settings and hardware-specific options before adapting this configuration.
- Do not commit passwords, private keys, API tokens or other secrets.
- Preserve existing `system.stateVersion` values when maintaining an installed system.

---

## 📚 Useful resources

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [NixOS Wiki](https://wiki.nixos.org/)
- [Nix Flakes](https://wiki.nixos.org/wiki/Flakes)
- [Home Manager](https://github.com/nix-community/home-manager)
- [Nixvim](https://github.com/nix-community/nixvim)
- [Hyprland Wiki](https://wiki.hypr.land/)

---

*Built with ❄️ NixOS and a lot of experimentation.*


