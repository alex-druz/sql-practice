-- Task 2: players from Poland and Germany, the richest first
--
-- Expected columns: player_id, country, balance
-- Only players with country PL or DE.
-- Sort: the biggest balance first.

SELECT
    player_id
     , country
     , balance
FROM players
WHERE country = 'PL' OR country = 'DE'
-- Same with IN, shorter when there are more values: WHERE country IN ('PL', 'DE')
ORDER BY balance DESC;