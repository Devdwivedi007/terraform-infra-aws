variable "cidr_block" {
  description = "VPC ka IP range"
  type        = string
}

variable "name" {
  description = "VPC ka name"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet ka IP range"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Private subnet ka IP range"
  type        = string
}
