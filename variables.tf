variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "iam_user_name" {
  description = "Name of the IAM user to create and add to the developer group"
  type        = string
  default     = "yogesh"
}

variable "iam_group_name" {
  description = "Name of the IAM group for S3 bucket access"
  type        = string
  default     = "developer-group"
}

variable "iam_policy_name" {
  description = "Name of the custom IAM policy granting scoped S3 access"
  type        = string
  default     = "developer-s3-access-policy"
}
