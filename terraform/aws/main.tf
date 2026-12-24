provider "aws" {
    region = var.region
}

data "aws_ami" "ubuntu" {
    most_recent = true
    owners      = ["099720109477"] # Canonical

    filter {
        name   = "name"
        values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
    }
}


resource "aws_instance" "web_server" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    subnet_id = aws_subnet.public_subnet.id
    vpc_security_group_ids = [aws_security_group.web_sg.id]
    iam_instance_profile = aws_iam_instance_profile.devops_ec2_instance_profile.name
    
    key_name = "aws-service"
    tags = {
        Name = "devops-mini-app-web-server"
    }
}

resource "aws_instance" "db_server" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    subnet_id = aws_subnet.private_subnet.id
    vpc_security_group_ids = [aws_security_group.db_sg.id]
    iam_instance_profile = aws_iam_instance_profile.devops_ec2_instance_profile.name

    key_name = "aws-service"
    tags = {
        Name = "devops-mini-app-db-server"
    }
}