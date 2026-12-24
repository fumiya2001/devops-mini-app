resource "aws_iam_policy" "devops_ec2_policy" {
  name        = "devops-ec2-policy"
  description = "Policy for EC2 access"
  path        = "/"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
            "ecr:GetAuthorizationToken",
            "ecr:BatchCheckLayerAvailability",
            "ecr:BatchGetImage",
            "ecr:GetDownloadUrlForLayer"
        ]
        Resource = "*"
      }
    ]
  })
}



resource "aws_iam_role" "devops_ec2_role" {
  name = "devops-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        
        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"

    
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "devops_ec2_role_policy_attachment" {
  role       = aws_iam_role.devops_ec2_role.name
  policy_arn = aws_iam_policy.devops_ec2_policy.arn
}

resource "aws_iam_role_policy_attachment" "devops_ec2_ssm_attachment" {
  role       = aws_iam_role.devops_ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "devops_ec2_instance_profile" {
  name = "devops-ec2-instance-profile"
  role = aws_iam_role.devops_ec2_role.name
}