-- Task 16: the player's balance after every transaction
--
-- Expected columns: player_id, id, type, amount, balance_after
-- balance_after = starting_balance + all changes up to and including this transaction
-- Sort: by player_id, then created_at.
--
-- New: window function. SUM(...) OVER (PARTITION BY player_id ORDER BY created_at)
-- keeps every row (no grouping) and adds a running total per player.

