-- Task 14: find wins in rounds that have no bet
--
-- Every win must belong to a round where the player placed a bet.
--
-- Expected columns: id, player_id, round_id, amount
--
-- New: NOT EXISTS (SELECT 1 FROM ... WHERE ...) is true when the inner query finds nothing.

