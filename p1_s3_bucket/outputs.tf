output "bucket_name" {
  description = "Nombre del bucket creado"
  value       = aws_s3_bucket.my_bucket.id
}

output "bucket_region" {
  description = "Región donde fue creado el bucket"
  value       = var.aws_region
}

output "uploaded_file_keys" {
  description = "Archivos cargados al bucket"
  value       = [for object in aws_s3_object.uploads_example : object.key]
}

output "bucket_console_url" {
  description = "URL del bucket en la consola"
  value       = "https://s3.console.aws.amazon.com/s3/buckets/${aws_s3_bucket.my_bucket.id}"
}