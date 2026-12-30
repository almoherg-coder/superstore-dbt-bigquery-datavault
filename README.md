# Superstore Data Mart with dbt, BigQuery and Data Vault

A small analytics project that turns the Superstore sales data into a tested, documented star schema in Google BigQuery. The data first passes through a simplified Data Vault 2.0 layer (hubs, link, satellites) and is then published as reporting-ready fact and dimension tables.

## Architecture

![Lineage graph](images/lineage.png)

| Layer | Models | Purpose |
|---|---|---|
| Source | `raw.superstore` | CSV loaded into BigQuery (9,994 rows) |
| Staging | `stg_superstore`, `stg_superstore_hashed` | Clean column names and types, add hash keys and hashdiffs |
| Data Vault | `hub_customer`, `hub_product`, `link_order_line`, `sat_customer`, `sat_product`, `sat_order_line` | Store business keys, relationships and descriptive attributes |
| Reporting | `dim_customer`, `dim_product`, `fact_sales` | Star schema for analysts and BI tools |

## Tech stack
BigQuery, dbt Core (dbt-bigquery), SQL, Data Vault 2.0 modeling, dimensional modeling (star schema), dbt tests and generated documentation, Git, Python.

## Data quality
- 11 models and 37 data tests (`unique`, `not_null`, `relationships` and two custom SQL tests), all passing.
- `dim_customer` keeps one row per customer, using the version from the most recent order. A custom test checks that total sales in the star schema match staging.
- Row counts are checked across layers: 9,994 order lines, 793 customers, 1,862 products.
- Finding: 32 product IDs have more than one name or category in the source. The satellite keeps every version, and `dim_product` keeps the version from the most recent order so there is one row per product. The raw data is never modified.

## Design decisions
- Raw data stays untouched. Business rules are applied in the reporting layer only.
- The shipping address is stored with the order line, because one customer ships to different addresses.
- Staging models are views. Vault and reporting models are tables.
- Hash keys (`md5`) connect hubs, link and satellites.

## How to run
1. Create a BigQuery dataset `raw` (location EU) and upload the Superstore CSV as table `superstore`.
2. Install dbt: `pip install dbt-bigquery`
3. Authenticate: `gcloud auth application-default login`
4. Create a dbt profile named `superstore_dbt` (method oauth, dataset `analytics`, location EU).
5. Run `dbt build` to create all models and run all tests.
6. Run `dbt docs generate` and `dbt docs serve` to browse the documentation and lineage graph.

## Simplifications and next steps
- This is a compact, hand-written Data Vault. Load timestamps are run times and models rebuild fully.
- Possible improvements: incremental loading, an order hub, the `automate_dv` package, a date dimension, and CI checks on pull requests.

## Data source
[Kaggle Superstore dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

## Author
Georgios Almoher
