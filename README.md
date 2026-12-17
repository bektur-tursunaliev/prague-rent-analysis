# prague-rent-analysis
Rental price analysis by district in Prague using Python, pandas and SQL

# Prague Rent Analysis

Analysis of median rental prices by district in Prague (Prague 1–10)
using Python, pandas and SQL.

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

## Key findings

- Cheapest 2+kk: Prague 10 — 23,250 CZK/month
- Most expensive 2+kk: Prague 1 — 32,450 CZK/month
- A 2+kk in Prague 10 is about 9,200 CZK/month cheaper than in Prague 1

## How to run

```bash
pip install pandas
python analysis.py
