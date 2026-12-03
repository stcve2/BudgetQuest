# BudgetQuest 2.0 — Isometric Village Overhaul

## What changed

The World tab is now a compact, interactive isometric village instead of a long RPG feature page. The village is the front door to the app: tap a building to open the feature represented by that building.

### Interactive buildings

- **Town Hall** — tap the building once per day to collect a small daily gift (+2 quest coins and +3 XP). The claim is saved and cannot be repeated on the same day.
- **Grand Library** — the in-world home for the journal. Read, add, and remove journal entries without using a separate Journal navigation tab.
- **Adventurers’ Barracks** — view savings-goal progress and weekly trial counts, then open the existing quest board.
- **Royal Treasury** — view available monthly funds and safe daily amount; jump to the budget dashboard, transaction ledger, expense entry, or deposit entry.
- **Market Square** — browse and equip the existing earned-coin cosmetics.
- **Star Observatory** — see a quick progress snapshot and open the existing reports and insights.
- **Realm Gate** — access the existing six-region atlas and region progression.
- **Dragon Keep** — manage the existing monthly savings guardian challenge.

The village has an isometric ground plan, paths, water, trees, gardens, dimensional building platforms, roof/wall treatments, building labels, a hero and companion, hover/selection feedback, and a day/night/weather status line. Building buttons remain accessible by keyboard and have accessible labels.

## Version naming

- This release is **BudgetQuest 2.0**.
- Small follow-up changes should be named **2.1, 2.2, 2.3**, and so on.
- The next major redesign should be **3.0**, then **4.0**, etc.

## Data preservation

This is an additive UI and gameplay update. It does not rename, migrate, or delete financial records. It preserves the existing Supabase authentication, `budget_quest_data` table, JSONB `data` document, row key, RLS policy, local `bq1` backup, transactions, categories, budgets, savings goals, bills, XP, coins, cosmetics, companion progress, journal entries, and existing exploration state.

Two optional UI fields are stored additively in the existing user data object:

- `villagePanel` remembers the last building panel opened.
- `villageClaims` records the date(s) on which the Town Hall gift was collected.

No SQL migration is required. Do not run a destructive SQL reset.

## Deploying

1. Back up the currently deployed site and export a Budget Quest JSON backup before replacing files.
2. Extract this ZIP and deploy the contents of the `BudgetQuest2.0/` folder as the Cloudflare Pages static assets. Keep all files together, including `index.html`, `world-scene.svg`, `sw.js`, the manifest, and icon assets.
3. No Supabase SQL changes are required.
4. Sign in with a test account and verify that existing transactions, budgets, goals, bills, journal entries, and cosmetics remain present.
5. Open World and test the Town Hall, Library, Barracks, Treasury, Market Square, Observatory, Realm Gate, and Dragon Keep. Reload and verify the new Town Hall claim/panel state persists.

## Verification and limitations

- The inline JavaScript passes `node --check`.
- The HTML parses successfully.
- Static preservation checks confirm the existing Supabase identifiers, save/load routines, local backup key, and financial data fields remain in place.
- ZIP integrity is checked after packaging.
- Live Supabase synchronization and deployment to the owner's Cloudflare account have not been tested from this environment.
- The isometric village is constructed from HTML/CSS shapes and interactive controls rather than a full 3D engine. It is designed to be responsive and lightweight.
