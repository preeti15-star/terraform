provider "aws" {

    region = "ap-southeast-2"
}

resource "aws_instance" "my_instance" {

      for_each = var.i_type
      ami  = "ami-0b987af074c2b722b"
      instance_type = each.value
      key_name = "batch-43"
      security_groups = ["MySG"]

    tags = {
      name = each.key
  }
}

variable "i_type" {

    default = { linux = "t3.micro" , aws = "t3.small" , devops = "c7i.flex.large" }

}

output "public_ip" {

  value = { for key , value in aws_instance.my_instance : key => value.public_ip }
}


