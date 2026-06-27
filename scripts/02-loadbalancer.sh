# Step 3 - Create Public IP
az network public-ip create --resource-group ha-lb-rg --name lb-public-ip --sku Standard --allocation-method Static

# Step 4 - Create Load Balancer with Frontend IP and Backend Pool
az network lb create --resource-group ha-lb-rg --name ha-load-balancer --sku Standard --public-ip-address lb-public-ip --frontend-ip-name frontend-config --backend-pool-name backend-pool

# Step 5 - Create Health Probe
az network lb probe create --resource-group ha-lb-rg --lb-name ha-load-balancer --name http-health-probe --protocol Http --port 80 --path /health --interval 5 --threshold 2

# Step 6 - Create Load Balancing Rule
az network lb rule create --resource-group ha-lb-rg --lb-name ha-load-balancer --name http-rule --protocol Tcp --frontend-port 80 --backend-port 80 --frontend-ip-name frontend-config --backend-pool-name backend-pool --probe-name http-health-probe