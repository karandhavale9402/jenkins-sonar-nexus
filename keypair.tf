################################################################################
# Create SSH key pair named "terraform" from a local public key, provided value,
# or a generated keypair when needed.
################################################################################

locals {
  # Try to read the public key from file only if a path was provided and reading it won't error
  public_key_from_file = var.public_key_path != "" && can(file(var.public_key_path)) ? file(var.public_key_path) : ""

  # Final public key: prefer explicit var.public_key, then the file contents
  public_key_final = var.public_key != "" ? var.public_key : local.public_key_from_file
}

# If no public key was provided and the user wants Terraform to create the keypair,
# generate a private key locally and use its public key.
resource "tls_private_key" "generated" {
  count     = var.create_keypair && local.public_key_final == "" ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "terraform" {
  count    = var.create_keypair ? 1 : 0
  key_name = "terraform"

  # Use provided public key, else file contents, else generated public key
  public_key = local.public_key_final != "" ? local.public_key_final : (length(tls_private_key.generated) > 0 ? tls_private_key.generated[0].public_key_openssh : "")
}

# If we generated a private key, persist it to a file so the user can use it to SSH
resource "local_file" "generated_private_key" {
  count           = length(tls_private_key.generated) > 0 ? 1 : 0
  content         = tls_private_key.generated[0].private_key_pem
  filename        = var.generated_private_key_path
  file_permission = "0600"
}

output "generated_private_key_path" {
  value       = length(local_file.generated_private_key) > 0 ? local_file.generated_private_key[0].filename : ""
  description = "Path to the generated private key (if Terraform created one)."
}
