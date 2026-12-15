# Dotfiles

[![CI](https://github.com/koloiyolo/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/koloiyolo/dotfiles/actions/workflows/ci.yml)

_NixOS at home._

Personal Linux configuration and Ansible automation for my development
machines and homelab. The setup includes Fedora and NixOS desktops, Debian
servers, Docker-based services, and a local LLM host.

## What's here

- Ansible playbooks and roles for personal devices and homelab maintenance.
- NixOS and Home Manager configuration deployment.
- [Docker]-based homelab services, including monitoring and Pi-hole.
- Local LLM deployment using [Strata] on Fedora.
- Shell and desktop configuration, including [GNOME].

## Requirements

- Python 3.13 or newer
- [uv]
- SSH access to the hosts you want to configure

Install the Python dependencies and Ansible collections:

```bash
uv sync
uv run ansible-galaxy collection install -r requirements.yml
```

The repository also includes a Nix development shell (`nix develop`) with
`uv` and `pre-commit`.

## Personal device setup

Update `ansible_user` in `inventory/personal.yml` to your local username.
Then run the playbook for your operating system.

### Fedora

```bash
uv run ansible-playbook -i inventory/personal.yml \
    --ask-become-pass -v \
    fedora_personal_device.yml
```

### NixOS

```bash
uv run ansible-playbook -i inventory/personal.yml \
    nix_personal_device.yml
```

## Local LLM host (Fedora)

The personal inventory includes an `llm` host group. The playbook configures
CUDA and deploys the Strata containers:

```bash
uv run ansible-playbook -i inventory/personal.yml \
    --ask-become-pass -v \
    fedora_deploy_llm.yml
```

## Homelab

The homelab inventory is `inventory/homelab.yml`. It defines two Proxmox
hosts and three Debian LXC containers for services. The playbooks cover initial
Debian user setup, routine server and Proxmox maintenance, SSH setup, Docker,
monitoring, Home Manager, and selected services such as Grafana and Pi-hole.

### Homelab overview

The service servers run in LXC containers: Grafana is on `host01`, while
Tailscale and Pi-hole are on `host02`.

```mermaid
graph TD
    control[Ansible controller]

    subgraph homelab[Homelab]
        subgraph host02[Proxmox host02 · .20]
            tailscale[tailscale_node · .253<br/>LXC · Tailscale]
            pihole[pihole · .254<br/>LXC · Pi-hole]
        end

        subgraph host01[Proxmox host01 · .10]
            grafana[grafana · .100<br/>LXC · Grafana]
        end
    end

    control -->|Ansible / SSH| host01
    control -->|Ansible / SSH| host02
    control -->|Ansible / SSH| grafana
    control -->|Ansible / SSH| tailscale
    control -->|Ansible / SSH| pihole
```

### First-time Debian setup

The initial playbook creates/configures the default user, so connect as root:

```bash
uv run ansible-playbook -i inventory/homelab.yml \
    -u root -e ansible_user=root --ask-pass \
    debian_server_first_setup.yml
```

### Maintenance and services

Run routine Debian/Proxmox maintenance and shared server setup:

```bash
uv run ansible-playbook -i inventory/homelab.yml \
    debian_server_maintenance.yml
```

Deploy configured application services separately:

```bash
uv run ansible-playbook -i inventory/homelab.yml \
    docker_server_services.yml
```

## Development and contributions

Install the dependencies and collections as described above, then run the
checks used by the repository's pre-commit hooks:

```bash
uv run ansible-config validate
uv run ansible-lint
```

For all configured hooks, install pre-commit and run:

```bash
pre-commit install
pre-commit run --all-files
```

CI runs the pre-commit hooks on pushes and pull requests to `main`.

## Helpful resources

- [NixOS on Proxmox LXC]
- [uv]
- [Docker]
- [Strata]

[Docker]: https://www.docker.com/
[GNOME]: https://www.gnome.org/
[NixOS on Proxmox LXC]: https://wiki.nixos.org/wiki/Proxmox_Virtual_Environment#LXC
[Strata]: https://github.com/Niko1221/Strata
[uv]: https://docs.astral.sh/uv/
