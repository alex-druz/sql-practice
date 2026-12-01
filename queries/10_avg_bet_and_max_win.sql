-- Task 10: average bet and the biggest win of each player
--
-- Expected columns: player_id, avg_bet, max_win
-- Round avg_bet to 2 decimals. Sort: by player_id.
--
-- New: AVG(...) = average, MAX(...) = biggest value, ROUND(value, 2) = round to 2 decimals.

-- CASE without ELSE gives NULL for the other types, and AVG / MAX skip NULLs,
-- so avg_bet looks only at bets and max_win only at wins (more about CASE in task 11).
SELECT
    player_id
    , ROUND(AVG(CASE WHEN type = 'bet' THEN amount END), 2) AS avg_bet
    , MAX(CASE WHEN type = 'win' THEN amount END)           AS max_win
FROM transactions
GROUP BY player_id
ORDER BY player_id;
