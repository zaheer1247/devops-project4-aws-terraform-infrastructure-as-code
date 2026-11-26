variable "project" {
  type    = string
  default = "tf-iac-demo"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "pub1_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "pub2_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "ssh_cidr" {
  description = "CIDR allowed for SSH, e.g. your public IP as x.x.x.x/32 (find it with: curl -s ifconfig.me). Required; 0.0.0.0/0 is rejected."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && var.ssh_cidr != "0.0.0.0/0"
    error_message = "ssh_cidr must be a valid IPv4 CIDR and must not be 0.0.0.0/0. Use your own public IP as x.x.x.x/32."
  }
}

variable "key_name" {
  description = "Existing EC2 key pair name in the selected region"
  type        = string
  default     = "pemkey"
}