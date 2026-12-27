import pandas as pd
import sqlite3

# Load the dataset
df = pd.read_csv("data/rent.csv")

# Put into a SQLite database
conn = sqlite3.connect(":memory:")
df.to_sql ("rent", conn, index=False)

# Query 1: cheapest districts for a 2+kk flat
query1 = """
SELECT district, median_rent_czk
FROM rent
WHERE layout = '2+kk'
ORDER BY median_rent_czk ASC
"""
print(pd.read_sql(query1, conn))

# Query 2: average rent by district
query2 = """
SELECT district, AVG(median_rent_czk) AS avg_rent_czk
FROM rent
GROUP BY district
ORDER BY avg_rent_czk ASC
"""
print(pd.read_sql(query2, conn))

# I load a CSV with pandas, store it in SQLite, and run SQL queries to analyse rent by district.

# Cheapest district by price per square metre
per_m2 = df.drop_duplicates("district").sort_values("rent_per_m2_czk")
print(per_m2[["district", "rent_per_m2_czk"]].to_string(index=False))

# Average rent by layout
by_layout = df.groupby("layout")["median_rent_czk"].mean().round(0)
print(by_layout)

# Price gap between the cheapest and most expensive 2+kk
two_kk = df[df["layout"] == "2+kk"]
gap = two_kk["median_rent_czk"].max() - two_kk["median_rent_czk"].min()
print(f"2+kk price gap between districts: {gap:,.0f} CZK/month")

# Districts where a 2+kk is cheaper than the Prague average for 2+kk
query5 = """
SELECT district, median_rent_czk
FROM rent
WHERE layout = '2+kk'
  AND median_rent_czk < (
      SELECT AVG(median_rent_czk)
      FROM rent
      WHERE layout = '2+kk'
  )
ORDER BY median_rent_czk ASC
"""
print(pd.read_sql(query5, conn))

# Price category of each district for a 2+kk flat (CASE WHEN)
query6 = """
SELECT
    district,
    median_rent_czk,
    CASE
        WHEN median_rent_czk < 24000 THEN 'budget'
        WHEN median_rent_czk <= 28000 THEN 'mid-range'
        ELSE 'premium'
    END AS price_category
FROM rent
WHERE layout = '2+kk'
ORDER BY median_rent_czk ASC
"""
print(pd.read_sql(query6, conn))
