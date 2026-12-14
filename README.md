# SQL Practice

Hands-on SQL practice queries by **Harshada Borse**, written while completing the *SQL: 0 to Hero Bootcamp* (Udemy) and extra practice rounds.

## Files
| File | Topics |
|------|--------|
| `01_basic_queries.sql` | SELECT, DISTINCT, WHERE, ORDER BY, LIMIT/OFFSET, BETWEEN, IN, LIKE/ILIKE, COUNT, GROUP BY, AVG/SUM/MIN/MAX, HAVING (34 queries) |
| `02_joins.sql` | INNER, LEFT, RIGHT, FULL JOIN, anti-join, self join, JOIN with GROUP BY / HAVING / COALESCE (12 queries) |

## How to run
Written for **PostgreSQL**. Each file creates its own sample tables and data at the top, so you can run the whole file in `psql`, pgAdmin or DBeaver.

```
psql -d your_database -f 01_basic_queries.sql
psql -d your_database -f 02_joins.sql
```

Notes: `ILIKE` and `FULL JOIN` are not available in MySQL. Use `LIKE` (case-insensitive by default there) and a `LEFT JOIN ... UNION ... RIGHT JOIN` instead.
Both files use a table named `employees`, so run them one at a time.

## Contact
[LinkedIn](https://www.linkedin.com/in/harshadaborse) | [GitHub](https://github.com/Harshada1301) | harshada.ab09@gmail.com
