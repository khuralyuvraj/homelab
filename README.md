# homelab
## services
### [caddy — reverse proxy](./caddy/compose.yaml)
- routes requests to homelab services
- provides local https for services using the `hs.internal` domain
- uses caddy’s internal ca; client devices must trust its root certificate
### [cloudflared — remote access tunnel](./cloudflared/compose.yaml)
- provides access to selected homelab services when away from the local network
### [navidrome — music server](./navidrome/compose.yaml)
- self-hosted music streaming for my personal music library
### [technitium — dns and dhcp](./technitium/compose.yaml)
- provides local dns and dhcp services
#### dhcp
- configures clients to use technitium for dns
#### dns
- provides local hostnames for services, such as `https://dns.hs.internal`
- uses custom blocklists to filter dns requests
### [vaultwarden — password manager](./vaultwarden/compose.yaml)
- self-hosted password management, including support for totp codes

## quality-of-life tools
### [net-conf.sh](./net-conf.sh)
- simplifies enabling and disabling network configuration
### [ufw homelab app profile](./.ufw/homelab)
- keeps homelab firewall port rules organized
