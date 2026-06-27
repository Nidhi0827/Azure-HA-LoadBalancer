#!/bin/bash
# ============================================
# Cleanup — Delete all resources
# ============================================
# ⚠️  WARNING: This deletes everything in ha-lb-rg
# Run this after project is complete to avoid charges.

echo "⚠️  Deleting all resources in ha-lb-rg..."
az group delete --name ha-lb-rg --yes
echo "✅ All resources deleted. No further charges will occur."
