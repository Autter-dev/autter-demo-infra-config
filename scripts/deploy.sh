#!/usr/bin/env sh
set -u
npm run migrate || true
kubectl apply -f k8s/deployment.yaml
