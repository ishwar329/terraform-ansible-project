#key pair(login)
resource "aws_key_pair" "my_key" {
    key_name = "ansible-key"
    public_key = file("ansible-key.pub")
  
}

#vpc & security groups
resource "aws_default_vpc" "default" {
}

resource "aws_security_group" "ec2_sg"{
    name = "ansible-ec2_sg"
    description = "security group for ec2 instance"
    vpc_id = aws_default_vpc.default.id

    #inbound_rule
    ingress{
        description = "ssh"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
     ingress{
        description = "HTTP"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    #outbound rule

    egress{
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "All access open outdoor"

    }

    tags = {
      name = "ansible-ec2_sg"
    }

}

#ec2 instance

resource "aws_instance" "my_ec2" {
    for_each = tomap(
        {
            ansible-master = "t3.micro"
            ansible-1 = "t3.micro"
            ansible-2 = "t3.micro"
            ansible-3 = "t3.micro"
        }

    )

    key_name = aws_key_pair.my_key.key_name
    vpc_security_group_ids = [aws_security_group.ec2_sg.id]
    instance_type = each.value
    ami = "ami-0e5497a77ef21b5ac"
     
     root_block_device {
       volume_size = 10
       volume_type = "gp3"
     }

     tags = {
       Name = each.key
     }
}