########################################################################################
# VPC-CIDR BLOCK
########################################################################################

variable "vpc_cidr_value" { # VPC-CIDR value 
  description = "CIDR value for vpc creation" # description in order to know more about this variable
  type        = string  # This is the type of data that we are storing inside this variable for eg string, bool
  default     = "10.0.0.0/16" # This is the value that we are storing in this variable
}

########################################################################################
# ENVIRONMENT
########################################################################################

variable "environment" {
  description = "Environment for vpc creation"
  type        = string
  default     = "dev"
}

########################################################################################
# SUBNET VARIABLES
########################################################################################

variable "public-subnet-cidr-value" {
  description = "CIDR for public subnet creation"
  type        = string
  default     = "10.0.0.0/24"
}

variable "public-subnet-cidr-value2" {
  description = "CIDR for public subnet creation"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private-subnet-cidr-value" {
  description = "CIDR for private subnet creation"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private-subnet-cidr-value2" {
  description = "CIDR for private subnet 2 creation"
  type        = string
  default     = "10.0.2.0/24"
}

################################################################################
# SSH key and instance settings
################################################################################

variable "public_key_path" {
  description = "Path to the public SSH key file to upload as the 'terraform' AWS key pair. Example: C:\\Users\\You\\.ssh\\id_rsa.pub"
  type        = string
  default     = ""
}

variable "public_key" {
  description = "Public key string. If set (non-empty), this value will be used instead of reading from `public_key_path`."
  type        = string
  default     = ""
}

variable "create_keypair" {
  description = "When true, Terraform will create an AWS key pair named 'terraform'. If false, set `existing_key_name` to an existing key in AWS."
  type        = bool
  default     = true
}

variable "existing_key_name" {
  description = "Name of an existing AWS key pair to use when `create_keypair` is false."
  type        = string
  default     = ""
}

variable "generated_private_key_path" {
  description = "Path where a generated private key will be written when Terraform generates a new keypair."
  type        = string
  default     = "./terraform_key.pem"
}

variable "instance_type" {
  description = "EC2 instance type to use for created instances. Set to a Free Tier eligible type if you are using AWS Free Tier (e.g. t3.micro)."
  type        = string
  default     = "t3.micro"
}