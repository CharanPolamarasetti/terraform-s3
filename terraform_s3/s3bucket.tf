resource "aws_s3_bucket" "s3" {
  bucket = "devops.lakshmi.1983"
}

resource "aws_s3_bucket_versioning" "bucketversion" {
  bucket = aws_s3_bucket.s3.id

  versioning_configuration {
    status = "Enabled"
  }
}
