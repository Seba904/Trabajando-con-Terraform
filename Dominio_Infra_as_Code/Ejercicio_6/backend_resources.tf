# El bucket de S3

resource "aws_s3_bucket" "state_bucket" {
	bucket = "terraform-state-blopez"
}

# Habilitar versionado (seguridad ante errores)

resource "aws_s3_bucket_versioning" "state_ver" {
	bucket = aws_s3_bucket.state_bucket.id
	versioning_configuration {
		status = "Enabled"
	}
  depends_on = [aws_s3_bucket.state_bucket]
}

# La tabla de DynamoDB para el lock

resource "aws_dynamodb_table" "state_lock" {
	name = "terraform-lock-table"
	billing_mode = "PAY_PER_REQUEST"
	hash_key = "LockID"

	attribute {
		name = "LockID"
		type = "S"
	}
}
