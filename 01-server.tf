resource "hcloud_ssh_key" "main" {
  count      = var.ssh_public_key != null ? 1 : 0
  name       = var.ssh_key_name
  public_key = var.ssh_public_key
}

resource "hcloud_server" "srv1" {
  name        = var.serverName
  image       = local.image_map[var.imageType]
  server_type = local.server_map[var.serverType]
  location    = local.location_map[var.serverLocation]

  ssh_keys = concat(hcloud_ssh_key.main[*].id, var.extra_ssh_keys)

  public_net {
    ipv4_enabled = var.public_net.ipv4_enabled
    ipv6_enabled = var.public_net.ipv6_enabled
  }

}

