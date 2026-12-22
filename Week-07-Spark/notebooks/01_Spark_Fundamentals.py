# Databricks notebook source
spark.sql("CREATE SCHEMA IF NOT EXISTS cle_catalog.spark_practice")

spark.sql("""
CREATE VOLUME IF NOT EXISTS
cle_catalog.spark_practice.raw_data
""")

display(spark.sql(
    "SHOW VOLUMES IN cle_catalog.spark_practice"
))

# COMMAND ----------

print("Spark Version:", spark.version)

print("Spark Session:")
print(spark)

# COMMAND ----------

file_path = "/Volumes/cle_catalog/spark_practice/raw_data/employees.csv"

df = (
    spark.read
    .option("header", True)
    .option("inferSchema", True)
    .csv(file_path)
)

display(df)

# COMMAND ----------

df.printSchema()

print("Total Employees:", df.count())
print("Total Columns:", len(df.columns))

df.show(5)

# COMMAND ----------

selected_df = df.select(
    "employee_id",
    "name",
    "department",
    "salary"
)

display(selected_df)

# COMMAND ----------

from pyspark.sql.functions import col

filtered_df = df.filter(col("salary") > 70000)

display(filtered_df)

# COMMAND ----------

it_employees = df.filter(
    (col("department") == "IT") &
    (col("experience") >= 5)
)

display(it_employees)

# COMMAND ----------

updated_df = df.withColumn(
    "annual_salary",
    col("salary") * 12
).withColumn(
    "bonus",
    col("salary") * 0.10
)

display(updated_df)

# COMMAND ----------

modified_df = df.withColumnRenamed(
    "name",
    "employee_name"
).drop("city")

display(modified_df)

# COMMAND ----------

sorted_df = df.orderBy(
    col("salary").desc()
)

display(sorted_df)

# COMMAND ----------

display(
    df.select("department").distinct()
)

display(
    df.select("city").distinct()
)

# COMMAND ----------

from pyspark.sql.functions import (
    sum,
    avg,
    count,
    max,
    min,
    round
)

department_summary = df.groupBy(
    "department"
).agg(
    count("*").alias("employee_count"),
    sum("salary").alias("total_salary"),
    round(avg("salary"), 2).alias("average_salary"),
    max("salary").alias("highest_salary"),
    min("salary").alias("lowest_salary")
).orderBy("department")

display(department_summary)

# COMMAND ----------

from pyspark.sql.functions import when

classified_df = df.withColumn(
    "salary_category",
    when(col("salary") >= 80000, "High")
    .when(col("salary") >= 60000, "Medium")
    .otherwise("Low")
)

display(classified_df)

# COMMAND ----------

department_data = [
    ("IT", "Technology", 500000),
    ("HR", "Human Resources", 200000),
    ("Finance", "Financial Operations", 350000),
    ("Marketing", "Business Development", 300000)
]

department_columns = [
    "department",
    "department_description",
    "department_budget"
]

departments_df = spark.createDataFrame(
    department_data,
    department_columns
)

display(departments_df)

# COMMAND ----------

joined_df = df.join(
    departments_df,
    on="department",
    how="inner"
)

display(joined_df)

# COMMAND ----------

lazy_df = (
    df.filter(col("salary") > 60000)
    .select("name", "department", "salary")
    .orderBy(col("salary").desc())
)

print("Transformations defined")

lazy_df.explain(mode="extended")

# COMMAND ----------

print("Count action:", lazy_df.count())

print("Show action:")
lazy_df.show()

print("Take action:")
print(lazy_df.take(3))

# COMMAND ----------

from pyspark.sql.functions import spark_partition_id

display(
    df.withColumn("partition_id", spark_partition_id())
    .groupBy("partition_id")
    .count()
)

# COMMAND ----------

repartitioned_df = df.repartition(4)

display(
    repartitioned_df
    .withColumn("partition_id", spark_partition_id())
    .groupBy("partition_id")
    .count()
    .orderBy("partition_id")
)

repartitioned_df.explain()

# COMMAND ----------

coalesced_df = repartitioned_df.coalesce(2)

display(
    coalesced_df
    .withColumn("partition_id", spark_partition_id())
    .groupBy("partition_id")
    .count()
)

coalesced_df.explain()

# COMMAND ----------

wide_df = df.groupBy("department").agg(
    sum("salary").alias("total_salary")
)

wide_df.explain(mode="formatted")

display(wide_df)

# COMMAND ----------

distributed_df = spark.range(0, 100000, 1, 4)

result_df = distributed_df.withColumn(
    "group_id",
    col("id") % 10
).groupBy("group_id").count()

display(result_df)

result_df.explain(mode="formatted")

# COMMAND ----------

# MAGIC %md
# MAGIC ## Apache Spark Architecture
# MAGIC
# MAGIC - Driver: Coordinates Spark application execution and schedules tasks.
# MAGIC - Executors: Execute distributed tasks and process data partitions.
# MAGIC - Lazy Evaluation: Transformations are evaluated when computation is triggered by an action.
# MAGIC - Transformations: Operations such as select, filter and groupBy.
# MAGIC - Actions: Operations such as count, show and collect.
# MAGIC - Partitions: Logical divisions of data used for parallel processing.
# MAGIC - Shuffle: Redistribution of data across partitions.
# MAGIC - Narrow Transformation: Operations such as select and filter that do not require redistribution.
# MAGIC - Wide Transformation: Operations such as groupBy that can require a shuffle.
# MAGIC
# MAGIC Databricks Serverless automatically manages the underlying compute infrastructure.

# COMMAND ----------

assert df.count() == 20

assert len(df.columns) == 6

assert df.select("department").distinct().count() == 4

assert joined_df.count() == 20

assert result_df.count() == 10

print("All validation checks passed!")
print("Week 7 Spark Fundamentals completed successfully!")

# COMMAND ----------

