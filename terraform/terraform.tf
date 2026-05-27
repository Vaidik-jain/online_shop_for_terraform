terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.44.0"
    }
  }
  backend "s3" {
    bucket = "vj-tf-task-bucket"
    key = "terraform.tfstate"
    region = "eu-west-1"
    dynamodb_table = "vj-tf-task-table"

    
  }
}