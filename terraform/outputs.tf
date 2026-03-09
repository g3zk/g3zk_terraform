output "web_server_ip" {
  value = aws_instance.web.public_ip
}

output "app_server_ip" {
  value = aws_instance.app.public_ip
}

output "web_domain" {
  value = aws_route53_record.web_record.name
}