resource "hcloud_volume" "main" {
  count = var.createVolume ? 1 : 0
  name = var.volumeName
  size = var.volumeSize
  server_id = hcloud_server.srv1.id
  automount = true
  format = "ext4"
}
  
