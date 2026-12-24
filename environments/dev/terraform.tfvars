rg = {
  rg1 = {
    name     = "dev-rg"
    location = "East US"
  }
}

vnet = {
  vnet1 = {
    name                = "dev-vnet"
    location            = "East US"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vm = {
  vm1 = {
    name                 = "dev-linux-vm"
    location             = "East US"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
    size                 = "Standard_D2nds_v6"
    admin_username       = "unms"
    # Replace before applying; do not use this placeholder as a real password.
    admin_password = "pgcilunms@123"
    # Replace with your trusted public IP CIDR before applying.
    ssh_source_address_prefix = "203.0.113.1/32"
  }
}