resource "aws_iam_role" "lambda_role" {
  name = "lambda-role"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_lambda_function" "dictionary" {
  function_name = "dictionary"
  filename      = "../lambdas/dictionary/dictionary.zip"
  handler       = "lambda_function.handler"
  runtime       = "python3.9"
  role          = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "total" {
  function_name = "total"
  filename      = "../lambdas/total/total.zip"
  handler       = "lambda_function.handler"
  runtime       = "python3.9"
  role          = aws_iam_role.lambda_role.arn
}

resource "aws_lambda_function" "nth_char" {
  function_name = "nth-char"
  filename      = "../lambdas/nth_char/nth_char.zip"
  handler       = "lambda_function.handler"
  runtime       = "python3.9"
  role          = aws_iam_role.lambda_role.arn
}
