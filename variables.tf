variable "region" {
  type    = string
  default = "us-east-1"
}
variable "profile" {
  type    = string
  default = "belajar"
}
variable "bucket_name_prefix" {
  type    = string
  default = "clf-lab"
}
variable "ami_id" {
  type    = string
  default = "ami-0aacbf72109c53c0c"
}
variable "instance_type" {
  type    = string
  default = "t2.micro"
}

variable "admin_cidr" {
  type = string
}