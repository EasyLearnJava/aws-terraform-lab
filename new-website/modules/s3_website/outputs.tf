output "website_url" {
  value = aws_s3_bucket_website_configuration.this.website_endpoint
}

output "website_bucket_arn" {
  value = aws_s3_bucket.this.arn
}