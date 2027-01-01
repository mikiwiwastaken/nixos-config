{
  pkgs,
  username,
  ...
}:
{
  imports = [
    ./shells.nix
    ./nvim.nix
    ./yazi.nix
    ./btop.nix
    ./rmpc.nix
    ./cli.nix
  ];

  home = {
    inherit username;
    homeDirectory =
      if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${username}" else "/home/${username}";
    # Keep the old value if you already used Home Manager
    stateVersion = "26.11";

    packages = with pkgs; [
      jq
      unzip
    ];
  };

  programs = {
    home-manager.enable = true;

    git = {
      enable = true;
      settings = {
        # Replace with your own identity
        user.name = "mikiwiwastaken";
        user.email = "mikiwiwastaken@outlook.com";
        init.defaultBranch = "main";
      };
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
