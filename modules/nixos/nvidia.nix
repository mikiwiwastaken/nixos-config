{ ... }:
{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics.enable = true;
  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = true;
    # Open kernel modules need a Turing (RTX 20 / GTX 16) or newer GPU
    open = true;
  };
}
