# Step 1 - Create Resource Group
az group create --name ha-lb-rg --location eastus

# Step 2 - Create VNet and Subnet
az network vnet create --resource-group ha-lb-rg --name ha-vnet --address-prefix 10.0.0.0/16 --subnet-name backend-subnet --subnet-prefix 10.0.1.0/24