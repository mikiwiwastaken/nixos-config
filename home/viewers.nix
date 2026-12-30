{ pkgs, ... }:
{
  programs.imv = {
    enable = true;
    settings.options = {
      background = "1a1b26";
      overlay_font = "JetBrainsMono Nerd Font:11";
      overlay_text_color = "c0caf5";
      overlay_background_color = "24283b";
    };
  };

  programs.zathura = {
    enable = true;
    options = {
      font = "JetBrainsMono Nerd Font 10";
      selection-clipboard = "clipboard";

      default-bg = "#1a1b26";
      default-fg = "#c0caf5";
      statusbar-bg = "#24283b";
      statusbar-fg = "#c0caf5";
      inputbar-bg = "#1a1b26";
      inputbar-fg = "#c0caf5";
      notification-bg = "#1a1b26";
      notification-fg = "#c0caf5";
      notification-error-bg = "#1a1b26";
      notification-error-fg = "#f7768e";
      notification-warning-bg = "#1a1b26";
      notification-warning-fg = "#e0af68";
      completion-bg = "#24283b";
      completion-fg = "#c0caf5";
      completion-highlight-bg = "#7aa2f7";
      completion-highlight-fg = "#1a1b26";
      index-bg = "#1a1b26";
      index-fg = "#c0caf5";
      index-active-bg = "#24283b";
      index-active-fg = "#7aa2f7";
      highlight-color = "rgba(122, 162, 247, 0.4)";
      highlight-active-color = "rgba(187, 154, 247, 0.4)";

      # Dark pages, toggle with Ctrl+R
      recolor = true;
      recolor-keephue = true;
      recolor-lightcolor = "#1a1b26";
      recolor-darkcolor = "#c0caf5";
    };
  };

  programs.mpv = {
    enable = true;
    scripts = with pkgs.mpvScripts; [
      modernz
      thumbfast
    ];

    config = {
      # Replace the built-in controller with ModernZ
      osc = "no";
      border = "no";
    };

    scriptOpts.modernz = {
      osc_color = "#1a1b26";
      window_title_color = "#c0caf5";
      window_controls_color = "#c0caf5";
      windowcontrols_close_hover = "#f7768e";
      windowcontrols_max_hover = "#e0af68";
      windowcontrols_min_hover = "#9ece6a";
      title_color = "#c0caf5";
      cache_info_color = "#c0caf5";
      seekbar_cache_color = "#565f89";
      seekbarfg_color = "#7aa2f7";
      seekbarbg_color = "#3b4261";
      seek_handle_color = "#bb9af7";
      seek_handle_border_color = "#7aa2f7";
      time_color = "#c0caf5";
      chapter_title_color = "#c0caf5";
      side_buttons_color = "#c0caf5";
      middle_buttons_color = "#c0caf5";
      playpause_color = "#7aa2f7";
      held_element_color = "#565f89";
      hover_effect_color = "#bb9af7";
      thumbnail_box_color = "#1a1b26";
      thumbnail_box_outline = "#3b4261";
      nibble_color = "#7aa2f7";
      nibble_current_color = "#c0caf5";
      ab_loop_color = "#7dcfff";
    };
  };
}
