terraform {
  backend "s3" {
    bucket         = "wasim-terraform-state-unique-2026"
    key            = "ec2/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
