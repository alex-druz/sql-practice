-- Task 4: how many transactions of each type and for how much
--
-- Expected columns: type, transactions_count, total_amount
-- Sort: by type.
--
-- Same as task 1, but grouped by type instead of player.

SELECT
    type
     , COUNT(*)    AS transactions_count
     , SUM(amount) AS total_amount
FROM transactions
GROUP BY type
ORDER BY type;