-- Task 20: rank players by total win inside each country
--
-- Expected columns: country, player_id, total_win, place
-- place 1 = the biggest winner of the country.
-- Sort: by country, then place.
--
-- New: RANK() OVER (PARTITION BY country ORDER BY total_win DESC)

