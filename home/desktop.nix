{ pkgs, ... }:
{
  imports = [
    ./firefox.nix
    ./viewers.nix
    ./recorder.nix
  ];

  home.packages = with pkgs; [
    wl-clipboard
    swaybg
    libnotify

    (writeShellApplication {
      name = "osd";
      runtimeInputs = [ swayosd ];
      text = ''
        case "$1" in
          up) swayosd-client --output-volume raise --max-volume 100 ;;
          down) swayosd-client --output-volume lower ;;
          mute) swayosd-client --output-volume mute-toggle ;;
          light-up) swayosd-client --brightness raise ;;
          light-down) swayosd-client --brightness lower ;;
          *) echo "usage: osd up|down|mute|light-up|light-down" >&2; exit 1 ;;
        esac
      '';
    })

    (writeShellApplication {
      name = "clipmenu";
      runtimeInputs = [
        cliphist
        fuzzel
        wl-clipboard
      ];
      text = ''
        selection=$(cliphist list | fuzzel --dmenu --with-nth 2 --width 60 --prompt "Clip > ")
        cliphist decode <<< "$selection" | wl-copy
      '';
    })

    (writeShellApplication {
      name = "powermenu";
      runtimeInputs = [
        fuzzel
        swaylock
        niri
        systemd
      ];
      text = ''
        choice=$(printf '%s\n' Lock Suspend Logout Reboot Shutdown |
          fuzzel --dmenu --lines 5 --width 20 --prompt "Power > ")

        case "$choice" in
          Lock) swaylock -f ;;
          Suspend) swaylock -f && systemctl suspend ;;
          Logout) niri msg action quit --skip-confirmation ;;
          Reboot) systemctl reboot ;;
          Shutdown) systemctl poweroff ;;
        esac
      '';
    })
  ];

  programs.alacritty = {
    enable = true;
    theme = "tokyo_night";
    settings = {
      window.padding = {
        x = 4;
        y = 4;
      };
      font = {
        normal.family = "JetBrainsMono Nerd Font";
        size = 11;
      };
      terminal.shell = "${pkgs.zsh}/bin/zsh";
    };
  };

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        terminal = "alacritty -e";
        icon-theme = "Papirus-Dark";
        layer = "overlay";
        width = 40;
        lines = 12;
        horizontal-pad = 16;
        vertical-pad = 12;
        inner-pad = 8;
      };
      colors = {
        background = "1a1b26ff";
        text = "c0caf5ff";
        prompt = "7aa2f7ff";
        input = "c0caf5ff";
        placeholder = "565f89ff";
        match = "7aa2f7ff";
        selection = "24283bff";
        selection-text = "c0caf5ff";
        selection-match = "bb9af7ff";
        border = "7aa2f7ff";
      };
      border = {
        width = 1;
        radius = 4;
      };
    };
  };

  services.cliphist.enable = true;

  services.swayosd = {
    enable = true;
    topMargin = 0.9;
    stylePath = pkgs.writeText "swayosd.css" ''
      window#osd {
        background: #1a1b26;
        border: 1px solid #7aa2f7;
        border-radius: 4px;
      }
      window#osd {
        padding: 0;
        min-height: 0;
      }
      window#osd #container {
        margin: 6px 10px;
        min-height: 0;
      }
      window#osd image,
      window#osd label {
        color: #c0caf5;
        font-size: 11px;
      }
      window#osd image {
        -gtk-icon-size: 16px;
        min-width: 16px;
        min-height: 16px;
      }
      window#osd progressbar {
        min-width: 140px;
      }
      window#osd progressbar,
      window#osd trough,
      window#osd progress {
        min-height: 4px;
        border: none;
        border-radius: 2px;
      }
      window#osd trough {
        background: #24283b;
      }
      window#osd progress {
        background: #7aa2f7;
      }
    '';
  };

  programs.swaylock = {
    enable = true;
    settings = {
      image = "${./niri/wallpaper.jpg}";
      scaling = "fill";
      font = "JetBrainsMono Nerd Font";

      indicator-radius = 70;
      indicator-thickness = 6;
      indicator-idle-visible = false;
      show-failed-attempts = true;
      ignore-empty-password = true;

      inside-color = "1a1b26dd";
      inside-clear-color = "1a1b26dd";
      inside-ver-color = "1a1b26dd";
      inside-wrong-color = "1a1b26dd";

      ring-color = "7aa2f7";
      ring-clear-color = "e0af68";
      ring-ver-color = "bb9af7";
      ring-wrong-color = "f7768e";

      key-hl-color = "9ece6a";
      bs-hl-color = "f7768e";
      text-color = "c0caf5";
      text-clear-color = "e0af68";
      text-ver-color = "bb9af7";
      text-wrong-color = "f7768e";

      line-color = "00000000";
      line-clear-color = "00000000";
      line-ver-color = "00000000";
      line-wrong-color = "00000000";
      separator-color = "00000000";
    };
  };

  services.swayidle =
    let
      lock = "${pkgs.swaylock}/bin/swaylock -f";
    in
    {
      enable = true;
      events = {
        before-sleep = lock;
        inherit lock;
      };
      timeouts = [
        {
          timeout = 300;
          command = lock;
        }
        {
          timeout = 360;
          command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
        }
      ];
    };

  programs.waybar = {
    enable = true;
    systemd.enable = true;
    settings.main =
      let
        # Build a Nerd Font glyph from its code point
        icon = code: builtins.fromJSON ''"\u${code}"'';
      in
      {
        position = "left";
        width = 34;
        spacing = 4;
        modules-left = [ "niri/workspaces" ];
        modules-center = [ "clock" ];
        modules-right = [
          "tray"
          "network"
          "pulseaudio"
          "battery"
        ];
        layer = "top";

        clock = {
          format = "${icon "f017"}\n{:%H\n%M\n\n${icon "f073"}\n%d\n%m}";
          justify = "center";
          tooltip-format = "{:%A, %d/%m/%Y}";
        };
        tray.spacing = 6;
        network = {
          format-wifi = icon "f1eb";
          format-ethernet = icon "f0e8";
          format-disconnected = icon "f127";
          tooltip-format = "{ifname} {ipaddr}";
          justify = "center";
        };
        pulseaudio = {
          format = "{icon}\n{volume}";
          format-muted = icon "f026";
          format-icons.default = [
            (icon "f027")
            (icon "f028")
          ];
          justify = "center";
          on-click = "osd mute";
          on-scroll-up = "osd up";
          on-scroll-down = "osd down";
        };
        battery = {
          format = "{icon}\n{capacity}";
          format-charging = "${icon "f0e7"}\n{capacity}";
          format-icons = map icon [
            "f244"
            "f243"
            "f242"
            "f241"
            "f240"
          ];
          justify = "center";
        };
      };
    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 11px;
        min-height: 0;
        min-width: 0;
      }
      window#waybar {
        background: #1a1b26;
        color: #c0caf5;
        border-right: 1px solid #24283b;
      }
      #workspaces button {
        padding: 6px 0;
        margin: 2px 4px;
        border: none;
        border-radius: 4px;
        color: #565f89;
      }
      #workspaces button.active {
        background: #24283b;
        color: #7aa2f7;
      }
      #clock, #tray, #network, #pulseaudio, #battery {
        padding: 6px 0;
      }
      tooltip {
        background: #1a1b26;
        border: 1px solid #24283b;
        border-radius: 4px;
      }
      #workspaces button label {
        min-width: 26px;
      }
      #network, #pulseaudio, #battery {
        font-size: 13px;
      }
    '';
  };

  services.mako = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 10";
      background-color = "#1a1b26";
      text-color = "#c0caf5";
      border-color = "#7aa2f7";
      progress-color = "over #3b4261";
      border-size = 1;
      border-radius = 4;
      width = 320;
      padding = "10";
      margin = "8";
      default-timeout = 5000;

      "urgency=low".border-color = "#565f89";
      "urgency=critical" = {
        border-color = "#f7768e";
        default-timeout = 0;
      };
    };
  };

  services.polkit-gnome.enable = true;

  gtk = {
    enable = true;
    theme = {
      name = "Tokyonight-Dark";
      package = pkgs.tokyonight-gtk-theme;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;
  xdg.configFile."niri/wallpaper.jpg".source = ./niri/wallpaper.jpg;
}
