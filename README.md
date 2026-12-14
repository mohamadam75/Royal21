# ROYAL21

ROYAL21 is an independent copy of the 21GAME application code and game rules.

## Separation
- Game rules and UI source are copied from the 21GAME repository.
- Runtime backend is being migrated to the independent Appwrite project in Frankfurt.
- Appwrite project: `6b20532c000a7634d50d`; TablesDB database: `royal21`.
- No 21GAME accounts, passwords, wallet balances, ledger rows, requests, reports, votes, or match history are copied.
- The 21GAME repository and production backend are not modified.

## Current migration status
Source application files and SQL game-engine definitions are preserved in this branch as migration references. The browser Supabase connection is disabled to prevent accidental access to 21GAME. Appwrite authentication, trusted game actions, realtime updates, chat, voice signaling, and acceptance tests must be completed before this branch is playable.

See `APPWRITE_SETUP.md`. Never place Appwrite API keys, service secrets, or TURN provider tokens in browser code.
