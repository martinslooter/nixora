{ pkgs, ... }:

let
  nixoraVersion = "0.1.0";
  nixosBaseVersion = pkgs.lib.trivial.release;
  repository = "https://github.com/martinslooter/nixora";
in
{
  system.nixos.extraOSReleaseArgs = {
    VERSION = "${nixoraVersion} (NixOS ${nixosBaseVersion} base)";
    VERSION_ID = nixoraVersion;
    PRETTY_NAME = "Nixora Linux ${nixoraVersion}";

    HOME_URL = repository;
    DOCUMENTATION_URL = repository;
    SUPPORT_URL = "${repository}/issues";
    BUG_REPORT_URL = "${repository}/issues";

    NIXORA_VERSION = nixoraVersion;
    NIXORA_BASE = "NixOS ${nixosBaseVersion}";

    ANSI_COLOR = "0;31";
  };
}
