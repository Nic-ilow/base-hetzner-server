# Hetzner Server Module

A Terraform module that provisions a Hetzner Cloud server with optional SSH key management and volume attachment.

## Usage

### Minimal

```hcl
module "server" {
  source     = "git::https://github.com/youruser/hetzner-server.git?ref=v1.0.0"
  serverName = "my-server"
  volumeName = "my-volume"
}
```

### With SSH key and custom config

```hcl
module "server" {
  source         = "git::https://github.com/youruser/hetzner-server.git?ref=v1.0.0"
  serverName     = "web-prod-1"
  serverLocation = "Falkenstein"
  serverType     = "MediumAMD"
  imageType      = "Debian"

  ssh_key_name   = "deploy-key"
  ssh_public_key = file("~/.ssh/id_ed25519.pub")
  extra_ssh_keys = ["existing-key-name"]

  createVolume = true
  volumeName   = "data"
  volumeSize   = 100
}
```

### Without SSH (console access only)

```hcl
module "server" {
  source     = "git::https://github.com/youruser/hetzner-server.git?ref=v1.0.0"
  serverName = "temp-server"
  volumeName = "temp-vol"
}
```

If no SSH key is provided, the server is still accessible via the [Hetzner web console](https://console.hetzner.cloud/).

## Variables

| Name | Type | Default | Required | Description |
|------|------|---------|----------|-------------|
| `serverName` | `string` | — | yes | Name of the server in Hetzner |
| `serverLocation` | `string` | `"Helsinki"` | no | Server location (`Helsinki`, `Falkenstein`, `Nuremberg`, `Ashburn`, `Hillsboro`, `Singapore`) |
| `serverType` | `string` | `"SmallAMD"` | no | Server size (`SmallAMD`, `SmallAmpere`, `MediumAMD`, `MediumAmpere`, `LargeAMD`, `LargeAmpere`, `SuperAMD`, `SuperAmpere`) |
| `imageType` | `string` | `"Ubuntu"` | no | OS image (`Ubuntu`, `Fedora`, `Debian`, `openSUSE`, `Rocky`, `Alma`, `CentOS`) |
| `public_net` | `object` | `{ ipv4_enabled = true, ipv6_enabled = true }` | no | IPv4/IPv6 configuration. At least one must be enabled |
| `ssh_key_name` | `string` | `null` | no | Name to identify the uploaded SSH key in Hetzner |
| `ssh_public_key` | `string` | `null` | no | Public key content to upload. Does not generate a key pair — create one locally first |
| `extra_ssh_keys` | `list(string)` | `[]` | no | Existing Hetzner SSH key IDs or names to attach |
| `createVolume` | `bool` | `true` | no | Whether to create and attach a volume |
| `volumeName` | `string` | — | yes | Name of the volume |
| `volumeSize` | `number` | `50` | no | Volume size in GB (must be between 2 and 2048) |

## Outputs

| Name | Description |
|------|-------------|
| `server_id` | ID of the created server |
| `server_name` | Name of the created server |
| `server_ipv4` | Public IPv4 address |
| `server_ipv6` | Public IPv6 address |
| `server_status` | Server status |
| `volume_id` | ID of the created volume (null if volume not created) |
