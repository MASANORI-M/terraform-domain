output "alb_security_group_id" {
  description = "ALB用セキュリティグループID"
  value       = aws_security_group.alb.id
}

output "ec2_security_group_id" {
  description = "EC2用セキュリティグループID"
  value       = aws_security_group.ec2.id
}

output "alb_security_group_name" {
  description = "ALB用セキュリティグループ名"
  value       = aws_security_group.alb.name
}

output "ec2_security_group_name" {
  description = "EC2用セキュリティグループ名"
  value       = aws_security_group.ec2.name
}
