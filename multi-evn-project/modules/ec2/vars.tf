variable "ami_id" {
   #if u not define caller will pass this information
}
variable "instance_type" {
   default = "t3.small"
}
variable "subnet_id" {
   #caller will pass this information
}
variable "ec2_count" {
   default = "1"
}