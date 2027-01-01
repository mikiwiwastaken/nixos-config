{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    neovim
    nodejs

    # Needed by lazy.nvim plugins and treesitter parsers
    gcc
    gnumake
    tree-sitter

    # Language servers
    lua-language-server
    basedpyright
    typescript-language-server
    typescript
    vscode-langservers-extracted # html, css, json
    emmet-language-server
    clang-tools # clangd, clang-format
    gopls
    rust-analyzer
    bash-language-server
    nil

    # Rust toolchain used by rust-analyzer
    cargo
    rustc
    rustfmt
    clippy

    # Formatters and linters
    stylua
    prettier
    ruff
    shfmt
    shellcheck
    gdtoolkit_4
    nixfmt

    # gopls needs the toolchain, gofmt ships with it
    go
  ];

  home.sessionVariables.EDITOR = "nvim";
  home.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };

  # Link straight into the repo so lazy.nvim can write lazy-lock.json.
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/home/nvim";
}
