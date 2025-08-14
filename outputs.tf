output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.calculator_app.public_ip
}

output "calculator_url" {
  description = "URL to access the calculator app"
  value       = "http://${aws_instance.calculator_app.public_ip}/index.html"
}