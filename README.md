# sql-practice

SQL tasks on a small **iGaming wallet database** in PostgreSQL: players, bets, wins and refunds.
Every solved query is checked in GitHub Actions against its expected result.

[![sql](https://github.com/alex-druz/sql-practice/actions/workflows/sql.yml/badge.svg)](https://github.com/alex-druz/sql-practice/actions/workflows/sql.yml)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-4169E1?logo=postgresql&logoColor=white)

## The database

```
players                                transactions
-------------------------------        ------------------------------------------
player_id         PK                   id               PK, row in the database
country, currency                      transaction_id   id sent by the game provider
starting_balance                       player_id        → players
balance           stored by wallet     round_id
created_at                             type             bet | win | refund
                                       amount, created_at
```

A bet takes money from the balance, a win and a refund give it back.

The test data in [`seed.sql`](seed.sql) has **bugs planted on purpose**, the kind a wallet integration
really runs into. The advanced tasks have to find them:

- a bet saved twice with the same `transaction_id`
- a player whose stored balance does not match the transactions
- a win in a round that has no bet

## Tasks

Each task is one file in [`queries/`](queries): the task is written in the comment at the top, the query
is below it.

**Basic** (solved, checked in CI)

| # | Task | SQL |
|---|---|---|
| 01 | [Bets per player](queries/01_bets_per_player.sql) | `WHERE`, `GROUP BY`, `COUNT`, `SUM` |
| 02 | [Players from Poland and Germany](queries/02_eu_players_by_balance.sql) | `OR` / `IN`, `ORDER BY` |
| 03 | [Top 3 transactions](queries/03_top_3_transactions.sql) | `ORDER BY` + `LIMIT` |
| 04 | [Totals by currency and transaction type](queries/04_totals_by_type.sql) | `JOIN`, `GROUP BY` two columns |
| 05 | [Transactions of one day](queries/05_transactions_on_11_nov.sql) | timestamp range `>=` / `<` |
| 06 | [Players who bet more than 30](queries/06_big_bettors.sql) | `HAVING` |
| 07 | [Players per country](queries/07_players_per_country.sql) | sort by two columns |
| 08 | [Bets with the player's country](queries/08_transactions_with_country.sql) | `JOIN` |
| 09 | [All players, also those who never played](queries/09_transactions_per_player_all.sql) | `LEFT JOIN`, `COUNT(column)` |
| 10 | [Average bet and biggest win](queries/10_avg_bet_and_max_win.sql) | `AVG`, `MAX`, `ROUND` |

**Advanced** (coming next)

| # | Task | SQL |
|---|---|---|
| 11 | Net balance change per player | `CASE` inside `SUM` |
| 12 | Balance reconciliation: stored vs calculated | `JOIN`, `COALESCE` |
| 13 | Duplicate transactions | `HAVING COUNT(*) > 1` |
| 14 | Wins without a bet | `NOT EXISTS` |
| 15 | Summary of every round | `CASE`, `GROUP BY` |
| 16 | Running balance after every transaction | `SUM() OVER` |
| 17 | Last transaction of each player | `ROW_NUMBER()` |
| 18 | Seconds between bet and win | `LAG()` |
| 19 | Daily GGR per currency | CTE (`WITH`) |
| 20 | Top winners per country | `RANK()`, `PARTITION BY` |

## How to run

Needs a local PostgreSQL (for example `brew install postgresql@18`).

```bash
createdb wallet_practice
psql -d wallet_practice -f schema.sql -f seed.sql
```

Running the same `psql` command again resets the database to the test data.

Run one task:

```bash
psql -d wallet_practice -f queries/06_big_bettors.sql
```

Check all solved tasks:

```bash
./check.sh
```

## How the check works

[`check.sh`](check.sh) builds the database from scratch, runs every query that has an expected result in
[`expected/`](expected) and compares the output with `diff`:

```
PASS  01_bets_per_player
...
PASS  10_avg_bet_and_max_win

10 passed, 0 failed
```

If a query or the test data changes and the result is different, the task fails and the diff shows which
rows changed.

In [GitHub Actions](.github/workflows/sql.yml) the same script runs on every push and pull request,
against a fresh PostgreSQL 18 started as a service container.

## Note

All players and transactions are made-up test data. This is a learning project and is not based on any
company's real database.
