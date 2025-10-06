terraform {
  backend "s3" {
    bucket = "my-terraform-states-management-kiki-usprod"  # your bucket name
    key    = "envs/dev/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
  }
}

