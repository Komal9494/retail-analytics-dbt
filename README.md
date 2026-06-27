# Retail Analytics — dbt + DuckDB

End-to-end dbt project transforming raw Brazilian e-commerce data
(Olist dataset) into a clean analytical layer using staging models,
a fact table, and automated data quality tests.

## Tools
- dbt Core 1.10
- DuckDB 1.4 (local, zero infrastructure required)
- Python 3.9

## Dataset
Olist Brazilian E-Commerce — public dataset, 100k+ orders (2016–2018).
Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Project structure
models/
  staging/
    stg_orders.sql         — cleaned and typed order records
    stg_order_items.sql    — cleaned line items with calculated total value
  marts/
    fct_order_summary.sql  — one row per order, delivery days and total spend
  schema.yml               — data quality tests (unique, not_null, accepted_values)
seeds/
  olist_orders_dataset.csv
  olist_order_items_dataset.csv

## How to run
pip3 install dbt-duckdb
dbt seed
dbt run
dbt test
dbt docs generate && dbt docs serve

## Tests
8 data quality tests across staging and mart layers:
unique and not_null checks on all primary keys, not_null on price,
and accepted_values validation on order_status.
