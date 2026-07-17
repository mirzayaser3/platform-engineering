#!/bin/bash

echo "Creating Kind cluster..."
kind create cluster --name platform # platform is the cluster name

echo "Installing Argo CD..."
kubectl create namespace argocd

kubectl apply -n argocd \
-f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml

echo "Waiting for Argo CD..."
kubectl wait \
  --for=condition=Ready \
  pod \
  --all \
  -n argocd \
  --timeout=300s

echo "Bootstrapping Argo CD..."
kubectl apply -f bootstrap/root-app.yaml

echo "Done!"