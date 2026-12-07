---
version: alpha
name: Crowns
description: An offline crown-placing logic puzzle (the Queens genre) for one player (Jay) on iPhone, styled as a hand-drawn storybook map.
authority: design-skill
scope: app
takeover_date: null
colors:
  primary: "#2a3446"
  on-primary: "#fbfcfd"
  surface: "#fbfcfd"
  surface-sunken: "#f1f3f6"
  border: "#d9dee6"
  on-surface: "#2a3446"
  on-surface-muted: "#5a6578"
  heading: "#2a3446"
  pencil: "#2a344647"
  error: "#b8322a"
  success: "#2f7d4f"
  gold: "#d49a2a"
  gold-deep: "#8a5a12"
  wax: "#9c2f3c"
  wax-deep: "#6e1f2a"
  on-semantic: "#ffffff"
  region-1: "#a8cbe0"
  region-2: "#f2c58a"
  region-3: "#b9d9a3"
  region-4: "#e9a9a1"
  region-5: "#cbb8de"
  region-6: "#f1e28f"
  region-7: "#9ed1c6"
  region-8: "#e6b8cf"
  region-9: "#c9c48a"
  region-10: "#f4b98c"
  region-11: "#b4c1e3"
typography:
  display-lg: { fontFamily: Young Serif, fontSize: 34px, fontWeight: 400, lineHeight: 1.1 }
  headline-md: { fontFamily: Young Serif, fontSize: 28px, fontWeight: 400, lineHeight: 1.15 }
  headline-sm: { fontFamily: Young Serif, fontSize: 20px, fontWeight: 400, lineHeight: 1.2 }
  body-md: { fontFamily: Nunito Sans, fontSize: 16px, fontWeight: 400, lineHeight: 1.45 }
  body-sm: { fontFamily: Nunito Sans, fontSize: 14px, fontWeight: 400, lineHeight: 1.4 }
  label-md: { fontFamily: Nunito Sans, fontSize: 15px, fontWeight: 700, lineHeight: 1.2 }
  timer: { fontFamily: Nunito Sans, fontSize: 15px, fontWeight: 700, lineHeight: 1.2, fontFeature: "'tnum' 1" }
rounded: { sm: 6px, md: 12px, lg: 20px, full: 9999px }
spacing: { xs: 4px, sm: 8px, md: 16px, lg: 24px, xl: 32px }
motion: { press: 120ms, mark: 180ms, wash: 450ms, banner: 700ms, spring: "spring(duration 0.4, bounce 0.2)" }
components:
  button-outline: { backgroundColor: "{colors.surface}", textColor: "{colors.on-surface}", rounded: "{rounded.full}", typography: "{typography.label-md}", height: 52px }
  button-primary: { backgroundColor: "{colors.primary}", textColor: "{colors.on-primary}", rounded: "{rounded.full}", typography: "{typography.label-md}", height: 52px }
  realm-card: { backgroundColor: "{colors.surface}", textColor: "{colors.on-surface}", rounded: "{rounded.lg}" }
  puzzle-tile: { backgroundColor: "{colors.surface-sunken}", textColor: "{colors.on-surface-muted}", rounded: "{rounded.sm}" }
  clash-mark: { backgroundColor: "{colors.surface}", textColor: "{colors.error}" }
  solved-tick: { backgroundColor: "{colors.surface}", textColor: "{colors.success}" }
---

# Crowns design system

## Overview
Storybook map. Each puzzle is a small hand-drawn map: regions are kingdoms painted in soft watercolour, borders are wobbly ink, and a fine pencil grid shows every row and column. Queens are crowns. Tone: whimsical, calm, tactile. Density is low: one board per screen, nothing competing with it.

The person is Jay, playing one-handed on his iPhone in short sessions, picking up where he left off. The board is the only thing that matters on the game screen; everything else is quiet and sits at the bottom within thumb reach.

The memorable element is the board itself: watercolour washes that deepen as kingdoms receive their queen, under a pencil grid and inked borders.

The app icon is the journey maps' seal: red wax (`wax`, lit top left) with the gold `sealRing` and a cream crown pressed in, on atlas paper. It is drawn by `tools/make_assets.py`. One mark, no board, so it still reads at 40pt.

