-- Task 9: ALL players with the number of their transactions, also players who never played
--
-- Expected columns: player_id, transactions_count
-- Sort: the most transactions first.
--
-- New: JOIN keeps only players that have transactions. LEFT JOIN keeps every row of the left table
-- (players), even with no match. Hint: COUNT(*) counts a row even when it is empty,
-- COUNT(t.id) counts only real transactions.

SELECT
    p.player_id
    , COUNT(t.id) AS transactions_count
FROM players p
LEFT JOIN transactions t ON t.player_id = p.player_id
GROUP BY p.player_id
ORDER BY transactions_count DESC, p.player_id;
