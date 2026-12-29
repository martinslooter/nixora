{ config, lib, pkgs, ... }:

let
  toolbox = pkgs.writeShellScriptBin "toolbox" ''
    set -euo pipefail

    usage() {
      cat <<'EOF'
Nixora Toolbox compatibility wrapper

Usage:
  toolbox create [options]
  toolbox enter [--container NAME]
  toolbox run [--container NAME] COMMAND [ARG...]
  toolbox list
  toolbox stop [--container NAME]
  toolbox rm [--container NAME] [--force]
  toolbox upgrade [--container NAME]
  toolbox help

Commands:
  create    Create a Fedora Toolbx-compatible container
  enter     Enter a container (default: fedora)
  run       Execute a command inside a container
  list      List available containers
  stop      Stop a container
  rm        Remove a container
  upgrade   Upgrade container packages
  help      Display this help
EOF
    }

    command="''${1:-help}"
    if [ "$#" -gt 0 ]; then
      shift
    fi

    container="fedora"

    case "$command" in
      create)
        args=()
        name_set=false
        image_set=false

        while [ "$#" -gt 0 ]; do
          case "$1" in
            --container|-c)
              if [ "$#" -lt 2 ]; then
                echo "Error: container name missing." >&2
                exit 2
              fi
              args+=(--name "$2")
              name_set=true
              shift 2
              ;;
            --container=*)
              args+=(--name "''${1#*=}")
              name_set=true
              shift
              ;;
            --name|-n)
              if [ "$#" -lt 2 ]; then
                echo "Error: container name missing." >&2
                exit 2
              fi
              args+=(--name "$2")
              name_set=true
              shift 2
              ;;
            --name=*)
              args+=("$1")
              name_set=true
              shift
              ;;
            --image|-i)
              if [ "$#" -lt 2 ]; then
                echo "Error: image name missing." >&2
                exit 2
              fi
              args+=("$1" "$2")
              image_set=true
              shift 2
              ;;
            --image=*)
              args+=("$1")
              image_set=true
              shift
              ;;
            *)
              args+=("$1")
              shift
              ;;
          esac
        done

        defaults=()
        if [ "$name_set" = false ]; then
          defaults+=(--name fedora)
        fi
        if [ "$image_set" = false ]; then
          defaults+=(--image registry.fedoraproject.org/fedora-toolbox:latest)
        fi

        exec ${pkgs.distrobox}/bin/distrobox create "''${defaults[@]}" "''${args[@]}"
        ;;

      enter|run|stop|rm|upgrade)
        if [ "$#" -gt 0 ]; then
          case "$1" in
            --container)
              if [ "$#" -lt 2 ]; then
                echo "Error: container name missing." >&2
                exit 2
              fi
              container="$2"
              shift 2
              ;;
            --container=*)
              container="''${1#*=}"
              shift
              ;;
          esac
        fi

        case "$command" in
          enter)
            if [ "$#" -eq 0 ]; then
              exec ${pkgs.distrobox}/bin/distrobox enter --name "$container"
            else
              exec ${pkgs.distrobox}/bin/distrobox enter --name "$container" -- "$@"
            fi
            ;;
          run)
            if [ "$#" -eq 0 ]; then
              echo "Error: command required." >&2
              exit 2
            fi
            exec ${pkgs.distrobox}/bin/distrobox enter --name "$container" -- "$@"
            ;;
          stop)
            exec ${pkgs.distrobox}/bin/distrobox stop "$container" "$@"
            ;;
          rm)
            exec ${pkgs.distrobox}/bin/distrobox rm "$container" "$@"
            ;;
          upgrade)
            exec ${pkgs.distrobox}/bin/distrobox upgrade "$container" "$@"
            ;;
        esac
        ;;

      list|ls)
        exec ${pkgs.distrobox}/bin/distrobox list "$@"
        ;;

      help|-h|--help)
        usage
        ;;

      *)
        echo "Unknown toolbox command: $command" >&2
        usage >&2
        exit 2
        ;;
    esac
  '';
in
{
  config = lib.mkIf config.nixora.features.containers.enable {
    environment.systemPackages = [ toolbox ];
  };
}
