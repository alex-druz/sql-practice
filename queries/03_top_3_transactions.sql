-- Task 3: the 3 biggest transactions of the casino
--
-- Expected columns: player_id, transaction_id, type, amount, created_at
-- Sort: the biggest amount first, only 3 rows.

SELECT
    player_id
     , transaction_id
     , type
     , amount
     , created_at
FROM transactions
ORDER BY amount DESC
    LIMIT 3;