# Art direction
Printed paper and ink, chosen on 2026-12-29 after the user found the dark gradient UI generic. Cream paper, black outlines, flat spot colours, hard offset shadows, a typewriter face for headings, hand-inked portraits and an own icon set. References showed an illustrated museum kiosk about visas; take the mood, never copy its art, characters or layout.

Still required: accessibility contrast check, reduced motion (animations stop), iPhone/iPad checks, a launch screen, richer scenes. The brief also asks for a cinematic feel, which this flat style only partly answers.

## Desk materials (current; replaces the flat print rules above where they differ)
The same palette in earthier dyes, on rag paper with a faint grain. Card stock has soft shadows and hairline edges, no black outlines. Figures and scenery are lit from the upper left with a fine warm contour. Georgia for titles, DIN Alternate for figures, American Typewriter for stamps and typed fields, Avenir Next for text (all ship with iOS). Secondary pages open on an illustrated cover; documents carry rubber stamps, news reads as a clipping, the character page as an invented passport, each country page has its own skyline. All art is drawn in code (`lib/ui/paper.dart`); Blender is not used.

## Current direction (replaces the paper-and-card look above)
## Current look (replaces the colours, type and title-page field described elsewhere here)
A travel journal. Cream pages (`paper`), petrol blue-green for controls, terracotta as the one accent, mustard and soft tints on the counters; chosen to sit beside the portraits and not read as a game for one audience. Futura for headings, Avenir Next for text and figures (both ship with iOS). Stitched edges (`lib/ui/stitched.dart`) on counters and hints. The suitcase (`lib/ui/mascot.dart`) speaks the hint; its face follows the character's mood, its jokes stay short and dry.

A premium management sim: dark slate surfaces, one gold accent, dense factor
tables in the manner of a scout report, condensed headings. Drawings keep their
own bright pigments and dark outlines and are graded with a warm lamp and cool
shadow (`lib/ui/cinema.dart`, the portrait shader). No grain, no hand-drawn
interface icons.

Title page (2026-12-29): drawn in code (`lib/ui/passport_scene.dart`). The dusk
city and traveller were removed at the owner's request.
