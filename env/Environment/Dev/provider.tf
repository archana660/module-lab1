terraform {
    backend "azurerm" {
        resource_group_name = "rg-dev-01"
        storage_account_name = "mydevstorage001"
        container_name = "bluedrum"
        key = "dev.terraform.tfstate"
      
    }
   
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "4.80"
    }
  }
}
provider "azurerm" {
    features {}
  
}