resource "aws_s3_bucket" "s3_bucket" {
  bucket = "ishwar-gosavi-ansible-20260729"

  tags = {
    Name = "ansible-bucket"
  }
}