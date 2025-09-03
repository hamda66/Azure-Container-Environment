terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
        version = "3.6.0"
       // version = "4.40.0"
    }

    azapi = {
      source = "Azure/azapi"
      version = "2.5.0"
    }


  }
}


provider "azurerm" {
  # Configuration options

  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
    
  }
  
}

provider "azapi" {
  # Configuration options
}

