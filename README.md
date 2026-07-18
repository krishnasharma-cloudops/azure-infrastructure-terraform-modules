# Azure Infrastructure using Terraform Modules

## Project Overview

This project creates Azure infrastructure using **Terraform Modules**. The infrastructure is divided into reusable **Child Modules**, while the **Parent Module** manages the deployment.

## Project Structure

```text
Terraform/
│
├── Child_module/
│   ├── azurerm_resource_group/
│   ├── azurerm_storage_account/
│   ├── azurerm_storage_container/
│   ├── azurerm_virtual_network/
│   ├── azurerm_subnet/
│   ├── azurerm_public_ip/
│   └── azurerm_nic/
│
└── Parent_module/
    └── dev/
        ├── provider.tf
        ├── main.tf
        ├── variables.tf
        ├── terraform.tfvars
        └── data.tf
```

## Resources Created

* Resource Group
* Storage Account
* Storage Container
* Virtual Network
* Subnet
* Public IP
* Network Interface (NIC)

## Prerequisites

* Terraform 1.x
* Azure Subscription
* Azure CLI
* Visual Studio Code (Recommended)

## Azure Login

Login to Azure before running Terraform.

```bash
az login
```

Select the required subscription if you have multiple subscriptions.

```bash
az account set --subscription "<subscription-id>"
```

## Terraform Commands

### Initialize

```bash
terraform init
```

### Check Formatting

```bash
terraform fmt
```

### Validate Configuration

```bash
terraform validate
```

### Preview Changes

```bash
terraform plan
```

### Create Resources

```bash
terraform apply
```

### Destroy Resources

```bash
terraform destroy
```

## Input Files

### provider.tf

Configures the AzureRM provider and Terraform backend.

### main.tf

Calls all child modules.

### variables.tf

Defines input variables.

### terraform.tfvars

Stores values for all variables.

### data.tf

Reads existing Azure resources when required.

## Child Modules

Each child module contains:

* `main.tf`
* `variables.tf`

Modules included:

* Resource Group
* Storage Account
* Storage Container
* Virtual Network
* Subnet
* Public IP
* Network Interface

## Notes

* Create the Resource Group before dependent resources.
* Storage Account must exist before creating Storage Containers.
* Virtual Network must exist before creating Subnets.
* Subnet and Public IP must exist before creating the Network Interface.
* Run `terraform fmt` before every commit.

## Author

**Krishna**

DevOps Engineer

## License

This project is created for learning and practice purposes.
