Change Request Addendum

Second Dedicated Stack – Multi-Cloud and Regional Failover

Project: Cloud-Agnostic, Automated, Zero-Downtime Deployment Platform
Change Type: Infrastructure Expansion
Implementation Status: Proposed – Not Implemented

1. Change Request

The objective of this change is to introduce a second dedicated tenant stack on a different cloud provider, with regional disaster recovery support.

The proposed deployment will use US-West as the primary region and US-East as the standby disaster recovery region.

Architecture Assumption: AWS is considered the reference primary cloud provider for this change request. The current project demonstration runs locally on Minikube; AWS deployment has not been implemented.

2. Proposed Architecture

Component

Proposed Configuration

Deployment Model

Dedicated Tenant Stack

Cloud Provider

Second cloud provider, separate from AWS

Primary Region

US-West

Disaster Recovery Region

US-East

Orchestration

Kubernetes

Infrastructure Automation

Terraform

Deployment Model

Active-Passive

Monitoring

Prometheus and Grafana

US-West will serve application traffic during normal operation. US-East will maintain the standby environment for disaster recovery.

3. Infrastructure and Deployment

Reusable Terraform modules will be used to provision the infrastructure.

The proposed workflow includes:

Validate Terraform configuration.

Provision the US-West infrastructure.

Configure Kubernetes resources.

Deploy the approved container image.

Configure database and application services.

Prepare the US-East standby environment.

Configure monitoring and health checks.

Validate disaster recovery readiness.

4. Disaster Recovery and Failover

The proposed architecture follows an active-passive disaster recovery strategy.

Primary Region – US-West

Handles normal application traffic.

Runs the dedicated tenant application.

Maintains primary database services.

Standby Region – US-East

Maintains standby application infrastructure.

Receives database backups or replication data.

Remains ready for disaster recovery activation.

Proposed Failover Process:

Monitor primary region health.

Detect regional service failure.

Initiate recovery procedures.

Promote or restore the standby database.

Activate application services in US-East.

Update DNS or traffic routing.

Verify application health and availability.

RPO (Recovery Point Objective) and RTO (Recovery Time Objective) will be finalized according to business requirements and database replication capabilities.

Failback to US-West will require data consistency validation and an approved recovery procedure.

5. Data Residency and Security

This change applies to US-based tenants.

US tenant application data will remain within approved US regions.

Database backups and logs will follow regional data residency requirements.

European tenant data must remain within approved EU regions.

Secrets and access permissions will be managed independently.

Encryption will be applied to data in transit and at rest.

6. Rollout and Validation

The proposed rollout sequence is:

Validate the second cloud provider configuration.

Provision the US-West dedicated environment.

Deploy and verify the application.

Configure the US-East standby environment.

Validate database recovery procedures.

Perform a controlled failover test.

Verify application availability after failover.

Document recovery and failback procedures.

7. Risks and Mitigation

Risk

Mitigation

Regional outage

US-East disaster recovery environment

Cloud provider dependency

Provider-specific Terraform modules

Data inconsistency

Database replication and recovery validation

Deployment failure

Health checks and rollback procedures

Security misconfiguration

IAM policies, encryption, and secret management

8. Acceptance Criteria

The change will be considered complete when:

A second dedicated stack is deployed on a different cloud provider.

US-West application deployment is successful.

US-East standby infrastructure is configured.

Database recovery is validated.

Regional failover testing is successful.

Security and access controls are verified.

EU tenant data remains within approved EU regions.

Deployment and disaster recovery documentation is available.

9. Implementation Status

This document describes a proposed infrastructure expansion.

The second cloud provider deployment, US-West application stack, US-East standby environment, cross-cloud integration, and regional failover have not been implemented or tested in the current demonstration.
