terraform {
  required_providers {
    tls   = { source = "hashicorp/tls" }
    local = { source = "hashicorp/local" }
  }
}

resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_sensitive_file" "private_key" {
  content         = tls_private_key.ssh_key.private_key_pem
  filename        = "${path.module}/id_rsa"
  file_permission = "0600"
}

output "public_key" {
  value = tls_private_key.ssh_key.public_key_openssh
}