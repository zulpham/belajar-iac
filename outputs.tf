output "bucket_name" {
  value = aws_s3_bucket.main.bucket
}

output "instance_public_ip" {
  value = aws_instance.lab.public_ip
}

output "instance_id" {
  value = aws_instance.lab.id
}
