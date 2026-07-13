output "serverconfigs" {
  value = [aws_instance.hyderabadinstances.id, aws_instance.hyderabadinstances.public_ip, aws_instance.hyderabadinstances.private_ip, aws_instance.hyderabadinstances.public_dns]
}
