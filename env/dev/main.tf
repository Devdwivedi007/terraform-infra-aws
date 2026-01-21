# VPC Module 
module "dev_vpc" {
  source             = "../../modules/vpc"
  cidr_block         = var.vpc_cidr
  name               = "dev-vpc"
  public_subnet_cidr = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
}

# EC2 Module 
module "dev_ec2" {
  source        = "../../modules/ec2"
  name          = "dev-webserver"
  ami           = var.ec2_ami
  instance_type = var.ec2_instance_type
  subnet_id     = module.dev_vpc.public_subnet_id
  vpc_id        = module.dev_vpc.vpc_id
  key_name      = var.ec2_key_name
}

# IAM Module 
module "dev_iam" {
  source      = "../../modules/iam"
  group_name  = var.iam_group_name
  user_name   = var.iam_user_name
  policy_name = var.iam_policy_name
}

# S3 Module 
module "dev_s3" {
  source            = "../../modules/s3"
  bucket_name       = var.s3_bucket_name
  enable_versioning = var.s3_enable_versioning
}
