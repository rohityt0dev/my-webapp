#!/bin/bash
set -e

# Switch to Minikube's Docker daemon (method 1)
eval $(minikube docker-env)

# Build image directly inside Minikube
TAG="webapp:$(date +%Y%m%d%H%M%S)"
docker build -t $TAG .
docker tag $TAG webapp:latest

# Apply K8s resources (first time only – can be left here, it's idempotent)
kubectl apply -f k8s/deployment.yml
kubectl apply -f k8s/service.yml

# Update the deployment – ensure container name matches your manifest
kubectl set image deployment/zerotime-webapp nginx-webside=$TAG


echo "Rolling complete. New version: $TAG"
