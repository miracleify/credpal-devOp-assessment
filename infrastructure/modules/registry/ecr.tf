resource "aws_ecr_repository" "app_repo" {
  name = var.ecr_repo_name

  force_delete  = true

  image_scanning_configuration {
    scan_on_push = true   # ✅ this allows Terraform to delete the repo even if it has images

  }

  tags = { Name = var.ecr_repo_name }
}

output "ecr_repo_url" {
  value = aws_ecr_repository.app_repo.repository_url
}
