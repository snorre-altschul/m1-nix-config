{pkgs, ...}: let
  factorio =
    pkgs.factorio.override {
    };
in {
  nixpkgs.overlays = [
    (_final: prev: {
      factorio =
        (prev.factorio.override {
          experimental = true; # Needed for arm64
          releaseType = "expansion"; # spage
          versions = {
            "aarch64-linux".expansion.experimental = {
              candidateHashFilenames = [
                "factorio-space-age_linux-arm64_2.1.19.tar.xz"
              ];
              name = "factorio_expansion_arm64-2.1.19.tar.xz";
              needsAuth = true;
              sha256 = "180fwya8rhlp5n686dixvfiyppqnfwkx9wwxzb9d6z73s0gmdn0r";
              tarDirectory = "arm64";
              url = "https://factorio.com/get-download/2.1.19/expansion/linux64";
              version = "2.1.19";
            };
          };
        }).overrideAttrs
        {meta.platforms = ["aarch64-linux"];};
    })
  ];

  environment.systemPackages = [
    factorio
  ];

  system.extraDependencies = [
    factorio.src
  ];
}
