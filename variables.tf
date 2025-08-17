variable "aws_region" {
  description = "AWSリージョン"
  type        = string
  default     = "ap-northeast-1"
}

variable "environment" {
  description = "環境名"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPCのCIDRブロック"
  type        = string
  default     = "192.168.0.0/16"
}

variable "availability_zones" {
  description = "使用するアベイラビリティゾーン"
  type        = list(string)
  default     = ["ap-northeast-1a", "ap-northeast-1c"]
}

variable "domain_name" {
  description = "ドメイン名"
  type        = string
  default     = "example.com"
}

variable "ec2_ami_id" {
  description = "EC2インスタンスのAMI ID"
  type        = string
  default     = "ami-0d52744d6551d851e" # Amazon Linux 2023 AMI for ap-northeast-1
}