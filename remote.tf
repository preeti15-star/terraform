provider "aws" {

  region = "ap-southeast-2"

}

data "aws_subnet" "my_subnet_aws" {

     filter {
       name = "tag:Name"
       values = ["my-subnet-11"]
     }
}

resource "aws_instance" "b_43_server" {
    subnet_id = data.aws_subnet.my_subnet_aws.id
         ami = "ami-0b987af074c2b722b"
         instance_type = var.instance_type
         key_name = "batch-43"
         vpc_security_group_ids = ["sg-0def37881f35dc16a"]
       tags = {

          Name = "b-43-server"
     }
}

output "public_ip" {

  value = aws_instance.b_43_server.public_ip

}

terraform {

    backend "s3" {
       bucket = "amz-tf-bucket-p-98"
       region = "ap-southeast-2"
       key = "b-43-tf-state"

    }
}

variable "instance_type" {

   default = "c7i-flex.large"

}

