data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "main" {
  bucket = "${var.bucket_name_prefix}-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name = "bucket-main"
  }
}

resource "aws_s3_bucket_versioning" "main" {
  bucket = aws_s3_bucket.main.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    id     = "archive-after-90-days"
    status = "Enabled"

    filter {}

    transition {
      days          = 90
      storage_class = "GLACIER"
    }
  }
}
