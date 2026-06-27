#!/bin/bash
# ============================================
# Step 7: Create Availability Set and VMs
# ============================================
# Availability Set ensures VMs are on separate:
# - Fault domains (separate physical racks)
# - Update domains (not rebooted at same time during maintenance)
# VMs have no public IP — all traffic goes through Load Balancer only.

# Create Availability Set
az vm availability-set create \
  --resource-group ha-lb-rg \
  --name ha-avset \
  --platform-fault-domain-count 2 \
  --platform-update-domain-count 2

echo "✅ Availability Set created"

# Create VM-01
az vm create \
  --resource-group ha-lb-rg \
  --name vm-01 \
  --availability-set ha-avset \
  --vnet-name ha-vnet \
  --subnet backend-subnet \
  --image Ubuntu2204 \
  --admin-username azureuser \
  --admin-password Azure@123456 \
  --public-ip-address "" \
  --size Standard_D2s_v7

echo "✅ VM-01 created"

# Create VM-02
az vm create \
  --resource-group ha-lb-rg \
  --name vm-02 \
  --availability-set ha-avset \
  --vnet-name ha-vnet \
  --subnet backend-subnet \
  --image Ubuntu2204 \
  --admin-username azureuser \
  --admin-password Azure@123456 \
  --public-ip-address "" \
  --size Standard_D2s_v7

echo "✅ VM-02 created"

# Attach VM-01 NIC to backend pool
az network nic ip-config address-pool add \
  --resource-group ha-lb-rg \
  --nic-name vm-01VMNic \
  --ip-config-name ipconfigvm-01 \
  --lb-name ha-load-balancer \
  --address-pool backend-pool

echo "✅ VM-01 attached to backend pool"

# Attach VM-02 NIC to backend pool
az network nic ip-config address-pool add \
  --resource-group ha-lb-rg \
  --nic-name vm-02VMNic \
  --ip-config-name ipconfigvm-02 \
  --lb-name ha-load-balancer \
  --address-pool backend-pool

echo "✅ VM-02 attached to backend pool"
