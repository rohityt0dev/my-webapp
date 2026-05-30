# Troubleshooting Guide

This document contains common errors encountered during the project implementation and their solutions.

---

## Error 1 :  Image pull error
##### Why : 
Minikube runs its own separate Docker daemon (inside the Minikube VM or container). When you build an image using your host’s Docker that image is stored on your host machine, not inside Minikube. Kubernetes inside Minikube cannot see or access images from your host’s Docker daemon.

## Solution :
~~~
eval $(minikube docker-env)
~~~
This command temporarily switches your shell’s Docker client to talk to Minikube's internal Docker.

## Error 2 : type: LoadBalancer 
##### Why : 

## Solution :
