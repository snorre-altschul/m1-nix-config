{lib, ...}: {
  services.gnome-keyring.enable = lib.mkForce false;
  xdg.autostart.enable = true;

  # # Add support for ssh-mldsa44-ed25519
  # nixpkgs.overlays = [
  #   (_final: prev: {
  #     keepassxc = prev.keepassxc.overrideAttrs (_old: {
  #       patches = [./mldsa44-ed25519.patch];
  #     });
  #   })
  # ];

  programs.keepassxc = {
    enable = true;
    autostart = true;
    settings = {
      General = {
        AutoGeneratePasswordForNewEntries = true;
        ConfigVersion = 2;
      };

      Browser = {
        Enabled = true;
      };

      # Use as system keyring
      FdoSecrets = {
        Enabled = true;
      };

      GUI = {
        ApplicationTheme = "dark";
        CompactMode = true;
        MinimizeOnClose = true;
        MinimizeToTray = true;
        MinimizeOnStartup = true;
        ShowTrayIcon = true;
        TrayIconAppearance = "monochrome-light";
      };

      PasswordGenerator = {
        Type = 1;
        WordCase = 2;
        WordSeparator = "-";
      };

      SSHAgent = {
        Enabled = true;
      };

      Security = {
        EnableCopyOnDoubleClick = true;
        IconDownloadFallback = true;
        LockDatabaseIdle = false;
      };
    };
  };
}
