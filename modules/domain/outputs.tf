output "domain_name" {
  description = "ドメイン名"
  value       = var.domain_name
}

output "zone_id" {
  description = "Route53ホストゾーンID"
  value       = aws_route53_zone.main.zone_id
}

output "name_servers" {
  description = "Route53ネームサーバー"
  value       = aws_route53_zone.main.name_servers
}

output "certificate_arn" {
  description = "ACM証明書のARN"
  value       = aws_acm_certificate.main.arn
}

output "certificate_validation_arn" {
  description = "検証済みACM証明書のARN"
  value       = aws_acm_certificate_validation.main.certificate_arn
}
