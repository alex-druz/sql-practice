-- Wallet database of an iGaming casino (learning example, all data is made up)
-- Written for PostgreSQL
--
-- players       one row per player, with the balance the wallet keeps right now
-- transactions  every money movement: bet takes money, win and refund give it back

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS players;

CREATE TABLE players (
    player_id        TEXT PRIMARY KEY,
    country          TEXT NOT NULL,
    currency         TEXT NOT NULL,
    starting_balance NUMERIC(12, 2) NOT NULL,  -- money the player had before the first transaction
    balance          NUMERIC(12, 2) NOT NULL,  -- balance stored in the wallet now
    created_at       TIMESTAMP NOT NULL
);

CREATE TABLE transactions (
    id             INTEGER PRIMARY KEY,  -- row number in the database
    transaction_id TEXT NOT NULL,        -- id sent by the game provider (NOT unique on purpose)
    player_id      TEXT NOT NULL REFERENCES players(player_id),
    round_id       TEXT NOT NULL,
    type           TEXT NOT NULL CHECK (type IN ('bet', 'win', 'refund')),
    amount         NUMERIC(12, 2) NOT NULL CHECK (amount > 0),
    created_at     TIMESTAMP NOT NULL
);
