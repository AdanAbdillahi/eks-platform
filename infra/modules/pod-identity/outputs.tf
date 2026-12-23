output "role_arn" {
  description = "ARN of the IAM role linked to the service account via Pod Identity"
  value       = aws_iam_role.this.arn
}
