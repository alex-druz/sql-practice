-- Task 8: every bet with the country and currency of the player
--
-- Expected columns: id, player_id, country, currency, amount
-- Only bets. Sort: by id.
--
-- New: JOIN puts two tables side by side, matching rows by a column:
-- FROM transactions t JOIN players p ON p.player_id = t.player_id
-- t and p are short names (aliases) for the tables.

SELECT
    t.id
    , t.player_id
    , p.country
    , p.currency
    , t.amount
FROM transactions t
JOIN players p ON p.player_id = t.player_id
WHERE t.type = 'bet'
ORDER BY t.id;
