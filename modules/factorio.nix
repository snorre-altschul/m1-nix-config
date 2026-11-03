{
  pkgs,
  lib,
  ...
}: {
  nixpkgs.overlays = [
    (_final: prev: {
      factorio =
        (prev.factorio.override {
          experimental = true; # Needed for arm64
          releaseType = "expansion"; # spage
          versions = {
            "aarch64-linux".expansion.experimental = {
              candidateHashFilenames = [
                "factorio-space-age_linux-arm64_2.1.20.tar.xz"
              ];
              name = "factorio_expansion_arm64-2.1.20.tar.xz";
              needsAuth = true;
              sha256 = "0xlabag1cic9fjmbb6xj7ixd5q1aavlplc48zknwsldcp6x1fd1p";
              tarDirectory = "arm64";
              url = "https://factorio.com/get-download/2.1.20/expansion/linux64";
              version = "2.1.20";
            };
          };
        }).overrideAttrs
        {meta.platforms = ["aarch64-linux"];};
    })
  ];

  environment.systemPackages = [
    pkgs.factorio
  ];

  # nixos-apple-silicon lib.mkForce's their dependencies in here...
  system.extraDependencies = lib.mkForce [
    pkgs.factorio.src
  ];
}
