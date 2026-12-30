{ pkgs, username, ... }:
{
  programs.niri.enable = true;

  security.rtkit.enable = true;
  security.pam.services.swaylock = { };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  hardware.graphics.enable = true;
  hardware.bluetooth.enable = true;

  # X11 app support under niri
  environment.systemPackages = [ pkgs.xwayland-satellite ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  home-manager.users.${username}.imports = [ ../../home/desktop.nix ];
}
