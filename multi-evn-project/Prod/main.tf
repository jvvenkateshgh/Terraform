provider "aws" {
  region = "ap-south-1"
}
module "my_vpc" {
   source = "../modules/vpc" #module in same worksspace ,give path of module
   vpc_cidr = "192.168.0.0/16" #changeable
   tenancy = "default"
   vpc_id = "${module.my_vpc.vpc_id}"  #syntax for accessing that vpc module 
   subnet_cidr = "192.168.1.0/24" #changeable
}
module "my_ec2" {
   source = "../modules/ec2"
   ec2_count = 1
   ami_id = "ami-t68v767yby898"
   instance_type = "t3.small" #changeable
   subnet_id = "${module.my_vpc.subnet_id}"
}