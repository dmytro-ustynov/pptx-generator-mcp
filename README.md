# PPTX Generator MCP Server

MCP сервер для генерації презентацій ВІТІ з Markdown.

## Встановлення

```bash
cd ~/pptx-generator-mcp
npm install
```

## Налаштування Claude Desktop

Додайте до файлу конфігурації Claude Desktop:

**macOS**: `~/Library/Application Support/Claude/claude_desktop_config.json`

```json
{
  "mcpServers": {
    "pptx-generator": {
      "command": "node",
      "args": ["/Users/dmytroustynov/pptx-generator-mcp/mcp-server.js"]
    }
  }
}
```

Після цього перезапустіть Claude Desktop.

## Доступні інструменти

| Інструмент | Опис |
|------------|------|
| `generate_presentation` | Створити PPTX з Markdown |
| `get_template` | Отримати шаблон Markdown |
| `get_config` | Переглянути конфігурацію |
| `update_instructor` | Оновити дані викладача |
| `list_presentations` | Список створених презентацій |

## Використання

### Крок 1: Обговорення теми
Просто спілкуйтесь з Claude про тему заняття.

### Крок 2: Запит шаблону
"Покажи шаблон для презентації"

### Крок 3: Генерація
"Створи презентацію про Python декоратори"

### Крок 4: Результат
Файл буде збережено в `~/pptx-generator-mcp/output/`

## Формат Markdown

```markdown
---
discipline: Крос-платформне програмування
type: lecture
module: "5: Системне адміністрування"
lesson: "5.4: Моніторинг процесів"
---

## [plan] План заняття
- Тема 1
- Тема 2

## [divider] 🔹 Частина 1: Назва

## [content] Заголовок
- Пункт 1
- Пункт 2

## [code] Приклад
```python
print("Hello")
```


## Типи слайдів

- `[plan]` - План заняття (порядок денний)
- `[divider]` - Розділювач між частинами
- `[content]` - Звичайний слайд з буллетами
- `[code]` - Слайд з кодом (темний фон)

## Типи занять

- `lecture` - Лекційне заняття
- `practical` - Практичне заняття  
- `group` - Групове заняття

## Структура проєкту

```
pptx-generator-mcp/
├── mcp-server.js      # MCP сервер
├── generator.js       # Логіка генерації
├── config.json        # Налаштування стилів
├── package.json       # Залежності
├── assets/
│   └── viti-logo.png  # Логотип
└── output/            # Згенеровані презентації
```

## Кольори ЗСУ

- Степ: `#6A653A`
- Золото: `#F39200`
- Мундир: `#4D4634`
