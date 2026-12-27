# Kubernetes Operations Runbook

## 1. Overview
This runbook describes basic troubleshooting and recovery procedures for the Cloud Agnostic Platform running on Minikube Kubernetes.

## 2. Check Cluster Health

Command:
```bash
kubectl get nodes
kubectl get pods
kubectl get services
```

Expected Result:
- Kubernetes node should be Ready.
- Application pods should be Running.
- Required services should be available.

## 3. Pod Failure Troubleshooting

Check pod status:
```bash
kubectl get pods
```

Describe the affected pod:
```bash
kubectl describe pod <pod-name>
```

Check container logs:
```bash
kubectl logs <pod-name>
```

If the pod is managed by a Deployment, Kubernetes will attempt to maintain the desired replica count.

## 4. Deployment Failure Troubleshooting

Check deployments:
```bash
kubectl get deployments
```

Check rollout status:
```bash
kubectl rollout status deployment/<deployment-name>
```

Inspect deployment events:
```bash
kubectl describe deployment <deployment-name>
```

## 5. Application Health Checks

API Liveness Endpoint:
`/healthz`

API Readiness Endpoint:
`/readyz`

Verified Results:
- Liveness: healthy
- Readiness: true

## 6. Rollback Procedure

Check deployment history:
```bash
kubectl rollout history deployment/<deployment-name>
```

Perform rollback:
```bash
kubectl rollout undo deployment/<deployment-name>
```

Verify rollback:
```bash
kubectl rollout status deployment/<deployment-name>
kubectl get pods
```

## 7. Database and Redis Checks

PostgreSQL:
```bash
kubectl exec postgres-0 -- pg_isready -U appuser
```

Redis:
```bash
kubectl exec redis-0 -- redis-cli ping
```

Expected Redis response: PONG.

## 8. Current Environment Status

- Kubernetes Platform: Minikube
- API Replicas: 2
- Frontend Replicas: 2
- Worker Replicas: 1
- PostgreSQL: Running
- Redis: Running
- Liveness Probe: Verified
- Readiness Probe: Verified
- Backup and Restore Demonstration: Passed

## 9. Limitations

- Deployment is running locally on Minikube.
- Automated disaster recovery is not implemented.
- Automated metric-based rollback is not implemented.
- Production incident recovery procedures require further validation.
