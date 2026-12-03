resource "aws_iam_role" "example_readonly" {
  name = "org-readonly"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { AWS = "arn:aws:iam::858319267555:root" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "example_readonly" {
  role       = aws_iam_role.example_readonly.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}