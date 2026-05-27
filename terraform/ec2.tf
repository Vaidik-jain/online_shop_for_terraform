// key pair
resource "aws_key_pair" "deployer" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}
// vpc


resource "aws_default_vpc" "default" {
  
}
resource "aws_security_group" "my_security_group" {
  name ="automate-sg"
  description = "this will generate a tf sg"
  vpc_id = aws_default_vpc.default.id

  #inbound rules
  ingress{
       from_port= 22
       to_port=22
       protocol="tcp"
       cidr_blocks=["0.0.0.0/0"]
  }

  ingress{
      from_port=80
      to_port=80
      protocol="tcp"
      cidr_blocks=["0.0.0.0/0"]
  }

  # outbound rules
  egress{
      from_port = 0
      to_port = 0
      protocol = "-1"
    cidr_blocks=["0.0.0.0/0"]

  }
  tags = {
    name="automate-sg"
  }
}
//ec2 
resource "aws_instance" "my_instance" {
   key_name= aws_key_pair.deployer.key_name
   security_groups = [aws_security_group.my_security_group.name]
   instance_type =   var.ec2_instance_type  //"t3.micro" 
   ami = "ami-0de864d6a3bd20ea8"
    root_block_device {
      volume_size = 15
      volume_type = "gp3"
    }
    tags = {
      Name= var.ec2_instance_name
      env=var.environment
    }
}