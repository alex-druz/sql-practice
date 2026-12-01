-- Task 7: how many players each country has
--
-- Expected columns: country, players_count
-- Sort: the most players first, then by country.
--
-- New: ORDER BY can take several columns: ORDER BY a DESC, b

SELECT
    country
    , COUNT(*) AS players_count
FROM players
GROUP BY country
ORDER BY players_count DESC, country;
