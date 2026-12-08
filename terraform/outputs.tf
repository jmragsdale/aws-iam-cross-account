output "role_arn" {
  value       = aws_iam_role.app_readonly.arn
  description = "ARN of the cross-account read-only role"
}

output "permission_boundary" {
  value       = aws_iam_policy.boundary.arn
  description = "Permission boundary attached to the role"
}

output "access_analyzer" {
  value       = aws_accessanalyzer_analyzer.account.arn
  description = "IAM Access Analyzer for the account"
}
