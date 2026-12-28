# Prague Rent Analysis

Analysis of median rental prices by district in Prague (Prague 1–10)
using Python, pandas and SQL.

![Median 2+kk rent by Prague district](rent-chart.png)
Median asking rents for 2+kk flats, based on 3,399 Sreality.cz listings analysed by Around Prague.
## Project goal

Find which Prague districts are the cheapest and most expensive
for renting a flat, and how prices differ by flat layout
(1+kk, 2+kk, 3+kk).

## Data

Median asking rents from 3,399 rental listings on Sreality.cz,
analysed by Around Prague as of 13 December 2026.
Dataset: `data/rent.csv`

## Tools

- Python (pandas)
- SQL (SQLite)

## SQL queries

Queries are in `sql/queries.sql`:

1. Cheapest districts for a 2+kk flat
2. Average rent by district (GROUP BY)
3. Cheapest districts by price per square metre (DISTINCT)
4. Average rent by layout (GROUP BY)
5. Districts below the average 2+kk rent (subquery)
6. Price category by district for a 2+kk flat (CASE WHEN)
7. Number of districts in each price category (COUNT with CASE WHEN)

## Key findings

- Cheapest 2+kk: Prague 10 — 23,250 CZK/month
- Most expensive 2+kk: Prague 1 — 32,450 CZK/month
- A 2+kk in Prague 10 is about 9,200 CZK/month cheaper than in Prague 1
- Cheapest price per square metre: Prague 6 — 436 CZK/m²
- Most expensive price per square metre: Prague 2 — 540 CZK/m²
- Average rent by layout: 1+kk 19,065 CZK, 2+kk 25,972 CZK, 3+kk 35,457 CZK
- The 2+kk gap between the cheapest and most expensive district is 9,200 CZK/month, about 40% on top of the Prague 10 price
- 5 of 10 districts are below the average 2+kk rent (25,972 CZK): Prague 10, Prague 4, Prague 6, Prague 9 and Prague 5
- By 2+kk price category: 4 districts are budget (under 24,000 CZK), 4 are mid-range (24,000-28,000 CZK) and 2 are premium (over 28,000 CZK: Prague 2 and Prague 1)
Price categories: budget under 24,000 CZK, mid-range 24,000–28,000 CZK, premium over 28,000 CZK.

## How to run

```bash
pip install pandas
python analysis.py
Requires Python 3.10 or newer.
```
