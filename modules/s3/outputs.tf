output "bucket_name" {
  description = "S3バケット名"
  value       = aws_s3_bucket.main.bucket
}

output "bucket_arn" {
  description = "S3バケットARN"
  value       = aws_s3_bucket.main.arn
}

output "bucket_id" {
  description = "S3バケットID"
  value       = aws_s3_bucket.main.id
}

output "bucket_region" {
  description = "S3バケットリージョン"
  value       = aws_s3_bucket.main.region
}
