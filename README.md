# data engineering data-warehousing project
1. Data Architecture
Options available;
a. Data Warehouse [Acommodates structured Data only]
b. Datalake [Houses structure, semi-structured and unstructured data]
c. Lakehouse [a hybrid of the above two]
d. Data Mesh [Decentralised management system to avoid bottlenecks]
On this project we are using a data warehouse using the Medallion Architecture;
----------------------------------------------------------------------------------------------------------------------
1. The Inmon approach is a top-down data warehouse methodology introduced by Bill Inmon that builds a single, 
normalized enterprise data warehouse (EDW) first, then feeds departmental data marts from that central core

Landing Zone-> EDW (3NF) -> Data Mart -> Dashboards


2. The Kimball approach is a bottom-up data warehouse methodology 
that builds business-process-specific dimensional data marts (using star schemas) first, 
then ties them together into a virtual enterprise warehouse via conformed dimensions.

Landing Zone-> EDW (3NF) -> Data Mart -> Dashboards

3.  Medallion Architecture is a logical data lakehouse design pattern (popularized by Databricks) that 
organizes data quality into three progressive tiers—Bronze, Silver, and Gold—rather than prescribing a 
specific relational or dimensional table structure.

The Three Layers
1. Bronze (Raw Ingestion): Stores an immutable, append-only copy of raw source data 
(JSON, Parquet, CSV, CDC logs) in its original schema, plus ingestion metadata
 (load timestamps, source file names). Acts as your replayable system of record.
-Helps with debugging
-tables
-Full load: Truncate and insert
-Data transformation:None
-Data Modelling:none - as is

2. Silver (Cleansed & Conformed): Deduplicates, validates, casts data types, handles nulls, 
and standardizes entities across sources into an enterprise-wide curated layer.
-Clean and standardized layer.
-Tables
-Full load: Truncate and insert
-Data transformation: Various types; cleaning, standardization, normalisation, derived columns, enrichment 
-Data Modelling:none - as is
				
3. Gold (Business-Level Aggregates & Serving): Models data specifically for end-user consumption—BI dashboards, 
ad-hoc SQL analytics, ML feature stores, and data products
-Provide data to be consumed by BI
-Use Views to expose data
-Full load:None
-Data transformation:Data integration, aggregation, business logic and rules, basic data transformations.
--Data Modelling:star-schema, aggregated objects, flat tables
---------------------------------------------------------------------------------------------------------------------

Separation of Concerns [SOC]
-Modularising of the system.
---------------------------------------------------------------------------------------------------------------------

Establish Naming Convernsions




