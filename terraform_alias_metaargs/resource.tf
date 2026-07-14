
resource "aws_instance" "virginiainstances" {
  tags = {
    Name = "VirginiaServer"
  }
  ami               = "ami-03499a87bbb39a09a"
  instance_type     = "t3.micro"
  key_name          = "Ohio-kp"
  availability_zone = "us-east-2b"
  lifecycle {
    create_before_destroy = true
    prevent_destroy       = false
    ignore_changes        = [tags, ami, instance_type]
  }
}

resource "aws_instance" "hyderabadinstances" {
  provider = aws.hyderabad
  tags = {
    Name = "HyderabadServer"
  }
  ami               = "ami-0190f8fa615f91ed7"
  instance_type     = "t3.micro"
  key_name          = "HYD-KP"
  availability_zone = "ap-south-2c"
  lifecycle {
    create_before_destroy = true
    prevent_destroy       = false
    ignore_changes        = [tags, ami, instance_type]
  }
}

