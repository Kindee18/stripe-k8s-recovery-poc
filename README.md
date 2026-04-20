# [GUARD] Stripe Production Recovery: Automated K8s Rollback

## Project Overview
This PoC demonstrates a **Production-Grade Automated Recovery Workflow** designed for the extreme reliability requirements of the Stripe API platform.

The project combines **Helm** packaging with a **Custom Rollback Sentinel** (Bash) that monitors post-deployment health metrics. If service error rates spike above 5% immediately after a push, the system automatically triggers a rollback to the previous stable revision, ensuring zero-downtime for global users.

## [FEATURE] The Edge: Why This Matters for Stripe
*   **Self-Correcting Deployments:** Moves beyond simple CI/CD to implement a "Verify-Then-Commit" lifecycle for infrastructure.
*   **Tier 0 Stability:** Specifically designed to protect critical API infrastructure from faulty releases.
*   **Operational Maturity:** Demonstrates a deep understanding of rolling update strategies and automated incident remediation.

## [STACK] Technical Stack
*   **Orchestration:** Kubernetes (Production-Standard)
*   **Packaging:** Helm v3
*   **Automation:** Bash (Recovery Logic)
*   **Deployment:** RollingUpdate Strategy

## [START] How It Works
1.  **Deploy:** The API service is deployed via Helm using a safe `RollingUpdate` strategy (zero unavailable replicas).
2.  **Monitor:** The `rollback_guard` script simulates monitoring real-time error rates via logs or Prometheus.
3.  **Analyze:** If the error rate exceeds the 5% threshold, an incident is identified.
4.  **Recover:** The system automatically issues a `helm rollback`, restoring the environment to its last-known healthy state.

## [SETUP] Local Verification
You can simulate the production recovery locally:
```bash
# Verify the chart logic
make lint

# Run the automated rollback simulation
make rollback
```

---
**Built for the Stripe Production Engineering Team.**
