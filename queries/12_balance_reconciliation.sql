-- Task 12: balance reconciliation - find players whose stored balance is wrong
--
-- calculated_balance = starting_balance + net change from the transactions (task 11)
-- Compare it with players.balance (the balance the wallet stores).
--
-- Expected columns: player_id, stored_balance, calculated_balance, difference
-- Only players where the two balances are different.
--
-- Players without transactions must still be checked (LEFT JOIN, COALESCE).

