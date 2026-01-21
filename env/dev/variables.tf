# AWS
variable "aws_region" {
  type = string
}

# VPC
variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

# EC2
variable "ec2_ami" {
  type = string
}

variable "ec2_instance_type" {
  type = string
}

variable "ec2_key_name" {
  type = string
}

# IAM
variable "iam_user_name" {
  type = string
}

variable "iam_group_name" {
  type = string
}

variable "iam_policy_name" {
  type = string
}

# S3
variable "s3_bucket_name" {
  type = string
}

variable "s3_enable_versioning" {
  type = bool
}
