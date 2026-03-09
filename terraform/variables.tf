variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "cloudflare_api_token" {
  type      = string
  sensitive = true
}

variable "cloudflare_zone_id" {
  type = string
}

variable "ami_id" {
  type    = string
  default = "ami-027066fb16fc18634"
}

variable "ssh_pub_key_path" {
  type    = string
  default = "~/.ssh/id_ed25519.pub"
}
