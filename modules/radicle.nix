{pkgs, ...}: {
  environment.systemPackages = [
    pkgs.radicle-node
    pkgs.radicle-desktop
  ];
  nixpkgs.config.permittedInsecurePackages = [
    "radicle-node-1.10.3"
  ];
}
