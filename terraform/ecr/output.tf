output "devops_ecr_repository_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.devops_mini_app.repository_url
}

output "devops_ecr_repository_arn" {
  description = "ECR repository ARN"
  value       = aws_ecr_repository.devops_mini_app.arn
}

output "github_actions_ecr_role_arn" {
  description = "IAM Role ARN for GitHub Actions"
  value       = aws_iam_role.devops_ecr_role.arn
}