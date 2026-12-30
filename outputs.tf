output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.alc-s3.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.alc-s3.arn
}

output "iam_policy_arn" {
  description = "ARN of the custom S3 access IAM policy"
  value       = aws_iam_policy.s3_developer_access.arn
}

output "iam_group_name" {
  description = "Name of the IAM group"
  value       = aws_iam_group.developer_group.name
}

output "iam_user_name" {
  description = "Name of the IAM user"
  value       = aws_iam_user.developer.name
}

output "iam_user_arn" {
  description = "ARN of the IAM user"
  value       = aws_iam_user.developer.arn
}
