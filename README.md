# ❄️ NixOS - my desktop modular configuration

Modular NixOS and Home Manager configuration repository, using Flakes for reproducibility.

## 📂 System Module Structure

A modular option-based architecture (`lib.mkEnableOption`), allowing to toggle between components.

```text
.
├── hosts
│   ├── laptop
│   |   ├── configuration.nix
│   |   ├── hardware-configuration.nix
│   |   └── home.nix
│   └── desktop
│       ├── configuration.nix
│       ├── hardware-configuration.nix
│       └── home.nix
├── dotfiles
│   └── my_bashrc
├── flake.lock
├── flake.nix
└── modules
    ├── system
    │   ├── default.nix
    │   ├── gnome.nix
    │   ├── hyprland.nix
    │   ├── nvidia.nix
    │   ├── pipewire.nix
    │   └── zram.nix
    └── user
        ├── bash.nix
        ├── default.nix
        ├── development.nix
        ├── flatpak.nix
        ├── git.nix
        ├── tilix.nix
        └── vim.nix

```

## 🛠️ How to Use

### Checking for syntax errors

```bash
nix flake check -v

```

### Testing changes (without saving to bootloader)

```bash
# Use appropriate Nix hostname (desktop or laptop)
# Using desktop in this example
sudo nixos-rebuild test --flake .#desktop

```

### Applying and saving to bootloader

```bash
sudo nixos-rebuild switch --flake .#desktop

```

### Updating the system (Flake inputs)

```bash
nix flake update
sudo nixos-rebuild switch --flake .#desktop

```

