terraform {
  backend "s3" {
    bucket = "YOUR-TERRAFORM-STATE-BUCKET"
    key    = "flink-addons/terraform.tfstate"
    region = "us-east-1"
  }
}
