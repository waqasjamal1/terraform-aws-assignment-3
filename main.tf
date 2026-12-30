provider "aws" {
  region = "us-east-1"
}

# 1. EC2 Instance
resource "aws_instance" "my_ec2" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Assignment-EC2"
  }
}

# 2. MySQL RDS Instance
resource "aws_db_instance" "my_rds" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name              = "mydb"
  username             = "admin"
  password             = "Password123!"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true
}

# 3. S3 Bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "waqasjamal1-terraform-assignment-3-bucket"

  tags = {
    Name = "Terraform-Assignment-S3"
  }
}
