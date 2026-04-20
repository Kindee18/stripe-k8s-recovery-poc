.PHONY: lint preview rollback help

help:
	@echo "Stripe Production Recovery PoC: Automated K8s Rollback"
	@echo ""
	@echo "Usage:"
	@echo "  make lint      Verify Helm chart syntax"
	@echo "  make preview   Generate Kubernetes manifests from template"
	@echo "  make rollback  Simulate automated post-deployment recovery"

lint:
	@echo "[SETUP] Linting Helm chart..."
	@helm lint helm/api-service

preview:
	@echo "[ANALYSIS] Previewing generated manifests..."
	@helm template helm/api-service

rollback:
	@echo "[START] Simulating automated rollback scenario..."
	@bash scripts/rollback_guard.sh "stripe-api-svc"
