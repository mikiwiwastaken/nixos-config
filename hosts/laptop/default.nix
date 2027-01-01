{ pkgs, username, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos/desktop.nix
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.udev.packages = [ pkgs.swayosd ];
  users.users.${username}.extraGroups = [ "video" ];

  system.stateVersion = "26.11";
}
