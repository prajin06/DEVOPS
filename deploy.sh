#!/bin/bash
set -e

echo "========================================="
echo "  Deploying DevOps App to Kubernetes"
echo "========================================="

echo "[1/3] Applying Kubernetes manifests..."
kubectl apply -f k8s/

echo "[2/3] Restarting deployment to pull latest image..."
kubectl rollout restart deployment/devops-app

echo "[3/3] Waiting for rollout to complete..."
kubectl rollout status deployment/devops-app --timeout=120s

echo ""
echo "Deployment complete!"
kubectl get pods -l app=devops-app
kubectl get services devops-service
