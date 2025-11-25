resource "aws_s3_bucket" "example" {
  bucket = "opensentinel-test-bucket"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}