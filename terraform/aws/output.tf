output "web_instance_ip" {
    description = "EC2 instance IP"
    value       = aws_instance.web_server.public_ip
}

output "db_instance_ip" {
    description = "EC2 instance IP"
    value       = aws_instance.db_server.private_ip
}

output "web_instance_id" {
    description = "Web server instance ID"
    value       = aws_instance.web_server.id
}

output "db_instance_id" {
    description = "Database server instance ID"
    value       = aws_instance.db_server.id
}

output "ansible_ssm_bucket" {
    value = aws_s3_bucket.ansible_ssm.bucket
}