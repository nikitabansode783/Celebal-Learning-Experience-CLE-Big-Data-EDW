# Databricks notebook source
file_path = "/Volumes/cle_catalog/retail/raw_data/sales.csv"

df = (
    spark.read
    .option("header", True)
    .option("inferSchema", True)
    .csv(file_path)
)

display(df)

# COMMAND ----------

df.printSchema()

print("Total records:", df.count())
print("Total columns:", len(df.columns))

# COMMAND ----------

from pyspark.sql.functions import col

sales_df = df.withColumn(
    "revenue",
    col("quantity") * col("unit_price")
)

display(sales_df)

# COMMAND ----------

(
    sales_df.write
    .format("delta")
    .mode("overwrite")
    .saveAsTable("cle_catalog.retail.sales")
)

print("Sales table created successfully")

# COMMAND ----------

sales_table = spark.table(
    "cle_catalog.retail.sales"
)

display(sales_table)

# COMMAND ----------

spark.sql(
    "SHOW TABLES IN cle_catalog.retail"
).show()

# COMMAND ----------

