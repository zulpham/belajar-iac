resource "aws_instance" "lab" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.lab.id]
  iam_instance_profile        = aws_iam_instance_profile.lab_ec2.name
  key_name                    = "lab-key"
}
resource "aws_iam_role" "lab_ec2" {
  name = "lab-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_instance_profile" "lab_ec2" {
  name = "lab-ec2-profile"
  role = aws_iam_role.lab_ec2.name
}
