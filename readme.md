# dbt-logistics

Домен логистики: staging → core → mart.

## Витрины

- `mart_logistics_delivery` — доставки
- `mart_logistics_delivery_cost` — стоимость доставки по дням
- `mart_logistics_fulfillment` — отгрузки

## Быстрый старт (dev)

```bash
cd ~/work/dbt-logistics
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
DWH — из ~/work/infra, порт 5440.

Конвенции
stg_<source>_<entity> — staging

dim_<entity> — измерения

fact_<entity> — факты

mart_<domain>_<entity> — витрины

text

---

## 10. Запуск

```bash
cd ~/work/dbt-logistics

# 1. .env
cp .env.example .env

# 2. venv + зависимости
make install
source .venv/bin/activate

# 3. dbt deps
make deps

# 4. Дать права (если ещё нет)
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT CREATE ON DATABASE dwh TO dbt_logistics;"
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT SELECT ON ALL TABLES IN SCHEMA raw TO dbt_logistics;"

# 5. Создать raw.* таблицы (если ещё нет) — см. ниже
# 6. Запустить
cd ~/work/dbt-logistics
make run
make test# dbt-logistics

Домен логистики: staging → core → mart.

## Витрины

- `mart_logistics_delivery` — доставки
- `mart_logistics_delivery_cost` — стоимость доставки по дням
- `mart_logistics_fulfillment` — отгрузки

## Быстрый старт (dev)

```bash
cd ~/work/dbt-logistics
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
DWH — из ~/work/infra, порт 5440.

Конвенции
stg_<source>_<entity> — staging

dim_<entity> — измерения

fact_<entity> — факты

mart_<domain>_<entity> — витрины

text

---

## 10. Запуск

```bash
cd ~/work/dbt-logistics

# 1. .env
cp .env.example .env

# 2. venv + зависимости
make install
source .venv/bin/activate

# 3. dbt deps
make deps

# 4. Дать права (если ещё нет)
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT CREATE ON DATABASE dwh TO dbt_logistics;"
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT SELECT ON ALL TABLES IN SCHEMA raw TO dbt_logistics;"

# 5. Создать raw.* таблицы (если ещё нет) — см. ниже
# 6. Запустить
cd ~/work/dbt-logistics
make run
make test
