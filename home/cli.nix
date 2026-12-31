{ lib, pkgs, ... }:
let
  # Same source as the yazi flavor, it also ships a tmTheme for bat
  tokyo-night = pkgs.fetchFromGitHub {
    owner = "BennyOe";
    repo = "tokyo-night.yazi";
    rev = "8e6296f14daff24151c736ebd0b9b6cd89b02b03";
    hash = "sha256-LArhRteD7OQRBguV1n13gb5jkl90sOxShkDzgEf3PA0=";
  };
in
{
  # ripgrep has no theme files, colors are passed as flags
  programs.ripgrep = {
    enable = true;
    arguments = [
      "--smart-case"
      "--colors=path:fg:122,162,247"
      "--colors=line:fg:86,95,137"
      "--colors=column:fg:86,95,137"
      "--colors=match:fg:255,158,100"
      "--colors=match:style:bold"
    ];
  };

  # fd and dust take their colors from LS_COLORS, which vivid generates.
  # This also themes ls and yazi file names.
  programs.fd.enable = true;
  home.packages = with pkgs; [
    vivid
    dust
  ];

  programs.zoxide.enable = true;

  programs.bash.initExtra = ''
    export LS_COLORS="$(vivid generate tokyonight-night)"
  '';

  programs.fzf = {
    enable = true;
    colors = {
      "bg" = "#1a1b26";
      "bg+" = "#24283b";
      "fg" = "#c0caf5";
      "fg+" = "#c0caf5";
      "hl" = "#7aa2f7";
      "hl+" = "#7dcfff";
      "info" = "#e0af68";
      "prompt" = "#7aa2f7";
      "pointer" = "#bb9af7";
      "marker" = "#9ece6a";
      "spinner" = "#bb9af7";
      "header" = "#565f89";
      "border" = "#3b4261";
    };
  };
  programs.eza = {
    enable = true;
    enableBashIntegration = false; # aliases are defined in bash.nix
  };

  # File names follow LS_COLORS, this colors the remaining columns
  home.sessionVariables.EZA_COLORS = lib.concatStringsSep ":" (
    lib.mapAttrsToList (key: rgb: "${key}=38;2;${rgb}") {
      ur = "224;175;104";
      uw = "247;118;142";
      ux = "158;206;106";
      ue = "158;206;106";
      gr = "224;175;104";
      gw = "247;118;142";
      gx = "158;206;106";
      tr = "224;175;104";
      tw = "247;118;142";
      tx = "158;206;106";
      sn = "125;207;255";
      sb = "86;95;137";
      uu = "187;154;247";
      gu = "187;154;247";
      da = "122;162;247";
      ga = "158;206;106";
      gm = "224;175;104";
      gd = "247;118;142";
    }
  );

  programs.bat = {
    enable = true;
    themes.tokyo-night = {
      src = tokyo-night;
      file = "tmtheme.xml";
    };
    config.theme = "tokyo-night";
  };

  programs.fastfetch = {
    enable = true;
    # JSON keeps the Nerd Font icons as \u escapes, so they survive copying
    settings = builtins.fromJSON ''
      {
        "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
        "logo": {
          "padding": {
            "top": 2
          }
        },
        "display": {
          "separator": " -> "
        },
        "modules": [
          "title",
          "separator",
          {
            "type": "os",
            "key": "\uf109 OS",
            "keyColor": "#e0af68",
            "format": "{2}"
          },
          {
            "type": "os",
            "key": "\u251c{icon}",
            "keyColor": "#e0af68"
          },
          {
            "type": "kernel",
            "key": "\u251c\uf17c",
            "keyColor": "#e0af68"
          },
          {
            "type": "packages",
            "key": "\u251c\udb80\udfd6",
            "keyColor": "#e0af68"
          },
          {
            "type": "shell",
            "key": "\u2514\uf489",
            "keyColor": "#e0af68"
          },
          "break",
          {
            "type": "wm",
            "key": "\uf2d0 DE/WM",
            "keyColor": "#7aa2f7"
          },
          {
            "type": "lm",
            "key": "\u251c\udb82\udde8",
            "keyColor": "#7aa2f7"
          },
          {
            "type": "wmtheme",
            "key": "\u251c\udb80\ude7c",
            "keyColor": "#7aa2f7"
          },
          {
            "type": "icons",
            "key": "\u251c\udb80\udc3b",
            "keyColor": "#7aa2f7"
          },
          {
            "type": "terminal",
            "key": "\u251c\uf120",
            "keyColor": "#7aa2f7"
          },
          {
            "type": "wallpaper",
            "key": "\u2514\udb83\ude09",
            "keyColor": "#7aa2f7"
          },
          "break",
          {
            "type": "host",
            "key": "\udb80\udf22 PC",
            "keyColor": "#9ece6a"
          },
          {
            "type": "cpu",
            "key": "\u251c\udb83\udee0",
            "keyColor": "#9ece6a"
          },
          {
            "type": "gpu",
            "key": "\u251c\udb80\udf5b",
            "keyColor": "#9ece6a"
          },
          {
            "type": "disk",
            "key": "\u251c\uf0a0",
            "keyColor": "#9ece6a"
          },
          {
            "type": "memory",
            "key": "\u251c\udb81\udc6d",
            "keyColor": "#9ece6a"
          },
          {
            "type": "swap",
            "key": "\u251c\udb81\udce1",
            "keyColor": "#9ece6a"
          },
          {
            "type": "display",
            "key": "\u251c\udb80\udf79",
            "keyColor": "#9ece6a"
          },
          {
            "type": "uptime",
            "key": "\u2514\udb80\udd50",
            "keyColor": "#9ece6a"
          },
          "break",
          {
            "type": "colors",
            "symbol": "circle"
          }
        ]
      }
    '';
  };

  programs.cava = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    settings = {
      input.method = "pipewire";
      color = {
        gradient = 1;
        gradient_count = 3;
        gradient_color_1 = "'#7dcfff'";
        gradient_color_2 = "'#7aa2f7'";
        gradient_color_3 = "'#bb9af7'";
      };
    };
  };
}
