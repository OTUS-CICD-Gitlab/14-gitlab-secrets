include .env

get-secret:
	curl -s -H "X-Vault-Token: $(VAULT_ROOT_TOKEN)" "${VAULT_ADDR}/v1/secret/data/mydatabase"

build-push-gitlab-com:
	docker login registry.gitlab.com -u nick.osipov.91@gmail.com -p
	docker build -t registry.gitlab.com/nickosipov/otus-gitlab-secrets:deployer -f Dockerfile.deploy .
	docker push registry.gitlab.com/nickosipov/otus-gitlab-secrets:deployer