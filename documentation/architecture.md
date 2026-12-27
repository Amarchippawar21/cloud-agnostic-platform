# Cloud-Agnostic, Automated, Zero-Downtime Deployment Platform

## 1. Overview

The objective of this project is to design and demonstrate a cloud-agnostic deployment platform that supports automated infrastructure provisioning, CI/CD pipelines, Kubernetes deployments, scalability, and multi-tenant environments.

The platform is designed for deployment across different cloud providers while maintaining a consistent application deployment process.

The current working demonstration uses Docker, Jenkins, Kubernetes, and Minikube.

**Important:** The current implementation is a local demonstration. Production cloud deployment and several advanced requirements are documented as proposed designs, not completed implementations.

## 2. System Architecture

### 2.1 Architecture Overview

The Cloud-Agnostic Deployment Platform uses Docker, Jenkins, Kubernetes, and Minikube to automate application deployment in a local environment.

The architecture follows a modular approach, separating CI/CD automation, containerization, application services, database services, and monitoring.

### 2.2 Architecture Flow

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Jenkins CI/CD Pipeline]
    C --> D[Build Docker Images]
    D --> E[Load Images into Minikube]

    E --> F[Kubernetes Cluster]

    F --> G[Frontend - Nginx]
    F --> H[Python API]
    F --> I[Python Worker]

    H --> J[PostgreSQL Database]
    H --> K[Redis Cache]
    I --> K

    F --> L[Horizontal Pod Autoscaler]
    F --> M[Monitoring and Metrics]

    G --> N[Application Users]
