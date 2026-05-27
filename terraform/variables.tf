
variable "ec2_instance_name" {
    default = "vj-terra"
    type = string
}

variable "ec2_instance_type" {
      default = "t3.micro"
      type = string
}

variable "ec2_volume" {
     default = 15
     type = number
}

variable "environment"{
    default = "dev"
    type =string
}