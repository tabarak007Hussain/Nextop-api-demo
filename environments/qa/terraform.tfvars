rg = {
  rg1 = {
    name     = "qa-rg"
    location = "East US"
  }
}

vnet = {
  vnet1 = {
    name                = "qa-vnet"
    location            = "East US"
    resource_group_name = "qa-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet = {
  subnet1 = {
    name                 = "qa-subnet"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vm = {
  vm1 = {
    name                 = "qa-linux-vm"
    location             = "East US"
    resource_group_name  = "qa-rg"
    virtual_network_name = "qa-vnet"
    subnet_name          = "qa-subnet"
    size                 = "Standard_D2nds_v6"
    admin_username       = "unms"
    # Replace before applying; do not use this placeholder as a real password.
    admin_password = "pgcilunms@123"
    # Replace with your trusted public IP CIDR before applying.
    ssh_source_address_prefix = "203.0.113.1/32"
  }
}