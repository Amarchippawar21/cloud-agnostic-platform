# Cloud-Agnostic Deployment Platform

A DevOps project demonstrating automated application deployment, container orchestration, CI/CD automation, monitoring, and CPU-based autoscaling using Docker, Jenkins, Kubernetes, and Minikube.

## 1. Project Overview

The Cloud-Agnostic Deployment Platform demonstrates how containerized applications can be built, deployed, monitored, and managed using modern DevOps tools.

The project includes:

- Frontend Application
- REST API
- Background Worker
- PostgreSQL Database
- Redis Cache and Queue
- Jenkins CI/CD Pipeline
- Kubernetes Orchestration
- Prometheus and Grafana Monitoring
- Horizontal Pod Autoscaling (HPA)

The current working implementation uses a local Kubernetes environment through Minikube. Cloud-provider deployment and advanced production automation are documented as proposed enhancements.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Docker | Application Containerization |
| Jenkins | CI/CD Automation |
| Kubernetes | Container Orchestration |
| Minikube | Local Kubernetes Cluster |
| PostgreSQL | Relational Database |
| Redis | Cache and Job Queue |
| Python | API and Worker |
| Nginx | Frontend Web Server |
| Prometheus | Metrics Collection |
| Grafana | Monitoring and Visualization |
| Locust | Application Load Testing |
| Terraform | Infrastructure as Code Foundation |
| Git & GitHub | Version Control |

## 3. System Architecture

The platform consists of the following components:

1. Frontend Application
2. Cloud Platform API
3. Background Worker
4. PostgreSQL Database
5. Redis
6. Jenkins CI/CD Pipeline
7. Kubernetes Cluster
8. Prometheus Monitoring
9. Grafana Dashboard

### Architecture Workflow

Developer → GitHub → Jenkins → Docker Image Build → Minikube → Kubernetes Deployment → Application Services

Prometheus collects monitoring metrics, while Grafana provides dashboards and alert visualization.

## 4. Project Workflow

1. Developer pushes code to GitHub.
2. Jenkins checks out the source code.
3. Jenkins builds Docker images.
4. Docker images are loaded into Minikube.
5. Kubernetes deploys application components.
6. Jenkins verifies deployment status.
7. Kubernetes manages application Pods.
8. HPA monitors CPU utilization and adjusts API and frontend replicas.
9. Prometheus collects metrics.
10. Grafana displays monitoring information.

## 5. CI/CD Pipeline

Jenkins automates the application deployment process.

### Implemented Pipeline Stages

1. Git Checkout
2. Build Docker Images
3. Load Images into Minikube
4. Deploy Database Services
5. Deploy Applications
6. Verify Kubernetes Deployments

**Pipeline Status:** Successfully executed using Jenkins.

### Proposed Production Enhancements

- Vulnerability scanning
- Container image signing
- Build once and promote the same image digest
- Separate development, staging, and production environments
- Automated metrics-based rollback

These advanced capabilities are proposed and are not claimed as implemented.

## 6. Kubernetes Components

| Component | Configuration |
|---|---|
| Frontend Deployment | 2 Minimum Replicas |
| API Deployment | 2 Minimum Replicas |
| Worker Deployment | 1 Replica |
| PostgreSQL | StatefulSet |
| Redis | StatefulSet |
| Frontend HPA | Minimum 2, Maximum 5 |
| API HPA | Minimum 2, Maximum 5 |

### Kubernetes Services

| Service | Type | Port |
|---|---|---|
| Frontend | NodePort | 30080 |
| API | NodePort | 30081 |
| PostgreSQL | ClusterIP | 5432 |
| Redis | ClusterIP | 6379 |

## 7. Horizontal Pod Autoscaling (HPA)

CPU-based Horizontal Pod Autoscaling is configured for both the frontend and API deployments.

### HPA Configuration

| Parameter | Configuration |
|---|---|
| Frontend Deployment | cloud-platform-app |
| API Deployment | cloud-platform-api |
| Minimum Replicas | 2 |
| Maximum Replicas | 5 |
| Target CPU Utilization | 50% |
| Scaling Metric | CPU Utilization |

### API Autoscaling Demonstration

A Locust load test was conducted against the API using 150 concurrent users.

During testing:

