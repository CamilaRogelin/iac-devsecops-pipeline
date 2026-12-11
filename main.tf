provider "aws" {
 region     = "us-east-1"
access_key = "AKIAIOSFODNN7EXAMPLE"
}

resource "aws_s3_bucket" "dados_clientes" {
  bucket = "empresa-dados-clientes-prod-2026"

  tags = {
    Name = "BucketDadosClientes"
    Environment = "Production"
    Owner = "sre-team@empresa.com"
  }
}

resource "aws_s3_bucket_public_access_block" "bloqueio_publico" {
  bucket = aws_s3_bucket.dados_clientes.id

  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "criptografia" {
  bucket = aws_s3_bucket.dados_clientes.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
