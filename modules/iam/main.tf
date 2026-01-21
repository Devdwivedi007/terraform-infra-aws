# IAM Group
resource "aws_iam_group" "this" {
  name = var.group_name
}

# IAM User
resource "aws_iam_user" "this" {
  name = var.user_name
}

# Add user to group
resource "aws_iam_user_group_membership" "this" {
  user = aws_iam_user.this.name
  groups = [aws_iam_group.this.name]
}

# IAM Policy (Optional: simple S3 read access)
resource "aws_iam_policy" "this" {
  name        = var.policy_name
  description = "Simple policy to access S3"
  policy      = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action   = ["s3:ListBucket", "s3:GetObject"],
        Effect   = "Allow",
        Resource = "*"
      }
    ]
  })
}

# Attach Policy to Group
resource "aws_iam_group_policy_attachment" "this" {
  group      = aws_iam_group.this.name
  policy_arn = aws_iam_policy.this.arn
}
