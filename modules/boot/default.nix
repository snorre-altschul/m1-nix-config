{
  pkgs,
  config,
  lib,
  ...
}: {
  boot.supportedFilesystems = ["ntfs"];

  boot.m1n1CustomLogo = ./m1n1-bootloader-splash-128x128.png;

  boot.kernelPackages = lib.mkForce ((pkgs.callPackage ../linux-asahi-fairydust.nix {}).override {
    _kernelPatches = config.boot.kernelPatches;
  });

  # Use systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.grub.enable = false;
  boot.loader.grub.efiInstallAsRemovable = true;
  boot.loader.grub.timeoutStyle = "hidden";
  boot.loader.grub.configurationLimit = 5;

  boot.extraModprobeConfig = ''
    options hid_apple fnmode=2
  '';
}