## Colors
### Brand & Accent
`primary` (ink, #2a3446) is the only accent. It draws borders, crowns, titles and the filled button. Contrast on `surface`: 12.0:1.

### Surface
`surface` (#fbfcfd, paper) is the page. `border` outlines cards. Every screen sits on `PaperBackground`: paper run through the granulation shader, with faint contour lines (7% ink, 5% on the game screen) curling in from the top right and bottom left corners like hills on a map.

### Text
`on-surface` for body and titles, `on-surface-muted` (#5a6578, 5.7:1 on paper) for secondary text and crosses.

### Semantic
`error` marks clashing queens (red crown plus a shake, never colour alone: the haptic and the motion carry it too). `success` is the solved tick in the picker, always paired with the best time.

### Region palette
Eleven watercolour pigments, `region-1` to `region-11`, assigned by region letter (a to k). Unclaimed kingdoms paint at 78% strength; a kingdom with a queen paints at 100%. Crosses and crowns are ink on top, so contrast comes from the ink, not the pigment.

## Typography
### Font Family
Young Serif (OFL, bundled) for titles and puzzle names. Nunito Sans (OFL, bundled as static 400/700/800 instances) for everything else. Fallback: system serif and SF Pro.

### Hierarchy
| Token | Size | Use |
|---|---|---|
| display-lg | 34 | Home title |
| headline-md | 28 | Puzzle name on the game screen |
| headline-sm | 20 | Realm names, banner |
| body-md | 16 | Body |
| body-sm | 14 | Captions, tile labels |
| label-md | 15 bold | Buttons |
| timer | 15 bold, tabular | Timer and best times |

### Principles
Sentence case everywhere. Puzzle names are generated storybook names ("The Marsh of Eight"). Times always use tabular numerals.

## Layout
### Spacing System
4pt base: 4, 8, 16, 24, 32.

### Grid & Container
Board fills the width minus 18pt each side, centred under the title. Controls are a row of three pill buttons (Undo, Clear, Hint) with the pin button (or Return to pin and Re-pin side by side) centred under them, above the home indicator. On iPad (landscape only), Home and realm content is capped at a 640pt centred column, and the game screen puts the board on the left with the title, clue or ribbon, and controls in a 380pt column on the right.

### Whitespace Philosophy
Paper shows around the board. No cards on the game screen.

## Elevation & Depth
Flat. No shadows except the solved banner, which floats over the board with one soft shadow.

## Shapes
Pills for buttons and 20pt radius for realm cards. The board itself is square-cornered (a map sheet).

## Components
### Buttons
`button-outline`: 1.5pt ink outline on paper, used for Undo, Clear, Hint. `button-primary`: ink fill, used once per screen (Next puzzle on the banner).

### Cards & Containers
`realm-card`: one per board size on Home, with the size ("7 × 7"), progress (crowned of total) as a thin ink bar, and the first unsolved puzzle as a mini board.

### Navigation
System NavigationStack. Home, then the puzzle list for a size, then the game. Reopening a puzzle (resume, `-openPuzzle`) rebuilds the stack, so Back goes to the list. A solved puzzle offers "All puzzles" under Play again and Next puzzle, in the row the pin buttons held.

### Pills, Tags, and Chips
Difficulty shows as 1 to 4 small ink dots (`TierDots`) in the game header.

### Signature Components
**Board.** Layers, bottom to top:
1. Watercolour wash: each cell filled with its region pigment, run through a noise distortion shader so edges bleed, plus a pigment granulation shader.
2. Pencil grid: 0.5pt line at 28% ink between every cell.
3. Ink borders: 2.6pt (2.2pt above 8x8) where neighbouring cells are in different regions, 3.6pt outer frame, both through a gentle wobble shader (`inkWobble`).
4. Marks, drawn by hand: crosses are two tapered pen strokes in `on-surface-muted` (`InkCross`), crowns have bowed sides, uneven points and a wavering band (`Crown`), each tilted up to 5°. Both take the cell index as a seed, so no two cells match but a mark keeps its shape. A fine `inkWobble` over the marks layer gives the pen's ragged edge.

**Solved banner.** A ribbon that unfurls under the board with "Crowned in 3:12" (the time counts up from 0:00 on a fresh solve) and the best time, flanked by two small stars when it is a new best. A `wax` seal pressed with a gold crown drops onto it with a squash and a few flecks of wax. Play again and Next puzzle fade in once the ribbon is down.

**Compass rose.** Beside the Home title: a dashed ring draws in and the needle swings, overshoots and settles.

**Pin.** One save point per game. "Pin this board" saves the marks as they stand; the button then becomes two, "Return to pin" and "Re-pin" (both disabled until the board changes). Re-pin replaces the pin with the board as it stands, inking the pencilled marks, so a guess that held up becomes the new save point. Marks made since the pin are pencilled in at 45% strength (`Theme.pencilMark`), so a guess being tested is visible at a glance; a clashing crown stays full strength. Return to pin restores the pinned board and lifts the pin, so the next guess can be pinned again; Undo brings the abandoned guess back. Solving or Play again drops the pin. The pin is saved with the attempt and syncs with it.

**Crown tally.** Under the puzzle name on the game screen: one small crown per kingdom, drawn as a pencil outline and inked with a spring as each crown is placed (gold once the board is solved), then the timer and difficulty dots. VoiceOver reads it as "3 of 7 crowned".

**Clues.** Hint gives a clue, not an answer, in up to three steps: where to look (the rows, columns or kingdoms involved stay bright, the rest of the board fades under paper at 62%), then why, then which cells (faint pulsing crosses for cells to dot, a dashed outline for a crown or a cell to test). The button reads More while a clue has another step. Kingdoms are named by colour (`Theme.regionNames`), rows and columns are counted from the top left.

**Gilding.** On solve the crowns turn `gold` (with a `gold-deep` outline) row by row, each with a small burst of four-point stars, then a light sheen sweeps the board and a thin gold line appears inside the outer frame. Then the coronation (`Board/Coronation.swift`): a dotted `gold-deep` royal road is drawn crown to crown from the top row down, with a spinning star at its head; as it reaches each crown, a ring of light washes through that crown's kingdom; when it reaches the last crown, small gold lanterns rise from every crown and drift up over the title. Afterwards, while the board stays gilded, one crown at a time catches the light with a small glint every 1.7s. Gold appears only on a solved board.

**Puzzle list.** Each size opens as a four-column grid of square tiles numbered 1 up (`Views/RealmView.swift`), in one section per difficulty tier, easiest first: a serif heading (Easy, Medium, Hard, Expert), the tier's dots, and "N of M" crowned on the right. Puzzles are ordered by tier, so numbers and Next puzzle run through the sections in order. A solved tile is washed in a region colour with a small gold crown and its best time; an unsolved one shows its difficulty dots; the one in progress has a 2pt ink border. The list scrolls to the first unsolved puzzle. Puzzles are numbered by position in the list, not by id.

## Do's and Don'ts
### Do
- Keep the board the largest thing on screen.
- Pair every error with haptic and motion as well as colour.
- Label sizes and puzzles plainly: "7 × 7", "Puzzle 12". No storybook names.
### Don't
- No dark mode.
- No confetti or score popups. Celebrations stay on the board.
- Do not animate crosses; they are placed dozens of times per puzzle.

## Motion
| Event | Motion | Haptic |
|---|---|---|
| Puzzle opens (and Play again) | after 300ms the empty sheet (just its ink frame) drops in like a sheet laid on the table: from 94% scale, 22pt low and turned 1.2 degrees, on a 500ms spring. As it lands the kingdoms drop into it one at a time, top to bottom by first cell, 90ms apart. Each kingdom is a whole tile (its wash, its pencil grid and its ink outline) that tumbles 46pt from 130% scale, turned 4 to 8 degrees (alternate kingdoms lean opposite ways), over 280ms, squashes, bounces, shudders side to side for 220ms and throws dust (flecks of its colour and pencil grey, and a soft cloud) off its outline for 600ms. The board jolts with each landing, deeper for a bigger kingdom and deepest for the last. When the last tile settles the board-wide grid and dividers take over from the tiles' own lines and any crowns and crosses fade in. Times from `Entrance` in `Model/SolveTiming.swift` | a soft swell through the drop, a muffled landing with a paper thud, then a small thump with a short buzz and a quiet marimba bar as each kingdom lands (the last one harder), climbing the pentatonic scale to D. No sound or haptic when reopening a solved puzzle |
| Cross placed | none (frequency rule) | soft light tap; woodblock tick |
| Queen placed | crown scales 0.6 to 1 with spring; a ring of ink spreads from the cell over 500 to 700ms, wider and darker with each crown on the board; kingdom wash deepens over 450ms | full-strength thud with a short rumble tail that grows longer and deeper per crown; a marimba bar one pentatonic step higher per crown |
| Kingdom finished (crown placed, every other cell crossed) | a band of light crosses the kingdom over 600ms, clipped to its border, with a brief tint | two light ticks; two high bars |
| Last crown | as Queen placed | top bar and its octave, then a rumble that swells into the finale |
| Clash | clashing crowns turn red and shake 3 times over 300ms | two sharp knocks then a gritty buzz; two low bars a semitone apart |
| Solve | after 450ms each row of crowns bounces and turns gold with a star burst (70ms stagger); then board pulses to 1.04, sheen sweeps, gold frame line fades in; 500ms later the royal road travels crown to crown (90ms a leg) with a kingdom ripple at each; lanterns rise for 3.4s; ribbon unfurls with the time counting up; wax seal stamps 750ms later | one tap and bar per row rising in strength, a swelling rumble and bell chord on the finale, seven sparkle ticks, a light footstep and tick per crown on the road, a shimmer and six random bells for the lanterns, a heavy press and thump for the seal. All times from `Model/SolveTiming.swift` |
| New best | the seal is gilt (gold wax, red crown) | a run of five ticks and bells 250ms after the seal |
| Festival (1 solve in 16, by chance) | twice the lanterns, each in its kingdom's colour, rising for 4.6s | 14 lantern bells |
| Shooting star (1 solve in 16, by chance) | a gold star with a tapering tail arcs over the board and title 400ms after the lanterns, over 1.1s | descending bells over a rush of air, a long light buzz |
| Undo | undo arrow bounces down | selection tick |
| Pin, Return to pin, Re-pin | pin bounces down; pencilled marks fade over 250ms on return | selection tick |
| Puzzle list appears | scrolls to the first unsolved puzzle, centred, with no animation | none |
| Hint | lightbulb bounces; clue text slides up and fades in, the old one slides out | none |
| Home appears | cards rise 14pt and fade in, 60ms apart; progress bars fill from empty | none |
| Card or tile pressed | scales to 0.97 | none |

Reduce Motion: no shake or bounce; the board fades in without dropping and the kingdom washes fade in with no drop, shudder or dust; crowns and banner fade in. The road, ripples, lanterns, shooting star, kingdom shine, glints and ink drop are not drawn; the seal fades in rather than drops; Home cards fade without rising. A province map opens at the end of its travel, with no walk.

## Sound
The wood and bell set: a woodblock tick for crosses, marimba bars for crowns, a paper thud as a new board lands, small bells for the coronation. All synthesised by `tools/make_sounds.py` into `app/Queens/Resources/Sounds`, pitched on D major pentatonic so crowns climb a scale that cannot sound wrong and the finale resolves home. Sounds play inside the Core Haptics pattern for their event, so each lands with its haptic (iPad plays the sound alone). The audio session is ambient: the silent switch mutes it and other audio keeps playing. A speaker button in the game screen's toolbar turns sound off (`sound` in UserDefaults). Lantern bells pick pitch and gap at random so no two solves ring the same. The province map's travel reuses the set: a tick and light footstep per step of the walk, a knock and a bell as the new stop's name is written, or the seal press and chord when the walk ends at the castle.

## States
| State | Rule |
|---|---|
| Hover | Not applicable (touch only) |
| Focus | System focus for VoiceOver; each cell labelled "Row 3, column F, Marsh kingdom, queen" |
| Disabled | Undo disabled at 40% opacity when there is nothing to undo; Pin when the board is blank; Return to pin and Re-pin until the board differs from the pin |
| Loading | Puzzles load from the bundle at launch, under 100ms; no spinner |
| Empty | Never empty: every realm ships with 240 puzzles |
| Error | Clashing queens shown red with shake and haptic; no blocking dialogs |
