{pkgs, ...}: {
  users.users."nixos".extraGroups = ["dialout"];
  environment.systemPackages = [pkgs.arduino];
}
