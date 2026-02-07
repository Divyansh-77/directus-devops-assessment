output "instance_public_ip" {
  description = "Public IP of the Directus server"
  value       = aws_instance.directus_server.public_ip
}

output "instance_id" {
  description = "Instance ID"
  value       = aws_instance.directus_server.id
}

output "directus_url" {
  description = "Directus application URL"
  value       = "http://${aws_instance.directus_server.public_ip}:8055"
}

output "private_key" {
  description = "Private SSH key for server access"
  value       = tls_private_key.ssh_key.private_key_pem
  sensitive   = true
}
