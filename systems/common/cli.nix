{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    pciutils
    usbutils
    inxi
    nettools
    gnumake
    bat
    just
    man-pages
    man-pages-posix
  ];

  documentation = {
    man = {
      cache.enable = true;
      man-db.enable = true;
    };
  };

  programs = {
    fish = {
      enable = true;
      useBabelfish = true;
    };

    zsh = {
      enable = true;

      ohMyZsh = {
        enable = true;
        plugins = ["git" "direnv"];
        theme = "robbyrussell";
      };
      enableCompletion = true;
      autosuggestions = {
        enable = true;
        strategy = [
          "completion"
          "match_prev_cmd"
          "history"
        ];
      };
      syntaxHighlighting.enable = true;

      shellAliases = {
        ll = "ls -l";
      };
      shellInit = ''
        # setup-direnv <lang>
        setup-direnv() {
          nix flake init --template github:the-nix-way/dev-templates#$1
          sed -E 's/https:\/\/flakehub\.com.*/https:\/\/nixos.org\/channels\/nixpkgs-unstable\/nixexprs.tar.xz";/' flake.nix -i
          sed -E 's/version = "3.13"/version = "3.14"/' flake.nix -i
        }

        # Too lazy to put this in a better place ;-;
        export PATH=$HOME/bin:$PATH
      '';
    };

    starship = {
      enable = true;

      settings = {
        add_newline = false;
        aws.disabled = true;
        gcloud.disabled = true;
        line_break.disabled = true;
      };
    };
  };
}
