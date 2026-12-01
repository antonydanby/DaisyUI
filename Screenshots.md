# Screenshots

## Finding the current demos

Open `DaisyUIGroup.groupproj` for the packages and all twelve demo projects, or
`Demos\DaisyPaletteDemos.groupproj` for just the demos. Each category has VCL and
FMX applications in the same folder. Activate the application project before F9.

| Demo folder | Gallery | Examples |
| --- | --- | --- |
| `Demos\Demo-Actions` | [Actions](#actions) | Buttons, dropdowns, FABs and swaps |
| `Demos\Demo-Display` | [Display](#display) | Badges, cards, charts, lists, SVG and tables |
| `Demos\Demo-Feedback` | [Feedback](#feedback) | Alerts, loading, progress, toasts and tooltips |
| `Demos\Demo-Input` | [Input](#input) | Calendar, selection and edit controls |
| `Demos\Demo-Navigation` | [Navigation](#navigation) | Breadcrumbs, docks, drawers and menus |
| `Demos\Demo-Layout` | [Layout](#layout) | Indicators, stacks and panels |

Every current demo has a **Theme** select labelled before the selection, plus
**Themed title bar**, **Light / Dark** and **Right to Left** switches. See the
[demo guide](Manual.md#palette-organized-demos) for designer editing and tab layout.

**Capture provenance:** these Windows screenshots were taken from the previous
Basic, Edits and Charts demos, which have been removed. They illustrate the
reused controls, not the current application headers or exact tab layouts.
The gallery is now organized by the replacement categories; image filenames
retain their original names. Most VCL captures use **Corporate**; Drawer and
animated SVG use **Light**, and tooltip themes are labelled below. Sections
without a capture, such as Page control and Tab sheet, can be explored in the demos.

## Actions

### Button styles
![Styles](Screenshots/Basic-01-VCL-Tab01.png)

### Sizes
![Sizes](Screenshots/Basic-01-VCL-Tab09.png)

### Variants
![Variants](Screenshots/Basic-01-VCL-Tab04.png)

### Buttons
![Buttons](Screenshots/Basic-02-VCL-Tab07.png)

### Badge buttons
![Badge buttons](Screenshots/Basic-03-VCL-Tab04.png)

### Dropdown
![Dropdown](Screenshots/Basic-02-VCL-Tab04.png)

### FAB
![FAB](Screenshots/Basic-02-VCL-Tab08.png)

### Swap
![Swap](Screenshots/Basic-01-VCL-Tab07.png)

## Display

Chart examples are nested under **Chart**; table examples are nested under **Table**.

### Accordion
![Accordion](Screenshots/Basic-02-VCL-Tab02.png)

### Badges
![Badges](Screenshots/Basic-03-VCL-Tab01.png)

### Badge styles
![Styles](Screenshots/Basic-03-VCL-Tab02.png)

### Special
![Special](Screenshots/Basic-03-VCL-Tab03.png)

### Cards
![Cards](Screenshots/Basic-01-VCL-Tab03.png)

### Countdown
![Countdown](Screenshots/Basic-04-VCL-Tab01.png)

### List
![List](Screenshots/Basic-04-VCL-Tab02.png)

### Stat
![Stat](Screenshots/Basic-04-VCL-Tab03.png)

### Chat
![Chat](Screenshots/Basic-04-VCL-Tab04.png)

### Tables
![Tables](Screenshots/Basic-05-VCL-Tab02.png)

### Table features
![Table features](Screenshots/Basic-05-VCL-Tab03.png)

### Table sizes
![Table sizes](Screenshots/Basic-05-VCL-Tab04.png)

### SVG
![SVG](Screenshots/Basic-05-VCL-Tab06.png)

The current **Animated SVG** tab has design-time animated clock and shuffling-block
controls, separate from **SVG image**, with an **Animate SVG** checkbox to pause/resume and a **Restart**
button. The new controls derive from the static SVG image controls and share
their theme/variant and colour options. These still frames show the Light theme;
the hands rotate and the blocks follow chained end events in the running demos.

![VCL animated SVG clock and blocks (Light)](Screenshots/Basic-05-VCL-AnimatedSVG.png)
![FMX animated SVG clock and blocks (Light)](Screenshots/Basic-05-FMX-AnimatedSVG.png)

### SVG icons
![SVG icons](Screenshots/Basic-03-VCL-Tab05.png)

### Status
![Status](Screenshots/Basic-05-VCL-Tab07.png)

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

## Feedback

The **Loading** tab is also available in Actions and combines loading indicators,
loading buttons and animation buttons. Linear and radial progress now have separate tabs.

### Alerts
![Alerts](Screenshots/Basic-01-VCL-Tab11.png)

### Loading
Loading buttons, animation buttons and the standalone `TDaisyLoading` indicator in every kind, size and variant.

![Loading](Screenshots/Basic-02-VCL-Tab03.png)

### Progress
![Progress](Screenshots/Basic-04-VCL-Tab05.png)

### Toast
![Toast](Screenshots/Basic-02-VCL-Tab01.png)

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

## Input

Calendar and Date picker now have separate tabs. The Select captures show earlier
example sets; the current Select tab reuses the Basic-05 examples.

### FieldSet
![FieldSet](Screenshots/Basic-01-VCL-Tab02.png)

### Rating
![Rating](Screenshots/Basic-02-VCL-Tab05.png)

### Range
![Range](Screenshots/Basic-02-VCL-Tab06.png)

### Select
![Select](Screenshots/Basic-05-VCL-Tab01.png)

### Select (additional historical examples)
![Select](Screenshots/Edits-01-VCL-Tab05.png)

### Text input
![Text input](Screenshots/Edits-01-VCL-Tab02.png)

### Text area
![Text area](Screenshots/Edits-01-VCL-Tab06.png)

### Calendar
![Calendar](Screenshots/Edits-01-VCL-Tab03.png)

### Toggle
![Toggle](Screenshots/Edits-01-VCL-Tab04.png)

### Radio
`TDaisyRadio` in groups, sizes, variants and disabled states.

![Radio](Screenshots/Edits-01-VCL-Tab08.png)

## Navigation

The combined navigation capture is now split into **Breadcrumbs**, **Link**,
**Pagination** and **Steps** tabs. **Main menu**, **Popup menu**, **Page control**
and **Tab sheet** have dedicated tabs too.

### Navigation
Breadcrumbs, links, pagination and steps.

![Navigation](Screenshots/Basic-01-VCL-Tab06.png)

### Dock
Docks at the bottom, left and right, with evenly spaced and normally spaced items.

![Dock](Screenshots/Basic-01-VCL-Tab10.png)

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

### Menu
![Menu](Screenshots/Edits-01-VCL-Tab01.png)

### Menu badges
![Menu badges](Screenshots/Edits-01-VCL-Tab07.png)

## Layout

The old Utilities capture includes panels (now **Layout / Panel**) and themed
labels (now **Display / Label**). Form styler and Title bar panel have their own
Layout tabs; the latter is an in-tab preview, separate from the form title bar.

### Indicator
![Indicator](Screenshots/Basic-01-VCL-Tab05.png)

### Stack
![Stack](Screenshots/Basic-01-VCL-Tab08.png)

### Utilities
![Utilities](Screenshots/Basic-05-VCL-Tab05.png)

## Dark Theme

Historical **Dim** captures, labelled with the current demo category.

### Actions - Styles
![Styles (Dim)](Screenshots/Basic-01-VCL-Dark-Tab01.png)

### Display - Cards
![Cards (Dim)](Screenshots/Basic-01-VCL-Dark-Tab03.png)

### Navigation - Navigation
![Navigation (Dim)](Screenshots/Basic-01-VCL-Dark-Tab06.png)

### Navigation - Dock
![Dock (Dim)](Screenshots/Basic-01-VCL-Dark-Tab10.png)

### Feedback - Toast
![Toast (Dim)](Screenshots/Basic-02-VCL-Dark-Tab01.png)

### Display - Accordion
![Accordion (Dim)](Screenshots/Basic-02-VCL-Dark-Tab02.png)

### Feedback - Loading
![Loading (Dim)](Screenshots/Basic-02-VCL-Dark-Tab03.png)

### Actions - FAB
![FAB (Dim)](Screenshots/Basic-02-VCL-Dark-Tab08.png)

### Display - Badges
![Badges (Dim)](Screenshots/Basic-03-VCL-Dark-Tab01.png)

### Actions - Badge buttons
![Badge buttons (Dim)](Screenshots/Basic-03-VCL-Dark-Tab04.png)

### Display - Countdown
![Countdown (Dim)](Screenshots/Basic-04-VCL-Dark-Tab01.png)

### Display - Stat
![Stat (Dim)](Screenshots/Basic-04-VCL-Dark-Tab03.png)

### Layout / Panel and Display / Label - Utilities
![Utilities (Dim)](Screenshots/Basic-05-VCL-Dark-Tab05.png)

### Display - Status
![Status (Dim)](Screenshots/Basic-05-VCL-Dark-Tab07.png)

### Navigation - Menu
![Menu (Dim)](Screenshots/Edits-01-VCL-Dark-Tab01.png)

### Input - Calendar
![Calendar (Dim)](Screenshots/Edits-01-VCL-Dark-Tab03.png)

### Input - Radio
![Radio (Dim)](Screenshots/Edits-01-VCL-Dark-Tab08.png)

### Feedback - ToolTip

The bubble and `currentColor` SVG follow the Dim theme and `HintVariant`.

![VCL tooltip with animated SVG in Dim](Screenshots/Edits-01-VCL-ToolTip-Dim.png)
![FMX tooltip with animated SVG in Dim](Screenshots/Edits-01-FMX-ToolTip-Dim.png)

## Right-to-left (FMX)

Historical RTL captures. Use **Right to Left** in each current demo to try it.

### Display - Table
![Table (RTL)](Screenshots/Basic-05-FMX-RTL-Table.png)

### Input - Select
![Select (RTL)](Screenshots/Basic-05-FMX-RTL-Select.png)

### Navigation - Navigation
![Navigation (RTL)](Screenshots/Basic-01-FMX-RTL-Navigation.png)

### Navigation - Dock
In right-to-left mode the dock items run right to left, and the left and right docks swap sides.

![Dock (RTL)](Screenshots/Basic-01-FMX-RTL-Dock.png)