- API CPU utilization reached approximately 128%.
- Kubernetes HPA increased API replicas from 2 to 5.
- After reducing the load, CPU utilization decreased to 41% and subsequently 2%.
- HPA scale-down stabilization was observed.

**Note:** The return of API replicas to the minimum count of 2 was not verified. The demonstrated result is the successful scale-up from 2 to 5 replicas.

## 8. Load Testing Results

Load testing was performed using Locust.

### API Load Test – 150 Concurrent Users

| Metric | Observed Result |
|---|---:|
| Concurrent Users | 150 |
| Total Requests | 940 |
| Failed Requests | 0 |
| Failure Rate | 0% |
| Requests Per Second | 60.5 |
| Average Response Time | 30.66 ms |
| 95th Percentile | 64 ms |
| 99th Percentile | 82 ms |

### Test Observations

- API endpoint responded successfully.
- Health check endpoint responded successfully.
- No failed requests were observed during this test.
- API HPA scaled from 2 to 5 replicas under CPU load.

**Scope Limitation:** This test demonstrates 150 concurrent users against the local API. It does not establish the assignment's full production target of 2,250 requests per second or sustained 15x capacity.

## 9. Monitoring and Alerting

Prometheus and Grafana are deployed in the Kubernetes monitoring namespace.

### Implemented Monitoring

- Kubernetes Pod CPU utilization
- Pod memory utilization
- Active Pod count
- Prometheus target health
- Grafana monitoring dashboard
- High CPU usage alert rule

### Grafana Dashboard

Dashboard Name: Cloud Agnostic Platform Monitoring

### Alert Configuration

Alert Name: High CPU Usage Alert

- CPU Threshold: 0.8 cores
- Evaluation Interval: 1 minute
- Pending Period: 1 minute

Email notification integration is not configured.

## 10. Health Checks and Reliability

Kubernetes health checks are configured for the API.

| Probe | Endpoint | Purpose |
|---|---|---|
| Liveness Probe | /healthz | Checks application health |
| Readiness Probe | /readyz | Checks application readiness |

Additional reliability configurations:

- Kubernetes rolling update strategy
- API Pod Disruption Budget
- Frontend termination grace period
- Frontend preStop lifecycle hook

Limitation: Full zero-downtime request draining and production-level failure recovery have not been validated.

11. Database Backup and Restore

A PostgreSQL logical backup and restore test was performed.

Backup and Restore Verification

Database: appdb

Backup Type: PostgreSQL SQL dump

Backup File: appdb-backup.sql

Restore Target: restore_test

Test records were inserted and verified after restoration.

Result: Manual PostgreSQL backup and restore test completed successfully.

Scheduled backups, automated retention, and production disaster recovery are proposed enhancements.

12. Worker and Queue Management

The platform includes a background worker connected to Redis.

The worker processes jobs from the Redis queue.

Implemented Components

Redis service

Background worker deployment

Worker connectivity

Job processing demonstration

Proposed Enhancements

Queue-depth-based worker autoscaling

Advanced job retry handling

Dead-letter queue

Production-grade graceful worker draining

Queue processing metrics

Queue-based autoscaling has not been implemented.

13. Cloud-Agnostic Infrastructure Design

Terraform is considered the Infrastructure as Code foundation for the platform.

The architecture separates infrastructure into three logical layers:

Provider Layer

Cloud networking

Kubernetes infrastructure

Database services

Secrets management

Identity and access management

Platform Layer

Kubernetes

Container networking

Application deployment

Autoscaling

Monitoring

CI/CD integration

Application Layer

Frontend

REST API

Background Worker

PostgreSQL

Redis

Cloud Portability Considerations

Portable components:

Docker containers

Kubernetes workloads

Jenkins pipelines

Prometheus monitoring

Grafana dashboards

Application deployment manifests

Provider-specific components may include networking, IAM, managed databases, load balancers, and cloud secrets services.

Implementation Status: Local Kubernetes deployment is implemented. Complete AWS infrastructure provisioning and multi-cloud deployment have not been performed.

14. Deployment Strategy

Selected Strategy: Rolling Update

Kubernetes Rolling Update is used for gradual application deployment.

Benefits:

Gradual replacement of application replicas

Reduced deployment disruption

Kubernetes-managed replica replacement

Support for controlled application updates

