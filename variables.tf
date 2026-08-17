variable "aws_region" {
  description = "AWS Region in which to create the resources."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name used to tag the AWS resources."
  type        = string
  default     = "nginx-app"
}

variable "vpc_cidr" {
  description = "IPv4 range for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "IPv4 range for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance size."
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Optional existing EC2 key pair name. Leave null and use Session Manager instead."
  type        = string
  default     = null
}

variable "ssh_allowed_cidr" {
  description = "Optional administrator IPv4 CIDR permitted to use SSH, for example 203.0.113.10/32. Leave null to disable SSH."
  type        = string
  default     = null
  nullable    = true
}
