terraform {
  # Al principio dejamos esto comentado porque el bucket aún no existe
  # backend "s3" {
  #  bucket         = "terraform-state-blopez" # El mismo nombre de arriba
  #  key            = "terraform.tfstate"
  #  region         = "us-east-1"
  #  dynamodb_table = "terraform-lock-table"
  #  encrypt        = true
  # }
}
