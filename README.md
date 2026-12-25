# Nixora Linux
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logos/nixora-logo-for-dark-background.svg">
    <img alt="Nixora Linux" src="assets/logos/nixora-logo-for-light-background.svg" width="420">
  </picture>
</p>

An independent Linux distribution based on NixOS, with a preconfigured
Sway desktop.

> **Status:** early development, not ready for daily use.

## Structure
```text
nixora
    ├── assets
    │   └── logos
    │       ├── nixora-icon.svg
    │       ├── nixora-logo-for-dark-background.svg
    │       └── nixora-logo-for-light-background.svg
    ├── LICENSE
    ├── LICENSE-DOCUMENTATION.md
    ├── nixora
    │   ├── flake.lock
    │   ├── flake.nix
    │   ├── hosts
    │   │   └── workstation
    │   │       ├── default.nix
    │   │       ├── disko.nix
    │   │       └── hardware-configuration.nix
    │   ├── modules
    │   │   ├── home-manager
    │   │   │   └── default.nix
    │   │   └── nixora
    │   │       ├── defaults.nix
    │   │       ├── identity.nix
    │   │       └── release.nix
    │   └── profiles
    │       ├── base.nix
    │       ├── desktop
    │       │   └── sway
    │       │       ├── default.nix
    │       │       ├── home.nix
    │       │       ├── system.nix
    │       │       └── waybar
    │       │           ├── config.json
    │       │           └── style.css
    │       ├── home
    │       │   └── default.nix
    │       └── system
    │           └── default.nix
    ├── README.md
    └── TRADEMARK.md
```

## License
- Code, including code examples: [MIT](LICENSE)
- Documentation text: [CC BY 4.0](LICENSE-DOCUMENTATION.md), which applies instead of MIT
- Project name: reserved; see [trademark policy](TRADEMARK.md).
- Official logos and icon artwork: © 2026 Martin Slooter, not covered by the MIT or documentation license.
