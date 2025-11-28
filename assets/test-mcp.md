---
discipline: Test MCP Server
type: practical
module: "1: Testing"
lesson: "1.1: MCP Test"
---

## [plan] План тестування

- Тест таблиць
- Тест коду
- Тест inline code

## [content] Тест форматування

**Важливо:** Використовуйте `config.json` для налаштувань.

Основні команди:
- `gcloud auth login` для **авторизації**
- Встановіть `PROJECT_ID` змінну
- Використовуйте `--region` параметр

## [content] Тест коду

Приклад команди:

```bash
gcloud compute instances list
echo "Test"
```

Змінна `CI_COMMIT_SHA` містить хеш коміту.

## [content] Тест таблиці

| Змінна | Призначення |
|--------|-------------|
| `GCP_PROJECT_ID` | ID проекту |
| `DATABASE_URL` | Підключення |
