resource "aws_s3_bucket" "example" {
  bucket = "opensentinel-test-bucket"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
    test_tag    = "test_value"
    test_tag2   = "test_value2"
  }
}

resource "aws_s3_bucket_versioning" "example" {
  bucket = aws_s3_bucket.example.id
  versioning_configuration {
    status = "Enabled"
  }
}