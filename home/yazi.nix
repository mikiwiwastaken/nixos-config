{ pkgs, ... }:
let
  tokyo-night = pkgs.fetchFromGitHub {
    owner = "BennyOe";
    repo = "tokyo-night.yazi";
    rev = "8e6296f14daff24151c736ebd0b9b6cd89b02b03";
    hash = "sha256-LArhRteD7OQRBguV1n13gb5jkl90sOxShkDzgEf3PA0=";
  };
in
{
  # Preview helpers. Without terminal image support, yazi renders
  # the thumbnails through chafa.
  home.packages = with pkgs; [
    chafa
    ffmpeg
    _7zz
    poppler-utils
    resvg
  ];

  programs.yazi = {
    enable = true;

    flavors = { inherit tokyo-night; };
    theme.flavor = {
      dark = "tokyo-night";
      light = "tokyo-night";
    };

    settings = {
      opener = {
        edit = [
          {
            run = "nvim %s";
            block = true;
            for = "unix";
          }
        ];
        image = [
          {
            run = "imv-dir %s";
            orphan = true;
            for = "unix";
          }
        ];
        pdf = [
          {
            run = "zathura %s";
            orphan = true;
            for = "unix";
          }
        ];
        video = [
          {
            run = "mpv %s";
            orphan = true;
            for = "unix";
          }
        ];
      };

      open.prepend_rules = [
        {
          mime = "text/*";
          use = "edit";
        }
        {
          mime = "image/*";
          use = "image";
        }
        {
          mime = "application/pdf";
          use = "pdf";
        }
        {
          mime = "video/*";
          use = "video";
        }
      ];

      mgr = {
        sort_by = "natural";
        sort_sensitive = false;
        sort_reverse = false;
        sort_dir_first = true;
        sort_translit = false;
      };
    };
  };
}