```

### 2.3 Architecture Components

| Component | Technology | Responsibility |
|---|---|---|
| Source Code Management | GitHub | Stores application source code |
| CI/CD Automation | Jenkins | Automates build and deployment |
| Containerization | Docker | Builds application container images |
| Orchestration | Kubernetes | Manages application containers |
| Local Cluster | Minikube | Provides local Kubernetes environment |
| Frontend | Nginx | Serves the frontend application |
| Backend | Python API | Handles application requests |
| Background Processing | Python Worker | Handles background tasks |
| Database | PostgreSQL | Relational data storage |
| Cache and Queue | Redis | Caching and queue services |
| Autoscaling | Kubernetes HPA | Manages application replica scaling |
| Infrastructure as Code | Terraform | Provides infrastructure automation foundation |
| Monitoring | Kubernetes Metrics | Provides resource utilization metrics |

### 2.4 Deployment Workflow

1. Developer pushes application code to GitHub.
2. Jenkins retrieves the latest source code.
3. Jenkins builds Docker images.
4. Docker images are loaded into Minikube.
5. Jenkins applies Kubernetes deployment and service configurations.
6. Kubernetes starts and manages application pods.
7. HPA monitors CPU utilization and manages replica scaling.
8. Deployment status is verified through Kubernetes rollout checks.

### 2.5 Deployment Environment

The current project is implemented and tested using a local environment.

- Docker for containerization.
- Jenkins for CI/CD automation.
- Minikube for Kubernetes orchestration.
- PostgreSQL and Redis for data services.
- Kubernetes Services for application communication.
- HPA for CPU-based autoscaling.

Cloud provider deployment is not part of the current implementation.

### 2.6 Architecture Benefits

- Containerized application deployment.
- Automated CI/CD workflow.
- Kubernetes-based orchestration.
- Modular application architecture.
- Horizontal scaling support.
- Consistent local deployment process.
- Foundation for future cloud portability.

## 3. Monitoring and Observability

### 3.1 Monitoring Architecture

The project uses Prometheus and Grafana to monitor Kubernetes workloads and visualize resource utilization in the local Minikube cluster.

| Component | Technology | Responsibility |
|---|---|---|
| Metrics Collection | Prometheus | Collects and stores monitoring metrics |
| Visualization | Grafana | Displays monitoring dashboards |
| Container Monitoring | Kubernetes / cAdvisor metrics | Provides container-level CPU and memory metrics |
| Pod Monitoring | Prometheus Queries | Tracks Kubernetes pod activity |
| Alerting | Grafana Alerting | Evaluates configured alert rules |

### 3.2 Monitoring Dashboard

A Grafana dashboard named **Cloud Agnostic Platform Monitoring** provides visibility into:

- Pod CPU Usage
- Pod Memory Usage (MB)
- Active Kubernetes Pods
- Prometheus Target Health

### 3.3 Alert Configuration

A Grafana-managed alert rule named **High CPU Usage Alert** is configured.

- Metric: Container CPU Usage
- Threshold: 0.8 CPU cores
- Evaluation Interval: 1 minute
- Pending Period: 1 minute

The alert evaluates CPU usage and identifies workloads exceeding the configured threshold.

### 3.4 Monitoring Implementation Status

| Feature                     | Status |
|---|---|
| Prometheus Deployment       | Implemented |
| Grafana Deployment          | Implemented |
| Prometheus-Grafana Integration | Implemented |
| CPU Monitoring Dashboard | Implemented |
| Memory Monitoring Dashboard | Implemented |
| Kubernetes Pod Monitoring | Implemented |
| Prometheus Target Health Panel | Implemented |
| High CPU Usage Alert Rule | Configured |
| Email Notifications | Not Configured |

| Feature                  | Status |
|---|---|
| Prometheus Deployment | Implemented |
| Grafana Deployment | Implemented |
| Prometheus-Grafana Integration | Implemented |
| CPU Monitoring Dashboard | Implemented |
| Memory Monitoring Dashboard | Implemented |
| Kubernetes Pod Monitoring | Implemented |
| Prometheus Target Health | Verified / Pending Verification |
| High CPU Usage Alert Rule | Configured |
| Email Notifications | Not Configured |


### PostgreSQL Backup and Restore Verification

**Status: Successfully Tested**

A PostgreSQL logical backup and restore test was performed using `pg_dump` and `psql`.

**Test Procedure:**
1. Created an isolated `backup_test` table in the `appdb` database.
2. Inserted two sample records.
3. Generated a database backup using `pg_dump`.
4. Copied the backup file to the local evidence directory.
5. Created a separate `restore_test` database.
6. Restored the backup using `psql`.
7. Verified that both sample records were successfully restored.

**Result:** PASS

Both sample records were present in the restored database.

**Evidence:** `evidence/06-monitoring/appdb-backup.sql`

**Note:** This verifies a manual logical backup and restore demonstration. Automated backups, retention policies, and production disaster recovery are not yet implemented.


PostgreSQL Backup and Restore Verification
- Status: Successfully Tested
- Backup Tool: pg_dump
- Restore Tool: psql
- Backup File: evidence/06-monitoring/appdb-backup.sql
- Restore Database: restore_test
- Verification: Both sample records successfully restored.
- Result: PASS
Note: This is a manual logical backup and restore demonstration. Automated backups and production disaster recovery are not implemented.


## Kubernetes Reliability and Graceful Shutdown

### Health Probes

The API Deployment uses Kubernetes health probes to monitor application health.

| Probe | Endpoint | Purpose | Status |
|---|---|---|---|
| Liveness Probe | /healthz | Detects unhealthy containers | Configured |
| Readiness Probe | /readyz | Checks application readiness | Configured |
| Startup Probe | Not configured | Initial application startup validation | Pending |

The API readiness endpoint was manually tested and returned a successful response.

### Pod Disruption Budget

A Pod Disruption Budget was configured for the API Deployment.

| Configuration | Value |
|---|---|
| Name | cloud-platform-api-pdb |
| Minimum Available | 1 |
| Allowed Disruptions | 1 |
| Status | Created and Verified |

This configuration helps maintain API availability during voluntary disruptions.

### Graceful Shutdown

The frontend Deployment includes the following termination settings:

- `terminationGracePeriodSeconds: 30`
- `preStop` lifecycle hook with a 5-second delay.

The updated Deployment was successfully applied and rolled out. Both frontend replicas were verified as Running.

**Limitation:** Full in-flight request draining and zero-downtime behavior have not yet been independently load-tested.

### Implementation Status

| Feature | Status |
|---|---|
| API Liveness Probe | Configured |
| API Readiness Probe | Verified |
| API Pod Disruption Budget | Created |
| Frontend Graceful Shutdown | Configured |
| Frontend Rolling Deployment | Verified |
| Full Zero-Downtime Load Validation | Not Tested |
| Worker Graceful Shutdown | Pending Verification |