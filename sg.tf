provider  "aws" {

     region = "ap-southeast-2"
}

  resource "aws_security_group" "my_sg" {
  
    name = "my-sg1"


      ingress {
      from_port  = 22
      to_port    = 22
      protocol   = "TCP"
      cidr_blocks = ["0.0.0.0/0"]
   }
   
   ingress {
      from_port  = 80
      to_port    = 80
      protocol   = "TCP"
      cidr_blocks = ["0.0.0.0/0"]
   }

   
   egress {
      from_port  = 0
      to_port    = 0
      protocol   = "-1"
      cidr_blocks = ["0.0.0.0/0"]
   }

    tags = {
    Name = "my-security-group"
  }
}

resource "aws_instance" "my_instance" {
  ami           = "ami-0b987af074c2b722b"
  instance_type = "t3.micro"

  vpc_security_group_ids = [ aws_security_group.my_sg.id]
  

  tags = {
    Name = "my-ec2-instance"
  }
}

