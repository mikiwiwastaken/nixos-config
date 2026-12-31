{ ... }:
let
  # Install an extension from addons.mozilla.org
  addon = slug: {
    installation_mode = "normal_installed";
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
  };
in
{
  programs.firefox = {
    enable = true;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DontCheckDefaultBrowser = true;
      OverrideFirstRunPage = "";
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = addon "ublock-origin";
      };
    };

    profiles.default = {
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true; # userChrome.css
        "browser.uidensity" = 1; # compact
        "browser.compactmode.show" = true;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.startup.page" = 3; # restore previous session
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "layout.css.prefers-color-scheme.content-override" = 0; # dark websites

        # New tab page: no shortcuts, widgets or weather
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.newtabpage.activity-stream.widgets.enabled" = false;
        "browser.newtabpage.activity-stream.widgets.system.enabled" = false;
        "browser.newtabpage.activity-stream.showWeather" = false;

        # Ctrl+Tab cycles tabs in most recently used order
        "browser.ctrlTab.sortByRecentlyUsed" = true;

        # Same effect as "Block AI enhancements" in settings
        "browser.ai.control.default" = "blocked";
        "browser.ai.control.linkPreviewKeyPoints" = "blocked";
        "browser.ai.control.pdfjsAltText" = "blocked";
        "browser.ai.control.sidebarChatbot" = "blocked";
        "browser.ai.control.smartTabGroups" = "blocked";
        "browser.ai.control.translations" = "blocked";
        "browser.ml.enable" = false;
      };

      search = {
        default = "ddg";
        privateDefault = "ddg";
        force = true; # Firefox rewrites this file, so always overwrite it
      };

      userChrome = ''
        :root {
          --tn-bg: #1a1b26;
          --tn-surface: #24283b;
          --tn-fg: #c0caf5;
          --tn-blue: #7aa2f7;

          --lwt-accent-color: var(--tn-bg) !important;
          --toolbar-bgcolor: var(--tn-bg) !important;
          --toolbar-color: var(--tn-fg) !important;
          --toolbar-field-background-color: var(--tn-surface) !important;
          --toolbar-field-color: var(--tn-fg) !important;
          --toolbar-field-focus-border-color: var(--tn-blue) !important;
          --tab-selected-bgcolor: var(--tn-surface) !important;
          --tab-selected-textcolor: var(--tn-fg) !important;
          --arrowpanel-background: var(--tn-bg) !important;
          --arrowpanel-color: var(--tn-fg) !important;

          --tab-border-radius: 4px !important;
          --toolbarbutton-border-radius: 4px !important;
          --arrowpanel-border-radius: 4px !important;
        }

        #navigator-toolbox,
        #TabsToolbar,
        #nav-bar {
          background-color: var(--tn-bg) !important;
          color: var(--tn-fg) !important;
        }
      '';

      userContent = ''
        @-moz-document url("about:newtab"), url("about:home"), url("about:blank") {
          body {
            background-color: #1a1b26 !important;
          }
        }
      '';
    };
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
    };
  };
}
