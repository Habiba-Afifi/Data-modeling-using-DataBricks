-- Databricks notebook source
create table datamodeling.default.scdtype1_source
(
  prod_id int,
  prod_name string,
  prod_cat string,
  process_date date
)

-- COMMAND ----------

insert into datamodeling.default.scdtype1_source
values
(1,'prod1','cat1',current_date()),
(2,'prod2','cat2',current_date()),
(3,'prod3','cat3', current_date()),
(4,'prod4','cat4',current_date())

-- COMMAND ----------

create table datamodeling.gold.scdtype1_source
(
  prod_id int,
  prod_name string,
  prod_cat string,
  process_date date
)

-- COMMAND ----------

-- MAGIC %python
-- MAGIC spark.sql("select * from datamodeling.default.scdtype1_source").createOrReplaceTempView("src")

-- COMMAND ----------

merge into datamodeling.gold.scdtype1_source t
using src as s
on t.prod_id = s.prod_id
when matched and s.process_date >= t.process_date then
update set *
when not matched then insert *

-- COMMAND ----------

select * from datamodeling.gold.scdtype1_source

-- COMMAND ----------

-- MAGIC %md
-- MAGIC SCD TYPE 2

-- COMMAND ----------

create table datamodeling.default.scdtype2_source
(
  prod_id int,
  prod_name string,
  prod_cat string,
  process_date date
)

-- COMMAND ----------

insert into datamodeling.default.scdtype2_source
values
(1,'prod1','cat1',current_date()),
(2,'prod2','cat2',current_date()),
(3,'prod3','cat3', current_date()),
(4,'prod4','cat4',current_date())

-- COMMAND ----------

create table datamodeling.gold.scdtype2_source
(
  prod_id int,
  prod_name string,
  prod_cat string,
  process_date date,
  sart_date date,
  end_date date,
  is_current boolean
)

-- COMMAND ----------

select * , date(current_timestamp) as start_date,
'3000-12-31' as end_date,
'Y' as is_current
from datamodeling.default.scdtype2_source

-- COMMAND ----------

-- MAGIC %python
-- MAGIC spark.sql("""select * , date(current_timestamp) as start_date,
-- MAGIC '3000-12-31' as end_date,
-- MAGIC 'Y' as is_current
-- MAGIC from datamodeling.default.scdtype2_source""").createOrReplaceTempView("srctype2")

-- COMMAND ----------

merge into datamodeling.gold.scdtype2_source as trg
using srctype2 as s
on s.prod_id = trg.prod_id
and trg.is_current='Y'
when matched and(
  s.prod_name <> trg.prod_name or
  s.prod_cat <> trg.prod_cat or
  s.process_date> trg.process_date
)
then update set 
trg.end_date=current_timestamp(),
trg.is_current='N'


-- COMMAND ----------

merge into datamodeling.gold.scdtype2_source as trg
using srctype2 as s
on s.prod_id = trg.prod_id
and trg.is_current='Y'
when not  matched then insert
(
  prod_id,
  prod_name,
  prod_cat,
  process_date,
  sart_date,
  end_date,
  is_current
) values
(
  s.prod_id,
  s.prod_name,
  s.prod_cat,
  s.process_date,
  s.start_date,
  s.end_date,
  s.is_current
)

-- COMMAND ----------

select * from datamodeling.gold.scdtype2_source

-- COMMAND ----------

update datamodeling.gold.scdtype2_source  
set prod_cat="NEW CATEHORY"
where prod_id=1

-- COMMAND ----------

update datamodeling.gold.scdtype2_source  
set prod_cat="cat1"
where prod_id=1

-- COMMAND ----------

select * from datamodeling.gold.scdtype2_source