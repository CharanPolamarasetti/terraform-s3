resource "aws_instance" "sampleinstance" {
  tags = {
    Name = "TerraformInstance"
  }
  ami                    = "ami-03499a87bbb39a09a"
  instance_type          = "m7i-flex.large"
  key_name               = "Ohio-kp"
  availability_zone      = "us-east-2c"
  vpc_security_group_ids = [aws_security_group.mysg.id]
}

resource "aws_security_group" "mysg" {
  name        = "ohiosg"
  description = "This is the security group created via terraform"

  ingress {
    protocol    = "tcp"
    from_port   = "22"
    to_port     = "22"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol    = "tcp"
    from_port   = "1983"
    to_port     = "2013"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    protocol    = "-1"
    from_port   = "0"
    to_port     = "0"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

