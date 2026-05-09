# aws-vpn-scripts

Connection scripts, NetworkManager plugin, and systemd services for
[AWS Client VPN](https://docs.aws.amazon.com/vpn/latest/clientvpn-admin/what-is.html) on Linux.

Part of the aws-vpn ecosystem:
- **[openvpn-aws](https://github.com/addadi/openvpn-aws)** — Patched OpenVPN binary (large SAML token support)
- **[aws-vpn-saml](https://github.com/addadi/aws-vpn-saml)** — SAML authentication helper (Go)
- **aws-vpn-scripts** — This repo. Bash scripts, NM plugin, systemd services

## Components

### Scripts
- `awsvpn` — Main connection script (SAML auth, OpenVPN lifecycle, watchdog)
- `awsvpn-monitor` — Network-resilient VPN monitor
- `aws-vpn-multivpn-up` — OpenVPN `--up` script (runs as root, configures routes/DNS)
- `50-aws-vpn-multivpn-dispatcher` — NetworkManager dispatcher (WireGuard coexistence)
- `awsvpn-config` — Configuration management
- `awsvpn-log` / `awsvpn-analyze` — Structured logging and pattern analysis

### NetworkManager Plugin
D-Bus VPN service (`nm-awsvpn-service`) that integrates with NetworkManager.
Enables `nmcli connection up/down` for AWS VPN.

### Systemd
- `awsvpn.service` — Main VPN service (user service, `Type=notify`)
- `awsvpn-monitor.service` — Auto-coordinated monitor
- `awsvpn-openvpn` — systemd-tmpfiles config for OpenVPN
- `50-awsvpn-openvpn.rules` — udev rules

### Config
- `dns-domains.conf` — DNS domains to route through AWS VPN (one per line, `~` prefix)
- `wg-routes.conf` — Networks behind WireGuard tunnel (excluded from AWS routes)

## Install

```bash
make install
```

Or with a prefix:
```bash
make install DESTDIR=/tmp/pkg PREFIX=/usr
```

## Requirements

- `openvpn-aws` (patched OpenVPN)
- `aws-vpn-saml` (SAML helper)
- `ncat` (from nmap, for management interface)
- `jq` (JSON processing)
- `NetworkManager` (optional, for NM integration)
- `systemd` (for service management)

## License

MIT
