provider "aws" {
  region = var.region
}

resource "aws_ecr_repository" "devops_mini_app" {
  name                 = "devops-mini-app"
  image_tag_mutability = "IMMUTABLE"
  encryption_configuration {
    encryption_type = "AES256"
  }

  image_scanning_configuration {
    scan_on_push = true
  }
}