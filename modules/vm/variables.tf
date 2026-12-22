variable "compartment_id" {
  description = "OCI compartment OCID"
  type        = string
}

variable "name" {
  description = "VM display name"
  type        = string
  default     = "k3s-server"
}

variable "subnet_id" {
  description = "OCID of the subnet for the VM"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for the ubuntu user"
  type        = string

  validation {
    condition     = can(regex("^(ssh-ed25519|ssh-rsa|ecdsa-)", var.ssh_public_key))
    error_message = "Set ssh_public_key in terraform.tfvars to your public key (the contents of your .pub file)."
  }
}
