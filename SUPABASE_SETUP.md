# ROYAL21 Appwrite migration

This repository contains a code-and-rules copy of 21GAME for ROYAL21. It does not contain production user data.

## Independent backend
- Appwrite project: `6b20532c000a7634d50d`
- Region: Frankfurt
- TablesDB database: `royal21`
- Browser-safe config: `appwrite-config.js`

The old Supabase SQL files are retained as source references for porting game rules and server-side invariants. **Do not run them against 21GAME or any existing Supabase project.** They are not an active ROYAL21 backend.

## Data policy
ROYAL21 starts with no user accounts or game history. Do not import 21GAME Auth users, profiles, wallet balances, ledger entries, deposit/withdrawal requests, reports, votes, or match history. Ten default game tables may be recreated as configuration after the Appwrite game service is ready.

## Migration tasks
1. Replace Supabase Auth with Appwrite Account sessions and profile provisioning.
2. Port all game RPCs from `supabase/game_engine.sql` and migrations into a trusted Appwrite Function.
3. Preserve card values, banker order, three-cycle banker rule, banker-tie rule, wager settlement, timeouts, votes, and deck reshuffle.
4. Implement server-only wallet and ledger changes; never let the browser write balances.
5. Implement Appwrite Realtime for table presence, state, and chat.
6. Port voice signaling and TURN credential issuance to a secure Appwrite Function; keep provider tokens server-side.
7. Test with two fresh accounts before deploying the site.
8. Keep the 21GAME repository and its production backend untouched.
