

variable "vpc_cidr" {
   default = "10.0.0.0/16"
}
variable "tenancy" {
   default = "dedicated"
}
variable "vpc_id" {
    #if user not puting any value defaultly it using the vpc cidr values
}
variable "subnet_cidr" {
   default = "10.0.1.0/24"
}