# Character system

## Creator and portraits
Name, six appearance choices (`lib/ui/portrait.dart`) and three skills (organisation, communication, stamina; six points, max 4 each). Presets have their own starting look; every option is open to everyone and the simulation never reads appearance. The expression follows energy, stress and recent results.

Five selectable presets in `assets/data/characters.json`: Deniz, Priya, Lin, Aziz and Maryam. Each has bilingual occupation and residence labels plus fictional starting balance, monthly income and expenses. On every 30th day the income-minus-expenses amount changes budget. The name, preset ID and finances persist in save version 3; v1/v2 saves migrate to Deniz with the original +350 monthly net. Appearance, custom creation, skills, long-term progression, and many requested character choices are not yet implemented. Nationality and appearance do not affect results.

Drawing (2026-12-29): parts are skin, hair, hair colour, facial hair, eyes, glasses, outfit (9) and build (3); older saves get the middle build. Mood is drawn from energy, stress, a pending event and recent good news; it changes face and pose only. No look choice affects outcomes. Legs and full-body scenes are not drawn.
