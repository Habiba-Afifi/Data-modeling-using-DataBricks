-- Databricks notebook source
select * from datamodeling.sliver.sliver_table

-- COMMAND ----------

-- MAGIC %python
-- MAGIC spark.sql("select * from datamodeling.sliver.sliver_table").columns

-- COMMAND ----------

select * from datamodeling.sliver.sliver_table

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Building Data Modeling(Dimensions & facts)
-- MAGIC
-- MAGIC

-- COMMAND ----------

-- MAGIC %md
-- MAGIC CUSTOMERS DIMENSION

-- COMMAND ----------

create or replace table datamodeling.gold.DimCustomers
as
select customer_id,customr_name,customer_email,
row_number() over(order by customer_id ) as DimCustomerKey
from datamodeling.sliver.sliver_table;



-- COMMAND ----------

select * from datamodeling.gold.DimCustomers

-- COMMAND ----------

-- MAGIC %md
-- MAGIC PRODUCT DIMENSION

-- COMMAND ----------

create or replace table datamodeling.gold.DimProduct
as
with cte as (
select distinct(product_id),product_name,product_category
from datamodeling.sliver.sliver_table)

select *,row_number() over(order by product_id ) as DimProductKey from cte 


-- COMMAND ----------

-- MAGIC %md
-- MAGIC PAYMENT DIMENSION

-- COMMAND ----------

create or replace table datamodeling.gold.DimPayment
as
with cte as (
select distinct(payment_type)
from datamodeling.sliver.sliver_table)

select *,row_number() over(order by payment_type
 ) as DimPayment from cte 

-- COMMAND ----------

select * from datamodeling.gold.DimPayment

-- COMMAND ----------

-- MAGIC %md
-- MAGIC   REGION DIMENSION
-- MAGIC

-- COMMAND ----------

create or replace table datamodeling.gold.DimRegion
as
with cte as (
select distinct(country)
from datamodeling.sliver.sliver_table)

select *,row_number() over(order by country ) as DimRegionKey from cte 

-- COMMAND ----------

select * from datamodeling.gold.DimRegion

-- COMMAND ----------

-- MAGIC %md
-- MAGIC SALES DIMENSION

-- COMMAND ----------

create or replace table datamodeling.gold.DimSales
as
select  
row_number() over(order by order_id ) as DimSalestKey,  
  order_id ,
  order_date ,
  customer_id ,
  customr_name ,
  customer_email ,
  product_id ,
  product_name ,
  product_category ,
  payment_type ,
  country ,
  last_updated ,
  data_processing_date  
 from datamodeling.sliver.sliver_table;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC FACT TABLE

-- COMMAND ----------

-- MAGIC %md
-- MAGIC fact table should only contain numeric values , so i loaded  only keys & measures.

-- COMMAND ----------

create or replace table datamodeling.gold.fact 
as
SELECT 
s.DimSalestKey,
r.DimRegionKey,
p.DimPayment,
pr.DimProductKey,
c.DimCustomerKey,
f.quantity,
f.unit_price
FROM datamodeling.sliver.sliver_table f
LEFT JOIN datamodeling.gold.DimRegion as r
ON f.country=r.country
LEFT JOIN datamodeling.gold.DimPayment as p
ON f.payment_type=p.payment_type
LEFT JOIN datamodeling.gold.DimProduct as pr
ON f.product_id=pr.product_id
LEFT JOIN datamodeling.gold.DimCustomers as c 
ON f.customer_id=c.customer_id
LEFT JOIN datamodeling.gold.DimSales as s
ON f.order_id=s.order_id

