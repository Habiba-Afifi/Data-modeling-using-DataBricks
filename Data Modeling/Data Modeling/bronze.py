# Databricks notebook source
last_load_data='2024-10-01'

# COMMAND ----------

if spark.catalog.tableExists("datamodeling.bronze.bronzetable"):
    last_laod_data=spark.sql("select max(order_date) from datamodeling.bronze.bronzetable").collect()[0][0]
else:
    last_laod_data='2024-10-01'


# COMMAND ----------

spark.sql(f""" select * from datamodeling.default.source
          where order_date >= '{last_laod_data}'""").createOrReplaceTempView("bronze_source")

# COMMAND ----------

# MAGIC %sql
# MAGIC select * from bronze_source;
# MAGIC

# COMMAND ----------

# MAGIC %sql
# MAGIC create or replace table datamodeling.bronze.bronzetable
# MAGIC as
# MAGIC select * from datamodeling.default.source;