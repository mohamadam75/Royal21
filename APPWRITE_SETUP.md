# ROYAL21 — Appwrite migration

This branch contains a copy of the 21GAME application code, interface, casino artwork, game-engine SQL definitions, and subsequent rule fixes for ROYAL21. It is an isolated copy: the 21GAME repository and production Supabase project are not modified.

## Independent Appwrite resources

- Appwrite project: `6b20532c000a7634d50d`
- Region: Frankfurt (`fra`)
- TablesDB database: `royal21`
- Tables: `profiles`, `game_tables`, `table_seats`, `table_public_state`, `table_private_state`, `wallet_requests`, `wallet_ledger`, `table_chat`, `admin_announcements`
- Ten initial table definitions restored from the 21GAME schema: 200,000; 300,000; 400,000; 500,000; 500,000; 600,000; 700,000; 800,000; 900,000; 1,000,000 IRR.

## Game rules carried over

- 2–6 players per table; six-seat capacity.
- Card ranks 1–5 are excluded; 6–10 use face value; J=2, Q=3, K=4, A=11.
- Two aces and A+10 are 21; five cards totaling 21 is a special win.
- The player who receives the initial ace becomes banker; no repeated ace draw.
- Banker starts with three stakes, banker wins ties, and banker order rotates to the right.
- A banker cycle means one hand against each opponent in seat order, repeated for three cycles; the banker role ends early if the bank is exhausted.
- Wallet/ledger settlement, banker handover, votes, inactivity handling, card reshuffle, chat, spectator mode, and voice behavior are preserved in the copied source definitions and must be ported to the new server runtime.

The copied source files are the rules reference. They are not yet an Appwrite implementation.

## Data reset

The new ROYAL21 Appwrite project has no imported player data:
- Appwrite Auth users: 0
- profiles: 0
- wallet requests and wallet ledger entries: 0
- table seats and public/private game state: 0
- chat and announcements: 0

Only the ten static table configuration rows exist. No passwords, accounts, balances, financial history, match history, or reports were copied from 21GAME.

## Security model

- TablesDB row security is enabled; client permissions are empty by default.
- Private cards, deck order, and internal game state must remain server-only.
- Wallet balances, ledger writes, wager settlement, banker rotation, votes, and admin reviews must run through a trusted Appwrite Function that validates the caller's Appwrite session.
- Never expose an Appwrite API key or service secret in browser code or GitHub.
- `supabase-config.js` is deliberately blank and cannot connect to 21GAME.
- The copied Supabase SQL and Edge Function files are migration references only. Do not execute them against 21GAME or any existing Supabase project.

## Remaining migration work

1. Replace Supabase Auth calls with Appwrite Account sessions and profile provisioning.
2. Port game RPCs from `supabase/game_engine.sql` and migrations into a trusted Appwrite Function.
3. Replace Supabase table queries with Appwrite TablesDB calls.
4. Replace Postgres Realtime table subscriptions and broadcast voice signaling with Appwrite-compatible realtime channels.
5. Port the authenticated Turnix ICE credential endpoint to an Appwrite Function; keep `TURNIX_API_TOKEN` server-side.
6. Add deployment configuration for the Appwrite-backed web application.
7. Test registration/login, two-account table join, game actions, banker cycles, wallet accounting, chat, spectators, voice, admin review, and reconnect behavior.
8. Only after tests pass, merge this branch and switch the live site.

## Browser-safe configuration

See `appwrite-config.js`. It contains only the Appwrite endpoint, project ID, and database ID; no API key or secret.
