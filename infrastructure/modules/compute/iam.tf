# 🏷 Single IAM Role for EC2 + CloudWatch + ECR access
resource "aws_iam_role" "cloudwatch_role" {
  name = "credpal-cloudwatch-role"  # rename to avoid conflicts

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect    = "Allow",
      Principal = { Service = "ec2.amazonaws.com" },
      Action    = "sts:AssumeRole"
    }]
  })
}

# 📜 Attach CloudWatch + ECR policies to the IAM role
resource "aws_iam_role_policy" "cloudwatch_policy" {
  name = "cloudwatch-ecr-policy"
  role = aws_iam_role.cloudwatch_role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "cloudwatch:PutMetricData",
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "ec2:DescribeInstances",
          "iam:PassRole",
          "cloudwatch:PutDashboard"
        ],
        Resource = "*"
      },
      {
        Effect = "Allow",
        Action = [
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:DescribeRepositories",
          "ecr:ListImages",
          "ecr:PutImage"
        ],
        Resource = "*"
      }
    ]
  })
}

# 🧾 EC2 Instance Profile for the role
resource "aws_iam_instance_profile" "cloudwatch_profile" {
  name = "credpal-cloudwatch-instance-profile"
  role = aws_iam_role.cloudwatch_role.name
}

# 👤 IAM User for GitHub Actions (optional)
resource "aws_iam_user" "github_actions_user" {
  name = "credpal-github-actions-ecr-user"
}

# 🔐 Attach ECR access to GitHub Actions user
resource "aws_iam_user_policy" "github_ecr_policy" {
  name = "credpal-github-actions-ecr-access"
  user = aws_iam_user.github_actions_user.name

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Action = [
        "ecr:GetAuthorizationToken",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer",
        "ecr:DescribeRepositories",
        "ecr:ListImages",
        "ecr:PutImage"
      ],
      Resource = "*"
    }]
  })
}

# ⬆ Outputs for other modules
output "cloudwatch_iam_role_arn" {
  value = aws_iam_role.cloudwatch_role.arn
}

output "cloudwatch_instance_profile_name" {
  value = aws_iam_instance_profile.cloudwatch_profile.name
}

output "github_actions_user_name" {
  value = aws_iam_user.github_actions_user.name
}