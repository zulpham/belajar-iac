resource "aws_dynamodb_table" "orders" {
  name         = "orders-tf"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "customer_id"

  attribute {
    name = "customer_id"
    type = "S"
  }
}
