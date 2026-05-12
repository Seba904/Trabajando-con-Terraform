output "ec2-instance-id" {
  value = aws_instance.web_server.id
}

output "ec2-instance-dns" {
  value = aws_instance.web_server.public_dns
}

output "public_ip" {
  value = aws_instance.web_server.public_ip
}