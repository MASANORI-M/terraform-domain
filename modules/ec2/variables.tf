variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "サブネットID"
  type        = string
}

variable "security_group_id" {
  description = "EC2用セキュリティグループID"
  type        = string
}

variable "ami_id" {
  description = "EC2インスタンスのAMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2インスタンスタイプ"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2キーペア名"
  type        = string
  default     = ""
}

variable "root_volume_size" {
  description = "ルートボリュームサイズ（GB）"
  type        = number
  default     = 8
}

variable "target_group_arn" {
  description = "ALBターゲットグループのARN"
  type        = string
}

variable "tags" {
  description = "リソースに付与するタグ"
  type        = map(string)
  default     = {}
}
