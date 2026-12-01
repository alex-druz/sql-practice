-- Task 18: how many seconds passed between the bet and the win of each round
--
-- Expected columns: round_id, bet_at, win_at, seconds
-- Only rounds that have both a bet and a win.
--
-- New: LAG(column) OVER (PARTITION BY ... ORDER BY ...) takes the value from the previous row.
-- EXTRACT(EPOCH FROM interval) turns a time difference into seconds.

