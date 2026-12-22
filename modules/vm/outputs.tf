output "public_ip" {
  description = "Public IP of the VM"
  value       = oci_core_instance.this.public_ip
}
