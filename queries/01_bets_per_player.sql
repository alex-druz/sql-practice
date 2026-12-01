-- Task 1: how much each player has bet in total?
--
-- Expected columns: player_id, bets_count, total_bet
-- Players with no bets are not needed.
-- Sort: the biggest total_bet first.

SELECT
    player_id
     , COUNT (*) AS bets_count
     , SUM (amount) AS total_bet
FROM transactions
WHERE type = 'bet'
GROUP BY player_id
ORDER BY total_bet DESC;
