# #terraform ki configuration
 terraform {
  required_version = ">= 1.5.0"
  # Kaunsa provider chahiye, kahan se download karna hai aur kaunsa version chahiye
  required_providers {
    azurerm = {
       source  = "hashicorp/azurerm"
       version = "~>4.0"
     }
   }
 }
 # Terraform ko batana hai ki Azure provider use karna hai.
 # features {} AzureRM provider ki required configuration hai.on hai.
provider "azurerm" {
  features {}

 }
# Azure mein Resource Group create karna
 resource "azurerm_resource_group" "rg_new" {
 name     = "23decdrifttection-new"
 location = "East US"

   tags = {
    enviornment = "sunday"
 }

 }