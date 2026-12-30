{
  config,
  lib,
  pkgs,
  ...
}:
{
  # Music server that rmpc connects to (Linux only)
  services.mpd = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/Music";
    extraConfig = ''
      auto_update "yes"
      audio_output {
        type "pipewire"
        name "PipeWire"
      }
    '';
  };

  programs.rmpc = {
    enable = true;

    config = ''
      #![enable(implicit_some)]
      #![enable(unwrap_newtypes)]
      #![enable(unwrap_variant_newtypes)]
      (
          address: "127.0.0.1:6600",
          theme: "tokyonight",
          // Draw cover art with half-block characters (works in Alacritty)
          album_art: (method: Block),
      )
    '';

    # Only colors are set, everything else keeps the rmpc defaults
    themes.tokyonight = ''
      #![enable(implicit_some)]
      #![enable(unwrap_newtypes)]
      #![enable(unwrap_variant_newtypes)]
      (
          background_color: "#1a1b26",
          text_color: "#c0caf5",
          preview_label_style: (fg: "#e0af68"),
          preview_metadata_group_style: (fg: "#e0af68", modifiers: "Bold"),
          highlighted_item_style: (fg: "#7aa2f7", modifiers: "Bold"),
          current_item_style: (fg: "#1a1b26", bg: "#7aa2f7", modifiers: "Bold"),
          borders_style: (fg: "#3b4261"),
          highlight_border_style: (fg: "#7aa2f7"),
          tab_bar: (
              active_style: (fg: "#1a1b26", bg: "#bb9af7", modifiers: "Bold"),
              inactive_style: (fg: "#565f89"),
          ),
          progress_bar: (
              elapsed_style: (fg: "#7aa2f7"),
              thumb_style: (fg: "#bb9af7"),
          ),
      )
    '';
  };
}
