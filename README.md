# nixos-config

A NixOS and Home Manager configuration using flakes (NixOS 26.11), with a niri desktop themed in Tokyo Night.

## Layout

```text
.
├── flake.nix
├── hosts/
│   ├── common/            # base system shared by every host
│   ├── laptop/
│   ├── desktop/
│   ├── nvidia/            # machine with an NVIDIA GPU
│   └── vm/
├── modules/nixos/
│   ├── desktop.nix        # niri, audio, fonts; also pulls in home/desktop.nix
│   └── nvidia.nix
└── home/
    ├── default.nix        # portable core, used by every target
    ├── shell.nix  nvim.nix  yazi.nix  btop.nix  rmpc.nix
    ├── cli.nix
    ├── desktop.nix        # waybar, mako, fuzzel, alacritty, theming
    ├── viewers.nix        # imv, zathura, mpv
    ├── recorder.nix       # screenrec script
    ├── firefox.nix        # browser, extensions, theme
    └── niri/              # config.kdl, wallpaper.png
```

A host gets a GUI by importing `modules/nixos/desktop.nix`. Without it, the host is headless.

## Install on a new machine

```bash
nix-shell -p git
git clone https://github.com/mikiwiwastaken/nixos-config.git && cd nixos-config

# Always generate this on the target machine
nixos-generate-config --show-hardware-config > hosts/<host>/hardware-configuration.nix
git add hosts/<host>

sudo NIX_CONFIG="experimental-features = nix-command flakes" \
  nixos-rebuild boot --flake .#<host>
sudo reboot
```

Before the first build, check:

- `username` in `flake.nix` matches your account.
- The boot loader in `hosts/<host>/default.nix` matches the firmware (systemd-boot needs UEFI).
- `system.stateVersion` keeps the value of the original install.

GUI hosts start the desktop from the TTY with `niri-session`.

## Daily use

```bash
git add .                                   # flakes ignore untracked files
sudo nixos-rebuild switch --flake .#<host>
nix flake update                            # update inputs
nix fmt                                     # format Nix files
sudo nixos-rebuild switch --rollback        # undo the last switch
```

## Home Manager only (non-NixOS)

Targets: `x86_64-linux`, `aarch64-linux`, `aarch64-darwin`. Requires Nix with flakes enabled. Only the portable core is applied.

```bash
nix run home-manager/release-26.11 -- switch --flake .#<username>@x86_64-linux
```

## Add a host

1. Add an entry to `hosts` in `flake.nix`.
2. Create `hosts/<name>/default.nix` and generate its hardware configuration.

## Keybindings

`Mod` is the Super key. Press `Mod+Shift+/` to show this list on screen.

| Keys                                    | Action                                   |
| --------------------------------------- | ---------------------------------------- |
| `Mod+Enter`                             | Terminal (Alacritty)                     |
| `Mod+D`                                 | Launcher (fuzzel)                        |
| `Mod+Q`                                 | Close window                             |
| `Mod+Left` / `Mod+Right`                | Focus column left or right               |
| `Mod+Ctrl+Left` / `Mod+Ctrl+Right`      | Move column left or right                |
| `Mod+PageUp` / `Mod+PageDown`           | Switch workspace up or down              |
| `Mod+Ctrl+PageUp` / `Mod+Ctrl+PageDown` | Move column to workspace up or down      |
| `Mod+R`                                 | Cycle preset column widths               |
| `Mod+F`                                 | Maximize column                          |
| `Mod+[` / `Mod+]`                       | Consume or expel window left or right    |
| `Mod+Space`                             | Toggle window floating                   |
| `Mod+Shift+Space`                       | Switch focus between floating and tiling |
| `Mod+O`                                 | Overview                                 |
| `PrtSc`                                 | Screenshot                               |
| `Mod+V`                                 | Clipboard history                        |
| `Mod+Shift+E`                           | Power menu                               |
| `Mod+Alt+L`                             | Lock screen                              |
| `Mod+Alt+R`                             | Start or stop screen recording           |
| `Mod+Shift+Alt+R`                       | Start or stop region recording           |
| `Ctrl+Alt+Delete`                       | Exit niri                                |
