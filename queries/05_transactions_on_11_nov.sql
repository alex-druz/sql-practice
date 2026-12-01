-- Task 5: all transactions made on 11 November 2026
--
-- Expected columns: id, player_id, type, amount, created_at
-- Sort: the oldest first.
--
-- New: created_at is a TIMESTAMP (date + time). To compare only the date, turn it into a DATE:
-- created_at::date = '2026-11-11'

SELECT
    id
    , player_id
    , type
    , amount
    , created_at
FROM transactions
WHERE created_at >= '2026-11-11'
  AND created_at <  '2026-11-12'
-- Another option: cut the time off and compare dates: WHERE created_at::date = '2026-11-11'
ORDER BY created_at;
