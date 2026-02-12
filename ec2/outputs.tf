output "jenkins_public_ip" {
  value = aws_eip.jenkins_eip.public_ip
}

output "jenkins_volume_id" {
  value = aws_ebs_volume.jenkins_data.id
}
