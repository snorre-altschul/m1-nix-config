{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    ./modules/niri
    ./modules/spotify.nix
    ./modules/firefox.nix
    ./modules/foot.nix
    # ./modules/kitty.nix
    ./modules/lsd.nix
    ./modules/iamb.nix
    ./modules/element.nix
    ./modules/prismlauncher.nix
    ./modules/keepassxc
    # ./modules/obsidian.nix
    inputs.noctalia.homeModules.default
  ];

  home.username = "nixos";
  home.homeDirectory = "/home/nixos";

  nixpkgs.config.allowUnfree = true;

  services.blueman-applet.enable = true;

  home.packages = with pkgs; [
    gimp3
    signal-desktop
    vesktop
    feh
  ];

  programs.mpv = {
    enable = true;
    profiles.youtube = {
      "ytdl-format" = "bestvideo[height<=?1080]+bestaudio/best";
      "slang" = "en";
      "sub-auto" = "fuzzy";
      "ytdl-raw-options" = "ignore-config=,sub-lang=en,write-sub=,write-auto-sub=";
    };
  };

  stylix = let
    conf = import ./stylix.nix {inherit inputs;};
  in {
    enable = true;
    inherit (conf) base16Scheme;
    inherit (conf) image;
    polarity = "dark";
    autoEnable = true;
    targets = {
      gtk.enable = false;
      qt.enable = false;
      niri.enable = false;
    };
    fonts = {
      serif = {
        package = pkgs.noto-fonts;
        name = "Noto Serif";
      };
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };
      monospace = {
        package = pkgs.nerd-fonts.mononoki;
        name = "Mononoki Nerd Font";
        # package = pkgs.nerd-fonts.fira-code;
        # name = "Fira Code Nerd Font";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  };

  home.stateVersion = "25.11";
}
