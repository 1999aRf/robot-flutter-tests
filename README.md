# Robot Framework Flutter Web Tests

Автоматизированные тесты для Flutter веб-приложения с использованием Robot Framework и Browser library.

## Установка

1. Создайте виртуальное окружение:
```bash
python3 -m venv venv
source venv/bin/activate  # на macOS/Linux
# или
venv\Scripts\activate  # на Windows
```

2. Установите зависимости:
```bash
pip install -r requirements.txt
```

3. Инициализируйте Browser library (установит Playwright):
```bash
rfbrowser init
```

## Запуск тестов

1. Запустите Flutter веб-приложение:
```bash
flutter run -d chrome
```

2. Обновите URL в `web/tests/add_task.robot` (переменная `${URL}`)

3. Запустите тесты:
```bash
robot web/tests/
```

## Структура проекта

```
web/
  ├── resources/
  │   └── keywords.robot    # Ключевые слова (reusable keywords)
  └── tests/
      └── add_task.robot    # Тестовые сценарии
```

## Результаты

Результаты тестов сохраняются в папке `results/`:
- `log.html` - детальный лог выполнения
- `report.html` - отчет о результатах
- `output.xml` - XML отчет для CI/CD

