-- Databricks notebook source
select *  from datamodeling.bronze.bronzetable;

-- COMMAND ----------

UPDATE datamodeling.bronze.bronzetable
SET data_processing_date = CURRENT_DATE;


-- COMMAND ----------

select * from datamodeling.bronze.bronzetable

-- COMMAND ----------

-- MAGIC %md
-- MAGIC MERGE USING PYSPARK
-- MAGIC

-- COMMAND ----------

-- MAGIC %python
-- MAGIC
-- MAGIC spark.sql("""
-- MAGIC     SELECT * FROM datamodeling.bronze.bronzetable
-- MAGIC """).createOrReplaceTempView("sliver_source")
-- MAGIC
-- MAGIC # Step 2: Create the target table only if it doesn't exist
-- MAGIC if spark.catalog.tableExists("datamodeling.sliver.sliver_table"):
-- MAGIC     print("✅ sliver_table already exists.")
-- MAGIC else:
-- MAGIC     spark.sql("""
-- MAGIC         CREATE TABLE datamodeling.sliver.sliver_table AS
-- MAGIC         SELECT * FROM sliver_source
-- MAGIC     """)
-- MAGIC     print("✅ sliver_table created successfully.")
-- MAGIC

-- COMMAND ----------

select * from datamodeling.sliver.sliver_table;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC MERGE USING SQL
-- MAGIC

-- COMMAND ----------

-- MAGIC %python
-- MAGIC # Create the temp view 'sliver_source' from the bronze table
-- MAGIC spark.sql(
-- MAGIC     """
-- MAGIC     SELECT * FROM datamodeling.bronze.bronzetable
-- MAGIC     """
-- MAGIC ).createOrReplaceTempView("sliver_source")

-- COMMAND ----------

MERGE INTO datamodeling.sliver.sliver_table AS target
USING sliver_source AS source
ON target.order_id = source.order_id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *

-- COMMAND ----------

select * from datamodeling.sliver.sliver_table;

-- COMMAND ----------

delete from datamodeling.sliver.sliver_table
where customer_email ='sara.hassan@example.com' or customer_email ='sara.hassan@example.com'

-- COMMAND ----------

delete from datamodeling.sliver.sliver_table
where customr_name='Omar ahmed'

-- COMMAND ----------

select distinct(*) from datamodeling.sliver.sliver_table

-- COMMAND ----------

DELETE FROM  datamodeling.sliver.sliver_table
WHERE order_id IN (
    SELECT order_id FROM (
        SELECT order_id,
               ROW_NUMBER() OVER (PARTITION BY order_id, customr_name, product_name, order_date
                                  ORDER BY data_processing_date DESC) AS rn
        FROM datamodeling.bronze.bronzetable
    ) t
    WHERE rn > 1
);
