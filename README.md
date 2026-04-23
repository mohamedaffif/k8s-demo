# Kubernetes + Docker Backend Deployment (Portfolio Project)

This project demonstrates a production-style backend deployment workflow using Docker and Kubernetes. It showcases how a containerized Node.js API can be deployed, scaled, and managed using a local Kubernetes cluster (Kind).

---

## Tech Stack

* Docker
* Kubernetes (container orchestration system)
* Kind (Kubernetes in Docker)
* Node.js (Backend API)
* kubectl

---

## Project Overview

This project simulates a real-world production deployment pipeline for a backend API. It covers containerization, orchestration, scaling, service exposure, and debugging inside a Kubernetes environment.

The goal is to demonstrate practical understanding of modern backend infrastructure and cloud-native deployment workflows.

---

## System Architecture

### High-Level Flow

```text
Client Request
     |
     v
NodePort Service
     |
     v
Kubernetes Service
     |
     v
Deployment (Replica Set)
     |
     v
Pods (Node.js API Containers)
```

---

### Kubernetes Architecture Diagram (Detailed)

```mermaid
flowchart TD
    A[Client Browser / API Request] --> B[NodePort Service]
    B --> C[Kubernetes Service]
    C --> D[Deployment Controller]
    D --> E1[Pod 1: Node.js API]
    D --> E2[Pod 2: Node.js API]
    D --> E3[Pod N: Node.js API]

    subgraph Cluster[Kubernetes Cluster - Kind]
        D
        E1
        E2
        E3
        C
    end
```

---

## Key Features

* Containerized backend application using Docker
* Deployed on a local Kubernetes cluster using Kind
* Managed using Kubernetes Deployment and Service manifests
* Horizontal scaling using multiple replicas
* Service exposure using NodePort and port-forwarding
* Debugging using kubectl logs, describe, and events
* Self-healing pods managed by Kubernetes controllers

---

## How It Works

1. Docker image is built for the Node.js API
2. Image is deployed into a Kubernetes Deployment
3. Deployment creates and manages multiple Pods
4. Service exposes Pods internally and externally
5. NodePort allows access from localhost

---

## How to Run Locally

```bash
# Create Kubernetes cluster
kind create cluster --name dev

# Deploy application
kubectl apply -f k8s/

# Check pods
kubectl get pods

# Check services
kubectl get svc

# Access application
kubectl port-forward svc/k8s-demo-api-service 3000:3000
```

---

## What I Learned

* Container orchestration fundamentals
* Kubernetes deployments, services, and scaling
* Debugging distributed systems using kubectl
* Difference between Docker Compose and Kubernetes workflows
* Real-world backend deployment architecture
* Pod lifecycle and self-healing behavior

---

## System Behavior

* If a Pod fails, Kubernetes automatically recreates it
* Scaling replicas increases availability and load handling
* Services abstract Pod networking and provide stable endpoints

---

## Future Improvements

* Add Ingress controller for production-grade routing
* Implement CI/CD pipeline for automated deployments
* Add monitoring with Prometheus and Grafana
* Deploy to cloud platforms (AWS EKS / GCP GKE)
* Add database layer with persistent volumes

---

## Status

* Completed local production-style deployment
* Fully scalable Kubernetes architecture
* Ready for cloud migration and CI/CD integration
