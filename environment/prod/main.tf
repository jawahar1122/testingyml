module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}


module "storage_account" {
  source = "../../modules/azurerm_storage_account"
  stgs   = var.stgs
}

module "virtual_network" {
  source   = "../../modules/azurerm_networking"
  networks = var.networks
}

module "public_ip" {
  source = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
}

module "sql_server" {
  source = "../../modules/azurerm_sql_server"

  sql_server_name = "prod-sql-server1234"
rg_name = "RG-TODO-PROD"
location = "centralindia"
admin_username = "jawahar@user"
admin_password = "admin@1234#"
  
}