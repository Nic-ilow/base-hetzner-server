### Server Variables
variable "serverName" {
  type = string
  description = "Name of the server of Hetzner"
}

variable "serverLocation" {
  type = string
  description = "Where should the server be located"
  default = "Helsinki"
}

variable "serverType" {
  type = string
  description = "What type of Hetzner server to deploy"
  default = "SmallAMD"
}

variable "imageType" {
  type = string
  description = "Image name for the Hetzner server"
  default = "Ubuntu"
}

variable "public_net" {
  type = object({
    ipv4_enabled = bool
    ipv6_enabled = bool
  })

  default = {
    ipv4_enabled = true
    ipv6_enabled = true
  }

  validation {
    condition = var.public_net.ipv4_enabled || var.public_net.ipv6_enabled
    error_message = "At least one of ipv4 or ipv6 must be enabled"
  }
}

variable "ssh_key_name" {
  type        = string
  description = "Name to identify the SSH key in Hetzner. Only used when ssh_public_key is provided"
  default     = null
}

variable "ssh_public_key" {
  type        = string
  description = "Public key content (e.g. from ~/.ssh/id_ed25519.pub) to upload to Hetzner. This does not generate a key pair — you must create one locally first. If omitted, the server is still accessible via the Hetzner web console"
  default     = null
}

variable "extra_ssh_keys" {
  type        = list(string)
  description = "List of existing Hetzner SSH key IDs or names to also attach to the server. These must already exist in your Hetzner account"
  default     = []
}

### Volume Variables
variable "createVolume" {
  type = bool 
  description = "Determines whether or not we create a volume to auto-mount"
  default = true
}

variable "volumeName" {
  type = string
  description = "Name of the volume resource to create"
}

variable "volumeSize" {
  type = number 
  description = "Size (in Gb) of the volume"
  default = 50

  validation {
    condition = var.volumeSize > 2 && var.volumeSize < 2048
    error_message = "The volumeSize value must be within 2 and 2048 Gb"
  }
}
  
