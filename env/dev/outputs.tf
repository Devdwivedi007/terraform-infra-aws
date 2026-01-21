# VPC outputs
output "vpc_id" {
  value = module.dev_vpc.vpc_id
}

output "public_subnet_id" {
  value = module.dev_vpc.public_subnet_id
}

output "private_subnet_id" {
  value = module.dev_vpc.private_subnet_id
}

output "igw_id" {
  value = module.dev_vpc.igw_id
}

# EC2 outputs
output "ec2_instance_id" {
  value = module.dev_ec2.instance_id
}

output "ec2_public_ip" {
  value = module.dev_ec2.public_ip
}

output "ec2_private_ip" {
  value = module.dev_ec2.private_ip
}

# IAM outputs
output "iam_user_arn" {
  value = module.dev_iam.user_arn
}

output "iam_group_arn" {
  value = module.dev_iam.group_arn
}

output "iam_policy_arn" {
  value = module.dev_iam.policy_arn
}

# S3 outputs
output "s3_bucket_arn" {
  value = module.dev_s3.bucket_arn
}

output "s3_bucket_id" {
  value = module.dev_s3.bucket_id
}
