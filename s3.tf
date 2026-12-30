resource "aws_s3_bucket" "alc-s3" {
  bucket = "alc-prod-bucket"
  region = var.aws_region

  tags = {
    Name        = "prod-app"
    Environment = "Prod"
  }
}
