# Nixora Linux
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
- Code, including code examples: [MIT](LICENSE)
- Documentation text: [CC BY 4.0](LICENSE-DOCUMENTATION.md), which applies instead of MIT
- Name and logos: © 2026 Martin Slooter, not covered by either license. See the [trademark policy](TRADEMARK.md).
