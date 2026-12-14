# ROYAL21 — Appwrite migration

This branch stages the move from Supabase to Appwrite. The production/default branch is intentionally unchanged until the replacement authentication, game API, realtime updates, and voice signaling have passed acceptance tests.

## Independent Appwrite resources

- Appwrite project: `6b20532c000a7634d50d`
- Region: Frankfurt (`fra`)
- TablesDB database: `royal21`
- Database name: `ROYAL21`
- Web platform: `mohamadam75.github.io`
- Tables: `profiles`, `game_tables`, `table_seats`, `table_public_state`, `table_private_state`, `wallet_requests`, `wallet_ledger`, `table_chat`, `admin_announcements`

All tables currently have empty row sets except `game_tables`, which contains the ten initial table definitions from the current Royal21 schema. No player accounts, wallets, ledger entries, or game history have been imported.

## Security model

- Appwrite TablesDB tables have row security enabled and no client permissions by default.
- Private cards/deck/game state must remain server-only.
- Wallet balances, ledger writes, wager settlement, banker rotation, votes, and admin reviews must be performed by a trusted Appwrite Function after validating the caller's Appwrite session.
- Do not expose an Appwrite API key in browser code or GitHub.
- The browser may use only the Appwrite public endpoint and project ID.
- 21GAME's Supabase project and repository are not part of this migration and must not be modified.

## Remaining migration work

1. Replace Supabase Auth calls with Appwrite Account sessions and profile provisioning.
2. Port all game RPCs to a trusted Appwrite Function while preserving the existing rules and settlement invariants.
3. Replace Supabase table queries with Appwrite TablesDB calls.
4. Replace Postgres Realtime table subscriptions and broadcast voice signaling with Appwrite-compatible realtime channels.
5. Port the authenticated Turnix ICE credential endpoint to an Appwrite Function; keep `TURNIX_API_TOKEN` server-side.
6. Add the final Appwrite function deployment and site configuration.
7. Test registration/login, two-account table join, game actions, banker cycles, wallet accounting, chat, spectators, voice, admin review, and reconnect behavior.
8. Only after tests pass, merge this branch and switch the live site.

## Browser-safe configuration

See `appwrite-config.js`. It contains only the Appwrite endpoint, project ID, and database ID; no API key or secret.
