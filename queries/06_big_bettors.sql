-- Task 6: players who bet more than 30 in total
--
-- Expected columns: player_id, total_bet
-- Sort: the biggest total_bet first.
--
-- New: WHERE filters rows BEFORE grouping, HAVING filters groups AFTER grouping.
-- A condition on SUM(...) can only go into HAVING.

SELECT
    player_id
    , SUM(amount) AS total_bet
FROM transactions
WHERE type = 'bet'
GROUP BY player_id
HAVING SUM(amount) > 30
ORDER BY total_bet DESC;
