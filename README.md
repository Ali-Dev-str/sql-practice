# SQL Practice

Queries I solved while learning SQL, one file per chapter, with short comments explaining each query.

## Tools
- Microsoft SQL Server
- Sample table: `customers` (id, first_name, country, score)

## Contents

| File | Topics |
|------|--------|
| [01-select.sql](01-select.sql) | SELECT, WHERE, GROUP BY, HAVING, ORDER BY, aggregate functions (COUNT, SUM, AVG, MAX, MIN), TOP |

## Example

Average score per country, keeping only countries above a threshold:

```sql
SELECT country, AVG(score) AS average_score
FROM customers
GROUP BY country
HAVING AVG(score) > 350;
```

## Progress
Updated after each chapter. More files coming.