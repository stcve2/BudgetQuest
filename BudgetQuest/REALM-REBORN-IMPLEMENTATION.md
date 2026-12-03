# Superseded by BudgetQuest 2.0

The current World experience is documented in `BUDGETQUEST2.0-RELEASE-NOTES.md`. The notes below describe earlier Realm Reborn iterations and are retained as project history.

# Budget Quest — Realm Reborn implementation notes

This is an additive update to the existing static HTML/CSS/JavaScript app. It keeps the existing Supabase authentication, `budget_quest_data` table, local `bq1` backup, transaction records, budgets, savings goals, bills, cosmetics, XP, and existing progression fields.

## Added in this update

- Interactive six-region atlas using the existing region names and level gates: Greenvale Meadow, Starfall Woods, Crystal Coast, Clockwork City, Cloudtop Summit, and Dragonlight Valley.
- Three clickable locations per region. First visits reveal the location, save discovery/visit state, and grant a small XP reward.
- Region descriptions and location quests. Completing a local story step awards XP and coins once per location.
- Region NPCs and short story encounters.
- A dragon guardian at each region's special third location. Guardians become available after discovering two places or advancing a local story; befriending one is recorded once and rewards XP/coins.
- Daily realm quests based on the user's existing transactions, savings goals, and bills. Rewards are claimed once per day per task. No missed-day penalties.
- Day/dusk/night presentation based on the browser's local time, plus reduced-motion handling.
- Collection count includes discovered places and befriended guardians.
- Service-worker cache key bumped so Cloudflare clients fetch the new app shell.

## Data preservation and Supabase

- No financial records are migrated, renamed, or deleted.
- No new Supabase table or SQL migration is required. The new world state is stored additively under `data.explore` in the existing per-user JSONB document.
- Existing `data.explore` keys are retained; the new fields are merged with defaults at runtime.
- The current Supabase URL, publishable/anon key, auth flow, row key, and RLS policy are unchanged.
- The existing local `bq1` data remains the offline copy. The app's existing save function persists world progress to local storage and Supabase.

## Deploy to Cloudflare Pages

1. Back up the currently deployed site and export a Budget Quest JSON backup from the app before deploying.
2. Extract this ZIP and deploy the contents of `bq_current/` as the Cloudflare Pages static assets. Keep `index.html`, `world-scene.svg`, `sw.js`, manifest, and icon assets together.
3. Do not run a destructive SQL reset. No SQL changes are needed for this update.
4. Sign in with a test account and verify existing transactions, budgets, goals, bills, and cosmetics are still present.
5. Open World, visit Greenvale locations, claim a daily realm quest, reload, then sign in on another device to verify the new `explore` state syncs.

## Important limitations

This source update has passed JavaScript syntax validation. It has not been deployed to your Cloudflare account or tested against your live Supabase project. It does not have access to your Cloudflare credentials or Supabase account. The dragon/NPC interactions are lightweight story/gameplay encounters rather than combat animations with a physics or battle engine. Weather and a full animated walking sprite path are not included in this iteration; day/night atmosphere and discovery/travel feedback are.


## Realm Reborn II — living environments and encounters

This follow-up extends the existing World screen without changing the financial data model or the Supabase account flow.

- The active region now drives a distinct scene palette and landmark set for Greenvale, Starfall Woods, Crystal Coast, Clockwork City, Cloudtop Summit, and Dragonlight Valley.
- The hero walks toward the selected location, with a companion step animation. The animation respects `prefers-reduced-motion`.
- Local-time day/dusk/night styling remains in place and refreshes while the World screen is open.
- Region- and date-based ambient weather adds petals, rain, sea breeze, fog, snow, or drifting embers. Weather is deterministic for a given region and local date, so it does not create unnecessary save churn.
- Dragon guardians now have a resumable, four-beat story encounter (meet, understand, steady, befriend). Encounter progress is stored under `data.explore.dragonBattles`; rewards are granted once when the pact is sealed. Existing befriended guardians remain befriended.
- The existing `data.explore` object is extended in place. The `budget_quest_data` table, `data` JSONB shape, Supabase URL/key, auth, RLS, local `bq1` backup, transactions, budgets, goals, bills, XP, coins, cosmetics, and existing progression are not renamed or removed.
- No SQL migration is required. The service-worker cache key is bumped to `v5` so clients fetch the new shell.

## Additional verification

The inline JavaScript passes `node --check`. Static checks confirm that the Supabase save/load contract and financial record fields remain present. Live Cloudflare deployment and live Supabase account sync still require testing in the owner's environment; this archive does not contain deployment credentials.
