{ ... }:
{
  home.sessionPath = [ "$HOME/.npm-global/bin" ];
  home.sessionVariables.VISUAL = "nvim";

  programs.starship = {
    enable = true;
    settings.add_newline = false;
  };

  programs.bash.enable = true;

  programs.zsh = {
    enable = true;
    defaultKeymap = "emacs";
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Blank line before every prompt except the first one
    initContent = ''
      precmd() {
        precmd() {
          echo
        }
      }
    '';

    shellAliases = {
      # Reset the hook so the first prompt after clear has no blank line
      clear = "precmd() { precmd() { echo } } && clear";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      ls = "eza --icons auto --group-directories-first";
      ll = "eza -la --icons auto --group-directories-first --git";
      la = "eza -a --icons auto --group-directories-first";
      lh = "eza -l --icons auto --group-directories-first";
      ld = "eza -D --icons auto";
      lt = "eza -l -s modified --icons auto";
      lk = "eza -l -s size --icons auto";
      tree = "eza --tree --icons auto";
      cat = "bat";

      gs = "git status --short --branch";
      ga = "git add";
      gaa = "git add --all";
      gd = "git diff";
      gds = "git diff --staged";
      gc = "git commit";
      gca = "git commit --amend";
      gb = "git branch";
      gsw = "git switch";
      gnew = "git switch -c";
      glog = "git log --oneline --decorate --graph";
      gloga = "git log --oneline --decorate --graph --all";
      gp = "git push";
      gpl = "git pull --ff-only";
      gf = "git fetch";
    };
  };
}
