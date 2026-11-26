output "instance_public_ip" {
  value = aws_instance.jenkins.public_ip
}

output "jenkins_url" {
  value = "http://${aws_instance.jenkins.public_ip}:8080"
}

output "ssh_command" {
  value = "ssh -i newmumbai.pem ubuntu@${aws_instance.jenkins.public_ip}"
}