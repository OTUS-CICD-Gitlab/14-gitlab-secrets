# Запустим vault
docker compose up
docker exec -it vault sh

# Зададим переменные окружения
export VAULT_TOKEN=hvs.1obgwKZ7k3wmpzxRaMN5YFCY

# Создаем секрет для базы данных
vault kv put secret/mydatabase \
    user="root" \
    password="password" \
    host="130.193.36.16" \
    dbname="test_database"

# Проверяем, что секрет доступен через CLI
vault kv get secret/mydatabase

# Включаем новый JWT auth метод
vault auth enable jwt

# Настраиваем конфигурацию для нового пути
vault write auth/jwt/config \
    oidc_discovery_url="https://gitlab.com" \
    bound_issuer="https://gitlab.com"


# Создаем политику для проекта
vault policy write otus-gitlab-secrets-policy - <<EOF
path "secret/data/mydatabase" {
  capabilities = ["read"]
}
EOF

# Создаем роль
vault write auth/jwt/role/otus-gitlab-secrets-role - <<EOF
{
  "role_type": "jwt",
  "policies": ["otus-gitlab-secrets-policy"],
  "token_explicit_max_ttl": 6000,
  "user_claim": "user_email",
  "bound_audiences": ["http://158.160.49.221:8200"],
  "bound_claims": {
    "project_id": "71078280",
    "ref": "main"
  }
}
EOF
