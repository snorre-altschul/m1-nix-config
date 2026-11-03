{
  pkgs,
  lib,
  inputs,
  ...
}: {
  imports = [
    # ../tofi
    # ../waybar/old
    # ../dunst.nix
    # ../swaybg.nix
    # ../swaylock.nix
    ../noctalia-shell

    ./input.nix
    ./layout.nix
    ./window-rules.nix
    ./binds.nix
  ];

  xdg.configFile."niri/config.kdl".text =
    # kdl
    ''
      include "nix-generated-config.kdl"
      include optional=true "noctalia.kdl"
    '';
  xdg.configFile.niri-config.target = lib.mkForce "niri/nix-generated-config.kdl";

  nixpkgs.overlays = [
    inputs.niri-flake.overlays.niri
    (_final: prev: let
      package = "niri-unstable";
    in {
      ${package} = prev.${package}.overrideAttrs {
        postFixup =
          (prev.${package}.postFixup or "")
          + ''
            # Remove fuckass warning on boot
            substituteInPlace $out/bin/niri-session --replace-fail \
              'systemctl --user import-environment' 'systemctl --user import-environment PATH XDG_SESSION_ID'
          '';
      };
    })
  ];

  programs.niri.package = pkgs.niri-unstable;

  programs.niri.settings = {
    # debug.render-drm-device = "/dev/dri/renderD128";

    hotkey-overlay.skip-at-startup = true;

    environment = {
      QT_QPA_PLATFORMTHEME = "qt6ct";
    };

    spawn-at-startup = [
      {command = ["${lib.getExe pkgs.xwayland-satellite}"];}
      {command = ["sh" "noctalia msg volume-up; noctalia msg volume-down"];}
    ];

    xwayland-satellite.enable = true;

    switch-events.lid-close.action.spawn = [
      "noctalia"
      "msg"
      "session"
      "lock"
    ];

    clipboard.disable-primary = true;
    input.workspace-auto-back-and-forth = true;

    environment.DISPLAY = ":0";
    prefer-no-csd = true;
    screenshot-path = null;
  };
}
