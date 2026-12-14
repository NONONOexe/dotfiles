{ ... }:

{
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  home.file.".inputrc".text = ''
    set bell-style none
    set completion-ignore-case on
    "\e[A": history-search-backward
    "\e[B": history-search-forward
  '';

  programs.bash = {
    enable = true;
    shellAliases = {
      hms  = "home-manager switch --flake ~/dotfiles#nononoexe";
      cls  = "clear";
    };
    initExtra = ''
      open() {
        explorer.exe "$(wslpath -w "''${1:-.}")"
      }

      ghc() {
        gh repo list "''${1:-NONONOexe}" --limit 1000 --json nameWithOwner -q '.[].nameWithOwner' \
          | fzf --query "$2" \
          | xargs -r gh repo clone
      }
    '';
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      java = {
        style = "#fe8019";
      };
    };
  };

  programs.zoxide = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
  };
}

