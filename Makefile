export CORE_VERSION=0.34.2
export ENTERPRISE_VERSION=0.34.2
export INGRESS_CONTROLLER_VERSION=0.34.2

.PHONY: update
update:
	./scripts/update
