# nixora
Nixora Linux

## Structure
nixora/
├── flake.nix
├── flake.lock
│
├── hosts/
│   └── workstation/
│       ├── default.nix
│       ├── hardware-configuration.nix
│       └── disko.nix
│
├── modules/
│   └── nixora/
│       ├── identity.nix
│       ├── release.nix
│       └── defaults.nix
│
├── profiles/
│   └── base.nix
│
├── packages/
├── overlays/
└── tests/
