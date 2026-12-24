#variable "my_ip" {
#    type = string
#    sensitive = true
#}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "github_oidc_subject" {
  description = "GitHub Actions OIDC subject"
  type        = string
}