variable "aws_region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "threetier"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "db_subnet_cidrs" {
  default = ["10.0.5.0/24", "10.0.6.0/24"]
}

variable "availability_zones" {
  default = ["us-east-1a", "us-east-1b"]
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  default = "threetier-key"
}

variable "db_name" {
  default = "threetierdb"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  default   = "ThreeTier2024!"
  sensitive = true
}