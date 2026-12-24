# nixora
Nixora Linux
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/nixora-logo-for-dark-background.svg">
    <img alt="Nixora Linux" src="assets/nixora-logo-for-light-background.svg" width="420">
  </picture>
</p>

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

## License
The code is licensed under the MIT License. The Nixora Linux name and
logos are not covered by it; please don't use them for forks or derived
distributions without permission.
