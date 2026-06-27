#!/bin/bash
# ============================================
# Step 5: Create Health Probe
# ============================================
# Health probe checks each VM every 5 seconds on port 80 at /health path.
# If a VM fails to respond, it is removed from the backend pool.
# Azure probe IP: 168.63.129.16 — must be allowed in NSG.

az network lb probe create \
  --resource-group ha-lb-rg \
  --lb-name ha-load-balancer \
  --name http-health-probe \
  --protocol Http \
  --port 80 \
  --path /health \
  --interval 5 \
  --threshold 2

echo "✅ Health Probe created successfully"
