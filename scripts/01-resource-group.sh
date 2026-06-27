#!/bin/bash
# ============================================
# Step 1: Create Resource Group
# ============================================
# A Resource Group is a logical container for all Azure resources.
# Organising resources together makes it easy to manage and delete them as a unit.

az group create \
  --name ha-lb-rg \
  --location eastus

echo "✅ Resource Group created successfully"
