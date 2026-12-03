BUDGET QUEST — LIVING WORLD+ UPDATE

NEW FEATURES
- Eight selectable pixel-art heroes, including Ness and Lucas plus six original characters designed in a quirky, colorful, retro small-town RPG style. All eight are free; no coins or unlock requirements.
- Budget Coach cards on the home screen with contextual bill reminders, category-limit nudges, remaining monthly plan, and gentle prompts to keep transactions current. The coach is informational, not financial advice.
- Companion friendship stages that evolve with daily check-ins at 7, 21, and 45 friendship days.
- Hero house with six cosmetic home scenes; decorations are purchased with earned in-app quest coins only.
- Exploration map with six regions that unlock as the hero gains levels.
- Four weekly challenges that track normal budgeting activity, reset each Monday, and award coins/XP when claimed.
- Earnable weekly adventure chest after completing at least two weekly challenges. Chests are never sold; rewards are cosmetic and can be equipped after reload.
- Collection book for free heroes, trophies, cosmetics, and completed savings quests.
- Existing village, seasonal festivals, financial journal, activity calendar, savings milestones, boss challenge, purchase pause list, bills, transactions, budgets, trophies, and Supabase sync remain.

INSTALL
1. Back up the currently deployed app.
2. Extract this ZIP and replace the Cloudflare static app files with the contents of bq_current.
3. No Supabase SQL changes are required. New game data is stored in the existing per-user JSONB record.
4. Deploy and test: select a new hero, complete a daily check-in, view weekly challenges, and confirm changes sync after reloading or logging in on another device.

NOTES
- All new heroes are free. The additional heroes are original designs inspired by the quirky, colorful, pixel-art small-town RPG feel of the Mother/EarthBound series; they are not intended as exact copies of other series characters.
- Weekly challenges reward ordinary budgeting activity, not spending more or spending less. The chest is earned through challenge completion and is never purchased.
- The Budget Coach uses the user's own configured bills, category limits, and transaction history. It does not connect to banks or independently verify account balances.
- JavaScript syntax and ZIP integrity are checked. Live Cloudflare/Supabase end-to-end testing has not been performed.

REALM REBORN VISUAL REDESIGN
- Rebuilt the World page as an immersive RPG realm with a layered illustrated Greenvale Meadow scene, atmospheric sky, distant mountains, village buildings, river, mist, and foreground foliage.
- Added an original SVG world-scene.svg asset. Keep it beside index.html when deploying; the World scene loads it as its background.
- Added an animated dragon that flies across the scene, drifting clouds, twinkling stars, moving mist, fireflies, and an idle hero/companion presentation.
- Replaced flat World feature cards with parchment scroll panels, a guild noticeboard, illustrated atlas, home diorama, traveling companion sanctuary, treasure chest, and merchant ledger.
- Added tactile button hover/press feedback, raised shadows, warm highlight states, textured grain/noise overlays, dimensional pixel-character shading, and a consistent fantasy palette.
- Added reduced-motion support for users who prefer less animation.
- Updated the service-worker cache version so the new visual assets are fetched after deployment.

The existing account/authentication, financial records, automatic cloud saving, and game progression logic are retained. The redesign is primarily presentation and styling, with the World page reorganized into the new scene-led layout.
