# Cloud Agnostic Deployment Platform

A DevOps project demonstrating automated application deployment using Docker, Jenkins, Kubernetes, and Minikube.

## Project Overview

The Cloud Agnostic Deployment Platform demonstrates how containerized applications can be built, deployed, and managed using modern DevOps tools.

The project includes a frontend application, REST API, background worker, PostgreSQL database, and Redis.

## Technologies Used

- Docker – Containerization
- Jenkins – CI/CD Automation
- Kubernetes – Container Orchestration
- Minikube – Local Kubernetes Cluster
- PostgreSQL – Relational Database
- Redis – In-memory Data Store
- Python – API and Worker Development
- Nginx – Frontend Web Server
- Git & GitHub – Version Control

## Architecture

The project consists of the following components:

1. Frontend Application
2. Cloud Platform API
3. Background Worker
4. PostgreSQL Database
5. Redis Cache
6. Jenkins CI/CD Pipeline
7. Kubernetes Cluster

## Project Workflow

1. Developer pushes code to GitHub.
2. Jenkins checks out the source code.
3. Jenkins builds Docker images.
4. Docker images are loaded into Minikube.
5. Kubernetes deploys the application components.
6. Jenkins verifies deployment status.
7. Kubernetes manages application Pods.
8. HPA monitors CPU utilization for automatic scaling.

## CI/CD Pipeline Stages

- Git Checkout
- Build All Docker Images
- Load Images into Minikube
- Deploy Database Services
- Deploy Applications
- Verify All Deployments

## Kubernetes Components

| Component | Configuration |
|---|---|
| Frontend | 2 Replicas |
| API | 2 Replicas |
| Worker | 1 Replica |
| PostgreSQL | StatefulSet |
| Redis | StatefulSet |
| HPA | Min: 2, Max: 5 |
 
## Application Services

| Service | Type | Port |
|---|---|---|
| Frontend | NodePort | 30080 |
| API | NodePort | 30081 |
| PostgreSQL | ClusterIP | 5432 |
| Redis | ClusterIP | 6379 |

## HPA Configuration

Horizontal Pod Autoscaler is configured for the frontend application.

- Minimum Replicas: 2
- Maximum Replicas: 5
- Target CPU Utilization: 50%

## Testing Results

- Frontend accessibility: PASS
- API response: PASS
- Docker image builds: PASS
- Kubernetes deployments: PASS
- PostgreSQL Pod: Running
- Redis Pod: Running
- Worker Pod: Running
- Jenkins Pipeline: SUCCESS
- HPA configuration: Verified

Note: Actual HPA scaling under load has not yet been tested.

## Repository Structure

```text
cloud-agnostic-platform/
│
├── api/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
│
├── worker/
│   ├── worker.py
│   ├── worker-deployment.yaml
│   ├── Dockerfile
│   └── requirements.txt
│
├── kubernetes/
│   ├── deployment.yaml
│   ├── service.yaml
│   └── hpa.yaml
│
├── pipelines/
│   └── Jenkinsfile
│
├── Dockerfile
├── index.html
└── README.md
```

## Future Enhancements

- Cloud deployment on AWS, Azure, and GCP.
- Terraform-based infrastructure provisioning.
- Prometheus and Grafana monitoring.
- Advanced application load testing.
- Automated security scanning.
- Enhanced CI/CD automation.

## Author

Amar Shankar Chippawar

GitHub: https://github.com/Amarchippawar21

## Project Status

Core CI/CD pipeline and Kubernetes deployment successfully implemented and tested.

## API Horizontal Pod Autoscaling (HPA)

Implemented Kubernetes Horizontal Pod Autoscaling (HPA) for the Cloud Platform API to automatically adjust the number of API replicas based on CPU utilization.

### HPA Configuration

| Parameter | Configuration |
|---|---|
| Deployment | cloud-platform-api |
| Minimum Replicas | 2 |
| Maximum Replicas | 5 |
| CPU Utilization Target | 50% |
| Scaling Metric | CPU Utilization |

### Load Testing Results

Load testing was performed using Locust with 150 concurrent users.

| Metric | Observed Result |
|---|---:|
| Concurrent Users | 150 |
| Total Requests | 940 |
| Failed Requests | 0 |
| Requests Per Second | 60.5 |
| Average Response Time | 30.66 ms |
| 95th Percentile | 64 ms |
| 99th Percentile | 82 ms |

### Autoscaling Verification

- API CPU utilization reached approximately 128% during load testing.
- Kubernetes HPA automatically increased API replicas from 2 to 5.
- After reducing the load, CPU utilization decreased to 41% and subsequently 2%.
- Scale-down stabilization was observed in HPA status.

### Evidence

Screenshots are available in the `evidence` directory:

- `api-hpa-scale-up-128-percent.png`
- `api-hpa-load-reduced-41-percent.png`
- `api-load-test-150-users.png`