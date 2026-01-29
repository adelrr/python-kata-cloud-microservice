resource "aws_dynamodb_table" "dictionary" {
  name         = "dictionary"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "word"

  attribute {
    name = "word"
    type = "S"
  }
}
