
variable "project" {
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "sg_names" {
  type = list(string)

  default = [
    # Databases
    "mongodb",
    "redis",
    "mysql",
    "rabbitmq",
    "ingress_alb",

    # Bastion
    "bastion",

    # OpenVPN
    "openvpn",

    # EKS
    "eks_control_plane",
    "eks_node"
  ]
}



