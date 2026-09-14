_: {
  virtualisation.docker = {
    enable = true;
    storageDriver = "btrfs";
    enableOnBoot = false;
  };
  boot.binfmt.emulatedSystems = ["x86_64-linux"];
}
