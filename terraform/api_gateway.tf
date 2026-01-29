resource "aws_api_gateway_rest_api" "api" {
  name = "kata-api"
}

# Dictionary
resource "aws_api_gateway_resource" "dictionary" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "dictionary"
}

resource "aws_api_gateway_method" "dictionary_any" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.dictionary.id
  http_method   = "ANY"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "dictionary" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.dictionary.id
  http_method = aws_api_gateway_method.dictionary_any.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.dictionary.invoke_arn
}

# Total
resource "aws_api_gateway_resource" "total" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "total"
}

resource "aws_api_gateway_method" "total_post" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.total.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "total" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.total.id
  http_method = aws_api_gateway_method.total_post.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.total.invoke_arn
}

# Nth-char
resource "aws_api_gateway_resource" "nth_char" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  parent_id   = aws_api_gateway_rest_api.api.root_resource_id
  path_part   = "nth-char"
}

resource "aws_api_gateway_method" "nth_char_post" {
  rest_api_id   = aws_api_gateway_rest_api.api.id
  resource_id   = aws_api_gateway_resource.nth_char.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "nth_char" {
  rest_api_id = aws_api_gateway_rest_api.api.id
  resource_id = aws_api_gateway_resource.nth_char.id
  http_method = aws_api_gateway_method.nth_char_post.http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.nth_char.invoke_arn
}

resource "aws_api_gateway_deployment" "deploy" {
  rest_api_id = aws_api_gateway_rest_api.api.id

  depends_on = [
    aws_api_gateway_integration.dictionary,
    aws_api_gateway_integration.total,
    aws_api_gateway_integration.nth_char
  ]
}
