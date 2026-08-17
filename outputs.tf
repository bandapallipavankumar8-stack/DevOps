output "website_url" {
  description = "Open this URL after Terraform finishes."
  value       = "http://${aws_instance.web.public_ip}"
}

output "instance_id" {
  description = "Use this ID with AWS Systems Manager Session Manager."
  value       = aws_instance.web.id
}

output "vpc_id" {
  value = aws_vpc.app.id
}
