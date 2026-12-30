# Least-privilege S3 policy document referencing the existing aws_s3_bucket.alc-s3 resource
data "aws_iam_policy_document" "s3_developer_access" {
  statement {
    sid       = "AllowListBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.alc-s3.arn]
  }

  statement {
    sid    = "AllowReadWriteObjects"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
    ]
    resources = ["${aws_s3_bucket.alc-s3.arn}/*"]
  }
}

# 1. Custom IAM Policy
resource "aws_iam_policy" "s3_developer_access" {
  name        = var.iam_policy_name
  path        = var.iam_path
  description = "Least-privilege S3 policy allowing ListBucket, GetObject, and PutObject on ${aws_s3_bucket.alc-s3.bucket} only."
  policy      = data.aws_iam_policy_document.s3_developer_access.json

  tags = {
    Name        = var.iam_policy_name
    Environment = "Prod"
    ManagedBy   = "Terraform"
  }
}

# 2. IAM Group
resource "aws_iam_group" "developer_group" {
  name = var.iam_group_name
  path = var.iam_path
}

# 3. Attach IAM Policy to IAM Group (never directly to the user)
resource "aws_iam_group_policy_attachment" "developer_group_s3" {
  group      = aws_iam_group.developer_group.name
  policy_arn = aws_iam_policy.s3_developer_access.arn
}

# 4. IAM User
resource "aws_iam_user" "developer" {
  name = var.iam_user_name
  path = var.iam_path

  tags = {
    Name        = var.iam_user_name
    Environment = "Prod"
    ManagedBy   = "Terraform"
  }
}

# 5. Add IAM User to IAM Group
resource "aws_iam_user_group_membership" "developer_membership" {
  user   = aws_iam_user.developer.name
  groups = [aws_iam_group.developer_group.name]
}