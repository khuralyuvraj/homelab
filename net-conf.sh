#!/bin/bash

sudo cp .ufw/* /etc/ufw/applications.d

#add to .zshrc to easily delete or reinstate the ufw rules with `homelab-ufw delete`|`homelab-ufw`
homelab-ufw() {
  action="$1"
  target_ip="192.168.1.0/24"
  tunnel_ip="10.0.0.1"

  ufw_lan_ports=(
    sshd
    dns
  )

  ufw_tunnel_ports=(
    rprox
    sshd
    dns
    music
    passmgr
  )

  for server in "${ufw_lan_ports[@]}"; do
    sudo ufw $action allow from $target_ip to any app $server
  done

  for server in "${ufw_tunnel_ports[@]}"; do
    sudo ufw $action allow from $tunnel_ip to any app $server
  done

  sudo ufw $action allow from 10.0.0.2 to any port 5380 proto tcp
  sudo ufw $action allow from 0.0.0.0/32 to any app dhcp
}
