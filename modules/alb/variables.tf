variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "パブリックサブネットID"
  type        = list(string)
}

variable "security_group_id" {
  description = "ALB用セキュリティグループID"
  type        = string
}

variable "certificate_arn" {
  description = "ACM証明書のARN"
  type        = string
}

variable "tags" {
  description = "リソースに付与するタグ"
  type        = map(string)
  default     = {}
}
