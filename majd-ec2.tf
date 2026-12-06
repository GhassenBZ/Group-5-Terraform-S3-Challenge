data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "main" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.main.id]
  associate_public_ip_address = true

  depends_on = [
    aws_route_table_association.public
  ]

  tags = {
    Name = "group5-ec2"
  }
}

output "ec2_public_ip" {
  description = "Public IPv4 address of the Ubuntu EC2 instance."
  value       = aws_instance.main.public_ip
}
