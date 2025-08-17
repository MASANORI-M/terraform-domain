output "instance_id" {
  description = "EC2インスタンスID"
  value       = aws_instance.main.id
}

output "instance_arn" {
  description = "EC2インスタンスARN"
  value       = aws_instance.main.arn
}

output "public_ip" {
  description = "EC2インスタンスのパブリックIP"
  value       = aws_instance.main.public_ip
}

output "private_ip" {
  description = "EC2インスタンスのプライベートIP"
  value       = aws_instance.main.private_ip
}

output "availability_zone" {
  description = "EC2インスタンスのアベイラビリティゾーン"
  value       = aws_instance.main.availability_zone
}
