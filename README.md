# OTUS. HashiCorp Vault в GitLab CI/CD

## План работы

1. Развернем тестовую MySQL в Docker на отдельной ВМ.
2. Развернем Vault в Docker на отдельной ВМ.
3. Настроим секреты в Vault.
    * Зададим переменные окружения
    * Создадим секреты для MySQL
    * Создадим роль для MySQL
    * Создадим policy для секретов MySQL
    * Создадим роль для GitLab CI/CD
4. Настроим GitLab CI/CD для работы с секретами:
    * GitLab Variables.
    * Vault Root Token.
    * Vault JWT Auth Method.
