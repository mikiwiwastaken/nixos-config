{ pkgs, ... }:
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
}
