# TICK Stack Monitoring

## Описание
Готовое решение для мониторинга на базе TICK-стека (Telegraf + InfluxDB + Chronograf + Kapacitor).

## Возможности
- 📊 Сбор метрик CPU, RAM, Disk, Network
- 🐳 Мониторинг Docker контейнеров
- 📝 Сбор логов Docker контейнеров
- 📈 Визуализация в Chronograf
- ⚠️ Алерты через Kapacitor

## Быстрый старт

### 1. Клонировать репозиторий
```bash
git clone https://github.com/aleksey-dubrovin/tick-monitoring.git
cd tick-monitoring
# Отредактируйте .env при необходимости .env
make init
make up
```
Доступ к Chronograf http://localhost:8888 Login: admin / admin123 (если включена аутентификация)

Лицензия
MIT