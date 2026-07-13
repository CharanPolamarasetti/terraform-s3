resource "aws_instance" "hyderabadinstances" {
  provider = aws.hyderabad
  tags = {
    Name = "HyderabadServer"
  }
  ami               = "ami-0190f8fa615f91ed7"
  instance_type     = "t3.micro"
  key_name          = "HYD-KP"
  availability_zone = "ap-south-2c"
}
