provider "aws" {
    
    region = "ap-southeast-2"

}

resource "aws_instance" "my_instance" {

    count = 3
     ami = "ami-0b987af074c2b722b"
    instance_type = "t3.micro"
    key_name = "batch-43"
    security_groups = ["MySG"]

    tags = {
      name = "b-43-server-${count.index}"
    }
}

