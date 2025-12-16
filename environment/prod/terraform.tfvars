rgs = {

  rg1 = {
    name       = "RG-TODO-PROD"
    location   = "centralindia"
    managed_by = "TQM-PROD-TEAM"
    tags = {
      environment = "production"
      Team        = "QA"
    }
  }
}


stgs = {

  stg1 = {

    name                     = "prodstorage431"
    resource_group_name      = "RG-TODO-PROD"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = {
      environment = "PROD"
      owner       = "QATEAM"
    }

  }
}

networks = {

  vnet1 = {
    name                = "vnet-prod-network-frontend"
    location            = "centralindia"
    resource_group_name = "RG-TODO-PROD"
    address_space       = ["10.0.0.0/16"]
    tags = {

      environment = "prod"
    }
    subnets = [
      {
        name             = "frontend-subnet"
        address_prefixes = ["10.0.1.0/24"]
      },
      {
        name             = "backend-subnet"
        address_prefixes = ["10.0.2.0/24"]
      }
    ]



  }

  # vnet2 = {}
}

public_ips = {

  app1 = {
        name                    = "pip-ananya"
    resource_group_name     = "RG-TODO-PROD"
    location                = "centralindia"
    allocation_method       = "Static"
    tags                    = {
      app = "frontend"
      env = "prod"
    }
  }

app2 = {
        name                    = "pip-jiyansh"
    resource_group_name     = "RG-TODO-PROD"
    location                = "centralindia"
    allocation_method       = "Static"
    tags                    = {
      app = "backend"
      env = "staging"
    }
  }



}

  sql_server_name = "prod-sql-server1234"
rg_name = "RG-TODO-PROD"
location = "centralindia"
admin_username = "jawahar@user"
admin_password = "admin@1234#"

