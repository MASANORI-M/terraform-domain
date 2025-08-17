output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "パブリックサブネットID"
  value       = module.vpc.public_subnet_ids
}

output "alb_dns_name" {
  description = "ALBのDNS名"
  value       = module.alb.alb_dns_name
}

output "ec2_instance_id" {
  description = "EC2インスタンスID"
  value       = module.ec2.instance_id
}

output "s3_bucket_name" {
  description = "S3バケット名"
  value       = module.s3.bucket_name
}

output "domain_name" {
  description = "ドメイン名"
  value       = module.domain.domain_name
}

output "certificate_arn" {
  description = "ACM証明書のARN"
  value       = module.domain.certificate_arn
}
