output "server_id" {
  value = hcloud_server.srv1.id
}

output "server_name" {
  value = hcloud_server.srv1.name
}

output "server_ipv4" {
  value = hcloud_server.srv1.ipv4_address
}

output "server_ipv6" {
  value = hcloud_server.srv1.ipv6_address
}

output "server_status" {
  value = hcloud_server.srv1.status
}

output "volume_id" {
  value = var.createVolume ? hcloud_volume.main[0].id : null
}
