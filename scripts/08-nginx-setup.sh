#!/bin/bash
# ============================================
# Step 8: Install Web Server on VMs
# ============================================
# Opens port 80 via NSG and installs nginx on both VMs.
# Each VM serves a different response so we can verify
# which VM is handling each request during testing.

# Open port 80 on VM-01
az vm open-port --resource-group ha-lb-rg --name vm-01 --port 80
echo "✅ Port 80 opened on VM-01"

# Open port 80 on VM-02
az vm open-port --resource-group ha-lb-rg --name vm-02 --port 80
echo "✅ Port 80 opened on VM-02"

# Install nginx on VM-01
az vm run-command invoke \
  --resource-group ha-lb-rg \
  --name vm-01 \
  --command-id RunShellScript \
  --scripts "sudo apt-get update && sudo apt-get install -y nginx && echo '<h1>Response from VM-01</h1>' | sudo tee /var/www/html/index.html && echo 'OK' | sudo tee /var/www/html/health && sudo systemctl start nginx && sudo systemctl enable nginx"

echo "✅ Nginx installed on VM-01"

# Install nginx on VM-02
az vm run-command invoke \
  --resource-group ha-lb-rg \
  --name vm-02 \
  --command-id RunShellScript \
  --scripts "sudo apt-get update && sudo apt-get install -y nginx && echo '<h1>Response from VM-02</h1>' | sudo tee /var/www/html/index.html && echo 'OK' | sudo tee /var/www/html/health && sudo systemctl start nginx && sudo systemctl enable nginx"

echo "✅ Nginx installed on VM-02"
