variable "name" {
  description = "Name of EC2 instance"
  type        = string
}

variable "ami" {
  description = "AMI ID to launch"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where EC2 will launch"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for security group"
  type        = string
}

variable "key_name" {
  description = "SSH Key Pair name (optional)"
  type        = string
  default     = ""
}
