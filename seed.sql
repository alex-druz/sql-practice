-- Test data. Some rows are wrong on purpose, the queries in queries/ have to find them.

INSERT INTO players (player_id, country, currency, starting_balance, balance, created_at) VALUES
    ('player-1001', 'PL', 'EUR', 100, 116, '2026-11-01 10:00:00'),
    ('player-1002', 'DE', 'EUR',  50,  40, '2026-11-01 11:30:00'),
    ('player-1003', 'PL', 'EUR', 200, 210, '2026-11-02 09:15:00'),
    ('player-1004', 'US', 'USD',  20,  23, '2026-11-02 18:40:00'),
    ('player-1005', 'UA', 'EUR',   0,   0, '2026-11-03 08:00:00');

INSERT INTO transactions (id, transaction_id, player_id, round_id, type, amount, created_at) VALUES
    -- player-1001: normal play, one bet refunded
    ( 1, 'p1001-r1-bet',    'player-1001', 'p1001-r1', 'bet',     2, '2026-11-10 20:00:01'),
    ( 2, 'p1001-r1-win',    'player-1001', 'p1001-r1', 'win',     5, '2026-11-10 20:00:03'),
    ( 3, 'p1001-r2-bet',    'player-1001', 'p1001-r2', 'bet',     2, '2026-11-10 20:01:10'),
    ( 4, 'p1001-r3-bet',    'player-1001', 'p1001-r3', 'bet',    10, '2026-11-10 20:05:00'),
    ( 5, 'p1001-r3-win',    'player-1001', 'p1001-r3', 'win',    25, '2026-11-10 20:05:02'),
    ( 6, 'p1001-r4-bet',    'player-1001', 'p1001-r4', 'bet',     5, '2026-11-11 21:00:00'),
    ( 7, 'p1001-r4-refund', 'player-1001', 'p1001-r4', 'refund',  5, '2026-11-11 21:00:30'),
    -- player-1002: the bet in round 3 was saved twice
    ( 8, 'p1002-r1-bet',    'player-1002', 'p1002-r1', 'bet',    10, '2026-11-10 19:00:00'),
    ( 9, 'p1002-r2-bet',    'player-1002', 'p1002-r2', 'bet',    10, '2026-11-10 19:02:00'),
    (10, 'p1002-r2-win',    'player-1002', 'p1002-r2', 'win',    30, '2026-11-10 19:02:02'),
    (11, 'p1002-r3-bet',    'player-1002', 'p1002-r3', 'bet',    10, '2026-11-11 22:10:00'),
    (12, 'p1002-r3-bet',    'player-1002', 'p1002-r3', 'bet',    10, '2026-11-11 22:10:05'),
    -- player-1003: high bets, the stored balance does not match the transactions
    (13, 'p1003-r1-bet',    'player-1003', 'p1003-r1', 'bet',    20, '2026-11-10 12:00:00'),
    (14, 'p1003-r2-bet',    'player-1003', 'p1003-r2', 'bet',    20, '2026-11-10 12:03:00'),
    (15, 'p1003-r2-win',    'player-1003', 'p1003-r2', 'win',    15, '2026-11-10 12:03:02'),
    (16, 'p1003-r3-bet',    'player-1003', 'p1003-r3', 'bet',    50, '2026-11-11 13:00:00'),
    (17, 'p1003-r3-win',    'player-1003', 'p1003-r3', 'win',   120, '2026-11-11 13:00:02'),
    (18, 'p1003-r4-bet',    'player-1003', 'p1003-r4', 'bet',    20, '2026-11-11 13:10:00'),
    -- player-1004: a win in a round that has no bet
    (19, 'p1004-r1-win',    'player-1004', 'p1004-r1', 'win',     8, '2026-11-11 02:00:00'),
    (20, 'p1004-r2-bet',    'player-1004', 'p1004-r2', 'bet',     5, '2026-11-11 02:05:00');
    -- player-1005: registered, never played