Implemented

Kubernetes Rolling Update

Jenkins-based deployment

Deployment verification

Manual Kubernetes rollback demonstration

Proposed Production Enhancements

Canary deployment

Blue-green deployment

Automated metrics-based rollback

Multi-stage promotion

Fleet rollout with failure-based halt

Automatic metrics-based rollback is not implemented.

15. Assignment Implementation Status

Requirement

Status

Docker Containerization

Implemented

Jenkins CI/CD Pipeline

Implemented

Kubernetes Deployment

Implemented

Frontend and API Services

Implemented

PostgreSQL and Redis

Implemented

Background Worker

Implemented

Prometheus and Grafana

Implemented

CPU-based Frontend HPA

Implemented

CPU-based API HPA

Implemented

API Load Testing with 150 Users

Demonstrated

API HPA Scale-Up from 2 to 5

Demonstrated

PostgreSQL Backup and Restore

Demonstrated

Kubernetes Manual Rollback

Demonstrated

AWS Infrastructure Provisioning

Not Implemented

Multi-Cloud Deployment

Proposed

Automated Metrics-Based Rollback

Proposed

Queue-Based Worker Autoscaling

Proposed

Automated Multi-Tenant Provisioning

Proposed

Full 15x Production Load Validation

Not Implemented

Automated Backup Scheduling

Proposed

Remote Terraform State and Drift Detection

Proposed

Container Image Security Scanning and Signing

Proposed

16. Evidence and Documentation

The repository contains implementation evidence and supporting documentation.

Evidence

Jenkins pipeline execution

Kubernetes running Pods

Application accessibility

API health checks

HPA scale-up

Locust load testing

Prometheus targets

Grafana monitoring dashboard

Grafana alert rules

PostgreSQL backup and restore

Documentation

documentation/architecture.md

documentation/kubernetes-runbook.md

documentation/change-request-addendum.md

Evidence screenshots are stored in the evidence/ directory.

17. Risks and Mitigation

Risk

Impact

Mitigation

Failed Deployment

Application Downtime

Health Checks and Rollback

Database Migration Failure

Data Inconsistency

Expand-and-Contract Migration Strategy

Traffic Spike

Increased Latency

Horizontal Autoscaling

Cloud Provider Dependency

Portability Limitations

Terraform Provider Abstraction

Data Residency Violation

Compliance Risk

Region Restrictions and Controlled Backups

18. Cost Estimation and 90-Day Roadmap

Production deployment cost estimation and implementation planning are documented separately in the architecture documentation.

Proposed Roadmap

Phase 1 – Foundation (Days 1–30)

Complete Terraform provider abstraction.

Configure remote state management.

Prepare development and staging environments.

Phase 2 – Automation (Days 31–60)

Implement security scanning.

Add container image signing.

Configure deployment promotion.

Implement canary deployment and metrics-based rollback.

Phase 3 – Production Readiness (Days 61–90)

Implement multi-tenant provisioning.

Configure queue-based worker autoscaling.

Validate 15x traffic handling.

Implement automated backup and recovery.

Validate disaster recovery and data residency.

19. Future Enhancements

AWS, Azure, and GCP deployment

Complete Terraform automation

Multi-cloud infrastructure provisioning

Automated metrics-based rollback

Queue-based worker autoscaling

Advanced security scanning and image signing

Automated backup scheduling

Production-level SLO validation

Multi-tenant environment provisioning

20. Conclusion

The Cloud-Agnostic Deployment Platform demonstrates a local automated deployment workflow using Docker, Jenkins, Kubernetes, and Minikube.

The project successfully demonstrates container builds, Jenkins CI/CD automation, Kubernetes application deployment, monitoring, database backup and restore, load testing, and CPU-based API autoscaling.

Advanced production capabilities such as multi-cloud deployment, automated metrics-based rollback, queue-based worker autoscaling, and multi-tenant provisioning are documented as proposed enhancements.

The implementation status is clearly separated from proposed production capabilities to ensure transparency and accurate technical evaluation.

Author

Amar Shankar Chippawar

GitHub: https://github.com/Amarchippawar21

Project Status

Core local deployment, CI/CD automation, Kubernetes orchestration, monitoring, database restore testing, and API autoscaling demonstrations have been implemented and verified.
