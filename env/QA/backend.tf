backend "azurerm" {
    resource_group_name = "rg-devops"
    storage_account_name = "qastorage"
    container_name = "qatfstate"
    key = "qa.tfstate"
}