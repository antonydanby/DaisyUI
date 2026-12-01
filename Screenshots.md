# Screenshots

The VCL demo gallery and selected FMX examples, captured on Windows. Existing VCL
tab images use **Corporate**; the new Drawer and ToolTip examples are labelled
**Light**, **Corporate** or **Dim** below. The animated SVG examples use **Light**.
Tabs are grouped by their names rather
than by a fixed run-time order.

For the new palette-organized applications, open
`Demos\DaisyPaletteDemos.groupproj`; see the [demo list](README.md#demos).
They reuse the examples pictured here, reorganized into Actions, Display,
Feedback, Input, Navigation and Layout. The captures below still show the
original demos, which have since been replaced and removed. The historical
capture filenames and headings are retained for reference: Actions contains
buttons and swaps; Display contains badges, cards, charts, lists, SVG and tables;
Feedback contains alerts, loading, progress, toasts and tooltips; Input contains
edit controls; Navigation contains menus, drawers and navigation controls;
Layout contains panels, indicators, stacks and title-bar examples.

| Demo | Shows |
| --- | --- |
| [Basic-01](#basic-01) | Buttons, field sets, cards, variants, indicators, navigation (breadcrumbs, links, pagination, steps), swaps, stacks, sizes, docks, alerts |
| [Basic-02](#basic-02) | Toasts, accordions, loading indicators and buttons, dropdowns, ratings, ranges, buttons, FABs |
| [Basic-03](#basic-03) | Badges and badge buttons |
| [Basic-04](#basic-04) | Countdowns, lists, stats, chat bubbles, progress, drawers |
| [Basic-05](#basic-05) | Selects, tables, utilities, static/animated SVG images, status |
| [Edits-01](#edits-01) | Menus, text inputs, calendars, toggles, selects, text areas, radio buttons, tooltips |
| [Charts-01](#charts-01) | Line, column, bar, pie, donut and radial charts |

## Basic-01

### Styles
![Styles](Screenshots/Basic-01-VCL-Tab01.png)

### FieldSet
![FieldSet](Screenshots/Basic-01-VCL-Tab02.png)

### Cards
![Cards](Screenshots/Basic-01-VCL-Tab03.png)

### Variants
![Variants](Screenshots/Basic-01-VCL-Tab04.png)

### Indicator
![Indicator](Screenshots/Basic-01-VCL-Tab05.png)

### Navigation
Breadcrumbs, links, pagination and steps.

![Navigation](Screenshots/Basic-01-VCL-Tab06.png)

### Swap
![Swap](Screenshots/Basic-01-VCL-Tab07.png)

### Stack
![Stack](Screenshots/Basic-01-VCL-Tab08.png)

### Sizes
![Sizes](Screenshots/Basic-01-VCL-Tab09.png)

### Dock
Docks at the bottom, left and right, with evenly spaced and normally spaced items.

![Dock](Screenshots/Basic-01-VCL-Tab10.png)

### Alerts
![Alerts](Screenshots/Basic-01-VCL-Tab11.png)

## Basic-02

### Toast
![Toast](Screenshots/Basic-02-VCL-Tab01.png)

### Accordion
![Accordion](Screenshots/Basic-02-VCL-Tab02.png)

### Loading
Loading buttons, animation buttons and the standalone `TDaisyLoading` indicator in every kind, size and variant.

![Loading](Screenshots/Basic-02-VCL-Tab03.png)

### Dropdown
![Dropdown](Screenshots/Basic-02-VCL-Tab04.png)

### Rating
![Rating](Screenshots/Basic-02-VCL-Tab05.png)

### Range
![Range](Screenshots/Basic-02-VCL-Tab06.png)

### Buttons
![Buttons](Screenshots/Basic-02-VCL-Tab07.png)

### FAB
![FAB](Screenshots/Basic-02-VCL-Tab08.png)

## Basic-03

### Badges
![Badges](Screenshots/Basic-03-VCL-Tab01.png)

### Styles
![Styles](Screenshots/Basic-03-VCL-Tab02.png)

### Special
![Special](Screenshots/Basic-03-VCL-Tab03.png)

### Badge buttons
![Badge buttons](Screenshots/Basic-03-VCL-Tab04.png)

### SVG icons
![SVG icons](Screenshots/Basic-03-VCL-Tab05.png)

## Basic-04

### Countdown
![Countdown](Screenshots/Basic-04-VCL-Tab01.png)

### List
![List](Screenshots/Basic-04-VCL-Tab02.png)

### Stat
![Stat](Screenshots/Basic-04-VCL-Tab03.png)

### Chat
![Chat](Screenshots/Basic-04-VCL-Tab04.png)

### Progress
![Progress](Screenshots/Basic-04-VCL-Tab05.png)

### Drawer

Start/end overlays, an expandable icon rail and a width-pinned sidebar, placed at
design time. Drawers are registered on the **Navigation** palette page.

**VCL (Light):** the start overlay is open, the icon rail is expanded and the
pinned drawer remains beside its page.

![VCL drawer overlays, expanded rail and pinned sidebar](Screenshots/Basic-04-VCL-Drawer.png)

**FMX (Light):** the matching Drawer tab. Its parent panels have `ClipChildren`
enabled so sliding content stays inside its panel.

![FMX drawer overlays, expanded rail and pinned sidebar](Screenshots/Basic-04-FMX-Drawer.png)

The VCL animation now composites the page and child windows with an alpha
overlay, avoiding intermediate background erases. Still images show the layout;
try opening, closing and reversing the drawers in Demo-Navigation to see the animation.

## Basic-05

### Select
![Select](Screenshots/Basic-05-VCL-Tab01.png)

### Tables
![Tables](Screenshots/Basic-05-VCL-Tab02.png)

### Table features
![Table features](Screenshots/Basic-05-VCL-Tab03.png)

### Table sizes
![Table sizes](Screenshots/Basic-05-VCL-Tab04.png)

### Utilities
![Utilities](Screenshots/Basic-05-VCL-Tab05.png)

### SVG
![SVG](Screenshots/Basic-05-VCL-Tab06.png)

The same SVG tab now also has design-time animated clock and shuffling-block
controls, with an **Animate SVG** checkbox to pause/resume and a **Restart**
button. The new controls derive from the static SVG image controls and share
their theme/variant and colour options. These still frames show the Light theme;
the hands rotate and the blocks follow chained end events in the running demos.

![VCL animated SVG clock and blocks (Light)](Screenshots/Basic-05-VCL-AnimatedSVG.png)
![FMX animated SVG clock and blocks (Light)](Screenshots/Basic-05-FMX-AnimatedSVG.png)

### Status
![Status](Screenshots/Basic-05-VCL-Tab07.png)

## Edits-01

### Menu
![Menu](Screenshots/Edits-01-VCL-Tab01.png)

### Text input
![Text input](Screenshots/Edits-01-VCL-Tab02.png)

### Calendar
![Calendar](Screenshots/Edits-01-VCL-Tab03.png)

### Toggle
![Toggle](Screenshots/Edits-01-VCL-Tab04.png)

### Select
![Select](Screenshots/Edits-01-VCL-Tab05.png)

### Text area
![Text area](Screenshots/Edits-01-VCL-Tab06.png)

### Menu badges
![Menu badges](Screenshots/Edits-01-VCL-Tab07.png)

### Radio
`TDaisyRadio` in groups, sizes, variants and disabled states.

![Radio](Screenshots/Edits-01-VCL-Tab08.png)

### ToolTip

The standard `Hint` and `ShowHint` properties display themed bubbles. The tab
demonstrates four placements, start/centre/end alignment, colour variants, an
always-open hint, emoji, wrapped text, static and animated SVG, SVG-only content,
and hints on inputs, toggles and icon menus.

**VCL (Corporate):** colour emoji text and an animated SVG hint.

![VCL tooltip with colour emoji](Screenshots/Edits-01-VCL-ToolTip-Emoji.png)
![VCL tooltip with animated SVG](Screenshots/Edits-01-VCL-ToolTip-SVG.png)

**FMX (Light):** the same ToolTip tab, with a themed SVG bubble drawn inside the form.

![FMX tooltip with animated SVG](Screenshots/Edits-01-FMX-ToolTip-SVG.png)

These are still frames: the spinner and pulse animate in the running demos.
See the [tooltip manual](Manual.md#tooltips) for the supported SVG animation features.

## Charts-01

Line, column, bar, pie, donut and radial charts. Each tab shows two charts placed at design time.

### Line
![Line](Screenshots/Charts-01-VCL-Tab01.png)

### Column
![Column](Screenshots/Charts-01-VCL-Tab02.png)

### Bar
![Bar](Screenshots/Charts-01-VCL-Tab03.png)

### Pie
![Pie](Screenshots/Charts-01-VCL-Tab04.png)

### Donut
![Donut](Screenshots/Charts-01-VCL-Tab05.png)

### Radial
![Radial](Screenshots/Charts-01-VCL-Tab06.png)

## Dark Theme

Selected tabs from the demos using the Dim theme.

### Basic-01 - Styles
![Styles (Dim)](Screenshots/Basic-01-VCL-Dark-Tab01.png)

### Basic-01 - Cards
![Cards (Dim)](Screenshots/Basic-01-VCL-Dark-Tab03.png)

### Basic-01 - Navigation
![Navigation (Dim)](Screenshots/Basic-01-VCL-Dark-Tab06.png)

### Basic-01 - Dock
![Dock (Dim)](Screenshots/Basic-01-VCL-Dark-Tab10.png)

### Basic-02 - Toast
![Toast (Dim)](Screenshots/Basic-02-VCL-Dark-Tab01.png)

### Basic-02 - Accordion
![Accordion (Dim)](Screenshots/Basic-02-VCL-Dark-Tab02.png)

### Basic-02 - Loading
![Loading (Dim)](Screenshots/Basic-02-VCL-Dark-Tab03.png)

### Basic-02 - FAB
![FAB (Dim)](Screenshots/Basic-02-VCL-Dark-Tab08.png)

### Basic-03 - Badges
![Badges (Dim)](Screenshots/Basic-03-VCL-Dark-Tab01.png)

### Basic-03 - Badge buttons
![Badge buttons (Dim)](Screenshots/Basic-03-VCL-Dark-Tab04.png)

### Basic-04 - Countdown
![Countdown (Dim)](Screenshots/Basic-04-VCL-Dark-Tab01.png)

### Basic-04 - Stat
![Stat (Dim)](Screenshots/Basic-04-VCL-Dark-Tab03.png)

### Basic-05 - Utilities
![Utilities (Dim)](Screenshots/Basic-05-VCL-Dark-Tab05.png)

### Basic-05 - Status
![Status (Dim)](Screenshots/Basic-05-VCL-Dark-Tab07.png)

### Edits-01 - Menu
![Menu (Dim)](Screenshots/Edits-01-VCL-Dark-Tab01.png)

### Edits-01 - Calendar
![Calendar (Dim)](Screenshots/Edits-01-VCL-Dark-Tab03.png)

### Edits-01 - Radio
![Radio (Dim)](Screenshots/Edits-01-VCL-Dark-Tab08.png)

### Edits-01 - ToolTip

The bubble and `currentColor` SVG follow the Dim theme and `HintVariant`.

![VCL tooltip with animated SVG in Dim](Screenshots/Edits-01-VCL-ToolTip-Dim.png)
![FMX tooltip with animated SVG in Dim](Screenshots/Edits-01-FMX-ToolTip-Dim.png)

## Right-to-left (FMX)

The demos have a "Right-to-left" check box that sets `BiDiMode` on the form.

### Basic-05 - Table
![Table (RTL)](Screenshots/Basic-05-FMX-RTL-Table.png)

### Basic-05 - Select
![Select (RTL)](Screenshots/Basic-05-FMX-RTL-Select.png)

### Basic-01 - Navigation
![Navigation (RTL)](Screenshots/Basic-01-FMX-RTL-Navigation.png)

### Basic-01 - Dock
In right-to-left mode the dock items run right to left, and the left and right docks swap sides.

![Dock (RTL)](Screenshots/Basic-01-FMX-RTL-Dock.png)
