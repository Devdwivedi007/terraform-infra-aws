output "user_arn" {
  value = aws_iam_user.this.arn
}

output "group_arn" {
  value = aws_iam_group.this.arn
}

output "policy_arn" {
  value = aws_iam_policy.this.arn
}
