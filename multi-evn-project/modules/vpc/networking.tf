resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "module-vpc"
  }
}
resource "aws_subnet" "main" {
  vpc_id     = "${var.vpc_id}"
  cidr_block = "${var.subnet_cidr}"

  tags = {
    Name = "module-subnet"
  }
}
output "vpc_id" {
   value = "${aws_vpc.main.id}"  #which exports id to dev env
} 
output "subnet_id" {
   value = "${aws_subnet.main.id}"  #which exports id to dev env
}