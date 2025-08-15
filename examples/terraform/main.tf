provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-unique-bucket-name"
  acl    = "private"
}

resource "aws_instance" "my_instance" {
  ami           = "ami-0c55b159cbfafe1f0" # Replace with a valid AMI ID
  instance_type = "t2.micro"

  tags = {
    Name = "MyInstance"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "instance_id" {
  value = aws_instance.my_instance.id
}