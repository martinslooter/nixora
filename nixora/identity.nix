{
  networking.hostName = "nixora";

  system.nixos = {
    distroName = "Nixora Linux";
    distroId = "nixora";
    vendorName = "Nixora";
    vendorId = "nixora";

    extraOSReleaseArgs = {
      VERSION = "0.1.0 (NixOS 26.11 base)";
      VERSION_ID = "0.1.0";
      PRETTY_NAME = "Nixora Linux 0.1.0";

      HOME_URL = "https://github.com/martinslooter/nixora";
      DOCUMENTATION_URL = "https://github.com/martinslooter/nixora";
      SUPPORT_URL = "https://github.com/martinslooter/nixora/issues";
      BUG_REPORT_URL = "https://github.com/martinslooter/nixora/issues";

      NIXORA_VERSION = "0.1.0";
      NIXORA_BASE = "NixOS 26.11";

      ANSI_COLOR = "0;31";
    };
  };
}
