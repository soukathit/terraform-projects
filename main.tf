terraform {
    #   backend "azurerm" {
    #     client_id = "08400752-03e1-4b48-b73b-da88c358b559"
    #     client_secret = ""
    #     tenant_id = "cabf5d06-7e3a-4d14-b7f4-2b5819ed881e"
    #     storage_account_name = "shterraformstate"
    #     container_name = "shterraformstatefile"
    #     key = "terraform.tfstate"
    #     #use_azuread_auth = true
    #     subscription_id = "2df30ff1-915d-4d35-974a-3d3155aaa413"
    #     resource_group_name = "sh-rg-terraform-backend"
      
    # }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.70.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.12.0"
    }
    
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}

provider "azurerm"{
    features {}
    # subscription_id = "2df30ff1-915d-4d35-974a-3d3155aaa413"
}