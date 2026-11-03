{
  pkgs,
  lib,
  ...
}: {
  services.udev.packages = [pkgs.yubikey-personalization];

  systemd.services."polkit-agent-helper@" = {
    serviceConfig = {
      # 1. Disable device isolation to expose the physical USB buses
      PrivateDevices = false;
      DevicePolicy = "auto";
      DeviceAllow = [""]; # Emits "DeviceAllow=" to clear the upstream whitelist
    };
  };

  programs.gnupg.agent = {
    enable = true;
  };

  security.run0 = {
    enable = true;
    enableSudoAlias = true;
    wheelNeedsPassword = true;
  };
  security.sudo.enable = lib.mkForce false;
  security.sudo-rs.enable = lib.mkForce false;

  security.pam.u2f = {
    enable = true;
    settings = {
      cue = true;
      cue_prompt = "Touch token to authenticate";
    };
  };
  security.pam.services = {
    login.u2fAuth = true;
    greetd.u2fAuth = true;
  };

  boot.initrd.luks.devices."cryptroot".crypttabExtraOpts = [
    "fido2-device=auto" # use fido2 for unlocking if possible
    "token-timeout=1" # Only prompt for fido2 user authentication if the key is already present at boot
  ];
}
