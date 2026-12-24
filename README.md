# nixora
Nixora Linux

## Structure
```text
  nixora/
  ├── flake.nix
  ├── flake.lock
  ├── hosts/
  │   └── workstation/
  │       ├── default.nix
  │       ├── hardware-configuration.nix
  │       └── disko.nix
  ├── modules/
  │   └── nixora/
  │       ├── defaults.nix
  │       ├── identity.nix
  │       └── release.nix
  └── profiles/
      ├── base.nix
      ├── system/
      ├── desktop/
      │   └── sway.nix
      └── applications/
```
