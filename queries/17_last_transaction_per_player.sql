-- Task 17: the last transaction of each player
--
-- Expected columns: player_id, id, type, amount, created_at
--
-- New: ROW_NUMBER() OVER (PARTITION BY player_id ORDER BY created_at DESC)
-- numbers each player's rows from the newest. Keep the rows where the number is 1.

