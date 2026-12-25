-- Task 4: how many transactions of each type and for how much, separately for each currency
--
-- Expected columns: currency, type, transactions_count, total_amount
-- Sort: by currency, then by type.
--
-- 5 EUR + 5 USD is not 10 of anything, so amounts in different currencies are never added together.
-- The currency is in players: JOIN it (more about JOIN in task 8) and group by two columns.

SELECT
    p.currency
     , t.type
     , COUNT(*)      AS transactions_count
     , SUM(t.amount) AS total_amount
FROM transactions t
         JOIN players p ON p.player_id = t.player_id
GROUP BY p.currency, t.type
ORDER BY p.currency, t.type;