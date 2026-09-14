{lib, ...}: {
  nixpkgs.overlays = [
    (final: prev: {
      steam-unwrapped = prev.steam-unwrapped.overrideAttrs {
        src = final.fetchUrl {
          url = "https://client-update.steamstatic.com/bins_linuxarm64_linuxarm64.zip.f523fa87fc6b9b5435a5e7370cb0d664ef53b50b";
          hash = "";
        };
        meta.platforms = ["aarch64-linux"];
      };
      steam = prev.steam.override {
        buildFHSEnv = args: prev.buildFHSEnv (args // {multiArch = false;});
      };
    })
  ];
  programs.steam.enable = true;
  hardware.graphics.enable32Bit = lib.mkForce false;
}
