resource "aws_iam_user" "wazuh" {
  name = "wazuh-reader"
}

resource "aws_iam_user_policy" "wazuh" {
  name = "lecture-logs"
  user = aws_iam_user.wazuh.name
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject", "s3:ListBucket"]
      Resource = [aws_s3_bucket.logs.arn, "${aws_s3_bucket.logs.arn}/*"]
    }]
  })
}
