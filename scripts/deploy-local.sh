#!/usr/bin/env bash
set -euo pipefail

echo "===== APPLY KUBERNETES MANIFESTS ====="
kubectl apply -f k8s/

echo ""
echo "===== WAIT FOR DEPLOYMENT ====="
kubectl rollout status deployment/capstone-web \
  -n cloud-capstone \
  --timeout=120s

echo ""
echo "===== DEPLOYED IMAGE ====="
kubectl get deployment capstone-web \
  -n cloud-capstone \
  -o jsonpath='{.spec.template.spec.containers[0].image}{"\n"}'

echo ""
echo "===== POD STATUS ====="
kubectl get pods -n cloud-capstone
