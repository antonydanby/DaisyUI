# Daisy UI Component Manual

This manual describes every component in the Daisy UI VCL and FMX sets. The two sets are identical: each `TDaisyXxx` (VCL) has an `TDaisyFmxXxx` twin (FMX) with the same properties, events and behavior. Both appear on palette pages named after the daisyUI groups (VCL: **DaisyUI - Actions**, **Display**, **Feedback**, **Input**, **Navigation**, **Layout**; FMX: **DaisyUI FMX - Actions** and so on) and share one palette icon.

The designs are inspired by [daisyUI](https://daisyui.com). They are not exact copies.

## Contents

- [Common features](#common-features)
  - [Lighter and darker themes with Background](#lighter-and-darker-themes-with-background)
  - [Aura on buttons and cards](#aura-on-buttons-and-cards)
- [Palette-organized demos](#palette-organized-demos)
- [Components (A-Z)](#components-a-z)
- [Upgrading and migration](#upgrading-and-migration)
- [Tips](#tips)

## Palette-organized demos

Open `DaisyUIGroup.groupproj` (all projects) or
`Demos\DaisyPaletteDemos.groupproj` (demos only), then activate a **VCL** or **FMX**
application in one of the six categories: **Actions**, **Display**, **Feedback**,
**Input**, **Navigation** or **Layout**. Both framework projects share a
`Demos\Demo-<Category>` folder, with component-named tabs matching the palette.
The [README demo table](README.md#demos) lists the contents.

Both groups also include four practical-use-case pairs: **Dashboard**, **Login**,
**Application** and **Schedule**, each in its own `Demos\FeatureDemo-<Name>` folder
with `FeatureDemo-<Name>-VCL.dproj` and `FeatureDemo-<Name>-FMX.dproj` projects,
distinct from the palette demos' `Demo-` prefix.
Their pages combine designer-persisted charts, lists, forms, navigation and
calendar controls into complete sample layouts. Interactions stay in memory;
Login demonstrates validation rather than authentication, and Schedule uses
1-3 December 2026 as its fixed sample event.

The **Theme** select uses `LabelMode = slmBefore` and `LabelText = 'Theme'`.
Its selection stays synchronized with the **Light / Dark** theme controllers.
**Themed title bar** and **Right to Left** apply to the demo form. Scroll the tab
strip horizontally when not all tabs fit. Buttons, badges, charts, menus and
tables have nested example tabs; Loading groups indicators and button variants.

All visual examples are stored in `MainVCL.dfm` / `MainFMX.fmx` for editing in
the designer, not created in event handlers. Most content and interactions
in the palette categories come from the original demos, which have now been
replaced and removed. The four practical-use-case pairs have new layouts.
The Page control tab shows all four tab styles; Tab sheet demonstrates custom
tab colour, disabled content and a designer-editable hidden sheet. Layout's
Title bar panel is an in-tab preview, while the header switch controls the
actual form title bar.

Layout's **Join** tab covers horizontal and vertical buttons, a resizable
responsive group, mixed input/select/indicator content, pill-shaped outer
corners and radio-style single selection. Display's **ScrollBox** tab has
vertical, two-axis and nested scrolling with editable content, reset/end/reveal
actions and position feedback. Both frameworks use saved designer components.

These are source-linked Windows applications with Win32/Win64 Debug/Release
configurations, so rebuilding them uses the current library source rather than
an older installed runtime package.

For example, open `Demos\Demo-Navigation\Demo-Navigation-VCL.dproj` and activate
**Demo-Navigation-VCL** before pressing F9. Selecting a source tab does not change
the active project. If the IDE requests a host application, a package is active;
activate the demo application instead.

## Common features

All visual components descend from `TDaisyControl` (VCL) or `TDaisyFmxControl` (FMX). The following published properties are therefore available on every component unless stated otherwise.

| Property | Description |
| --- | --- |
| `ThemeKind` | Theme to use. `dtInherit` (default) takes the theme from the parent control, then from the form's `TDaisyFormStyler`. Others: light, dark, cupcake, dracula, corporate, pastel, wireframe, cmyk, winter, dim, nord, silk, bumblebee, emerald, halloween, garden, forest, lofi, fantasy, autumn, professional, grass green, enterprise, minimal, soft grey. |
| `Variant` | Colour role: `dvDefault`, `dvNeutral`, `dvPrimary`, `dvSecondary`, `dvAccent`, `dvInfo`, `dvSuccess`, `dvWarning`, `dvError`. |
| `Style` | `dsSolid`, `dsOutline`, `dsDash`, `dsSoft`, `dsGhost`. Only on the components that have these looks: buttons (`TDaisyButton` and its variants), `TDaisyBadge`, `TDaisyAlert`, `TDaisyPanel`/`TDaisyCard`, `TDaisyFieldSet`, `TDaisyTextInput`/`TDaisyTextArea`/`TDaisyDatePicker`, `TDaisySelect`, `TDaisyPagination`, `TDaisyToast` and `TDaisyFloatingActionButton`. Other components follow `Variant` and the theme only and have no `Style`. |
| `SizeKind` | `dzXS`, `dzSM`, `dzMD` (default), `dzLG`, `dzXL`, `dzUserDefined`. Controls fonts and default metrics, and a named size snaps the control back to its size when you resize it. `dzUserDefined` never resizes the control, so it keeps the bounds you give it (fonts and paddings then follow `dzMD`). |
| `ContentPadding` | Inner padding in pixels. `-1` uses the theme/size default. |
| `CornerRadius` | Corner radius in pixels. `-1` uses the theme/size default. |
| `ShadowSize` | Shadow size in pixels. `-1` uses the default for the component. |

The usual standard properties (`Align`, `Anchors`, `Constraints`, `Cursor`, `Enabled`, `Font`, `Hint`, `ShowHint`, `PopupMenu`, `TabOrder`, `TabStop`, `Visible`) and events (`OnClick`, `OnDblClick`, `OnEnter`, `OnExit`, `OnMouseDown`, `OnMouseMove`, `OnMouseUp`, `OnMouseEnter`, `OnMouseLeave`, `OnContextPopup`) are published as well.

Common behavior:

- **Theming:** change `ThemeKind` on a parent (for example a `TDaisyPanel` or the form via `TDaisyFormStyler`) and all children set to inherit follow it.
- **Theme names:** `DaisyThemeCaption` returns a theme's display name;
  `DaisyThemeFromCaption` converts it back, ignoring case and raising an
  exception for an unknown name.
- **AutoFit / AutoHeight:** on components that have it, the control sizes itself to its content.
- **Icons:** `SVG` properties take SVG markup; `Emoji` properties take a text character. In the `SVG` property editor, **Load...** and **Save...** default to `.svg` files.
- **Drawing:** all controls are drawn with anti-aliasing and no flicker.
- **Visibility:** `Visible` is handled once in `TDaisyControl` (VCL: the control also hides at design time when `Visible` is False; FMX uses the native handling). Setting it back to True repaints the control. On a `TDaisyTabSheet`, `Visible` maps to `TabVisible`, which shows or hides the tab.
- **Right-to-left:** every component publishes `BiDiMode` and `ParentBiDiMode`. With `bdRightToLeft` (or `bdRightToLeftReadingOnly` for text only) a control mirrors its drawing, text alignment, hit-testing, popups and drop-downs. Directional icons (chevrons, arrows) flip; check marks, logos and emoji stay upright. VCL: set `BiDiMode` on the form, then call `FlipChildren(True)` to mirror the layout. FMX: call `TDaisyControl.ApplyBiDiMode(Form, bdRightToLeft)`.
- **Input methods (IME):** the VCL `TDaisyTextInput` and `TDaisyTextArea` support Korean, Japanese and Chinese input. The composition is drawn inline at the caret and the IME windows are placed beside it.
- **Design time:** animations and timers are not started at design time.
- **Tooltips:** see [Tooltips](#tooltips). Every component shows a daisyUI tooltip through its normal `Hint` and `ShowHint` properties.

### Lighter and darker themes with Background

Every theme has three base surface colours: **Base-100**, **Base-200** and **Base-300**. In light themes Base-100 is the lightest surface and Base-200 and Base-300 are progressively deeper. In dark themes it is the other way round: Base-100 is the darkest surface and Base-200 and Base-300 are progressively lighter. Which surface a control paints with is controlled by its `Background` property (`TDaisyBackground`):

| Value | Meaning |
| --- | --- |
| `dbBase100` | Use the theme's Base-100 surface. |
| `dbBase200` | Use the theme's Base-200 surface. This is the default for form-level containers. |
| `dbBase300` | Use the theme's Base-300 surface. |

`Background` is published on the containers and surfaces: `TDaisyPanel`, `TDaisyPageControl`, `TDaisyTabSheet`, `TDaisyAccordion`, `TDaisyDrawer` and the other surface controls (and their `TDaisyFmx` equivalents). Set it per control to choose that control's surface.

The form controls `TDaisySelect`, `TDaisyTextInput`, `TDaisyTextArea`, `TDaisyDatePicker`, `TDaisyCheckBox`, `TDaisyRadio`, `TDaisyToggle` and `TDaisyThemeController` (and their `TDaisyFmx` equivalents) also publish `Background`, default `dbBase200`. It colours the field, box or switch surface that was previously always Base-100; set `dbBase100` to get the old look on a Base-200 form.

**Getting a lighter or darker version of any theme.** Set `Background` on the form's `TDaisyFormStyler` (or `TDaisyFmxFormStyler`). Base-200 always remains the form's base, but its value is swapped with another surface, so every control that follows the theme shifts with it:

| Styler `Background` | Base-100 becomes | Base-200 becomes | Base-300 becomes |
| --- | --- | --- | --- |
| `dbBase200` (default) | Base-100 | Base-200 | Base-300 |
| `dbBase100` | Base-200 | Base-100 | Base-300 |
| `dbBase300` | Base-100 | Base-300 | Base-200 |

In practice:

- Choose **`dbBase200`** for the theme exactly as designed.
- Choose **`dbBase100`** for the lightest version of a light theme (the form uses the white or near-white surface). On a dark theme it gives the darkest version.
- Choose **`dbBase300`** for the darkest version of a light theme (the form uses the deepest surface). On a dark theme it gives the lightest version.

The change applies at once: at design time the form preview updates, and at run time the styler calls `ApplyTheme` so the whole form repaints. Because the swap happens in the theme, no control needs individual changes, and every theme, including the new light themes (`dtProfessional`, `dtGrassGreen`, `dtEnterprise`, `dtMinimal` and `dtSoftGrey`), gets three looks for free. At run time the value is global (shared by all forms), not per form.

A control's own `Background` is still applied on top of the form's choice. For example, a panel set to `dbBase100` uses whatever the form's styler has made Base-100.

### Aura on buttons and cards

TDaisyButton and TDaisyCard (and the button types derived from it, such as the badge, icon, loading and dropdown buttons) can be framed by an animated glow, like daisyUI's ura. It is drawn outside the control's body, so a control with an aura needs room around it: the body is inset by the aura margin (the aura size's padding plus 14 px) on every side. At design time, setting Aura grows the control by that margin and setting it back to `akNone` shrinks it again, so the body keeps its size.

- Aura: `akNone` (the default), `akDefault` (a comet tail), `akDual` (two tails), `akRainbow`, `akHolo`, `akGold`, `akSilver` or `akGlow` (a pulsing radial glow).
- AuraSize: `azXS` to `azXL` (`azMD` by default); sets the ring thickness.
- AuraColor: the colour of `akDefault`, `akDual` and `akGlow`. The default (`clNone` / `Null`) uses the variant colour. The other kinds have their own colours.
- AuraBackColor: an optional colour behind the light (daisyUI ura-bg-*).
- AuraAnimated: turns the animation on (the default) or off.
- AuraDuration: the animation period in milliseconds; 0 uses the style's default (6 s, or 20 s for `akHolo`).

The animation only repaints while the control is visible. The **Aura** tab inside **Button** on Demo-Actions shows every style, size and colour option.

### Tooltips

There is no separate tooltip component. Set `Hint` and `ShowHint` as usual and the control shows a daisyUI tooltip: a rounded bubble with an arrow, drawn in the theme's colours. The bubble supports colour emoji and static or animated SVG. The VCL version draws it with Direct2D, so emoji render in colour.

| Property | Description |
| --- | --- |
| `Hint`, `ShowHint` | The text, and whether it shows. `ParentShowHint` works as usual. Long text wraps at 320 pixels. |
| `HintPlacement` | `dhpTop` (default), `dhpBottom`, `dhpLeft` or `dhpRight`: the side of the control the tooltip opens on (daisyUI `tooltip-top` and so on). |
| `HintAlign` | `dhaStart`, `dhaCenter` (default) or `dhaEnd`: where the arrow sits along that side (daisyUI `tooltip-start`, `-center`, `-end`). |
| `HintVariant` | The tooltip colour: `dvDefault` is neutral; `dvNeutral`, `dvPrimary`, `dvSecondary`, `dvAccent`, `dvInfo`, `dvSuccess`, `dvWarning` and `dvError` match daisyUI `tooltip-primary` and the rest. |
| `HintOpen` | Keeps the tooltip visible while the control is shown (daisyUI `tooltip-open`). It disappears when the control hides, and it does not need `ShowHint`. |
| `HintSVG` | SVG markup drawn above the `Hint` text. With an empty `Hint` the SVG is shown on its own. `currentColor` is the tooltip's text colour, so one SVG suits every theme and variant. |

Notes:

- Animated SVG works for `animate`, `animateTransform` and `set` (SMIL), with `values`, `from`/`to`, `dur`, `begin` and `repeatCount`. CSS keyframes, `animateMotion`, `by`, `use`, clip paths and masks are not supported and are drawn static.
- The daisyUI responsive tooltip variants (`sm:tooltip-open` and the like) are not supported: a desktop application has no breakpoints.
- `TDaisyMenu` with `IconsOnly` shows each item's caption as a tooltip when you point at its icon.
- The tooltip appears while the application is active, like any VCL or FMX hint. In the VCL the usual `Application.HintPause` applies.
- FMX: the bubble is a control owned by the form, so it is clamped to the form's client area, and it stays visible for as long as the pointer stays over the control (there is no timeout). It hides when the pointer leaves, on a click, or when the form is deactivated.
- The shared animation implementation is `Daisy.SVG.Animated` (`Source\Common\Daisy.SVG.Animated.pas`). It supports SVG transforms and SMIL in `HintSVG` and the derived [animated SVG controls](#tdaisyanimatedsvg-tdaisyfmxanimatedsvg). The original `TDaisySVGImage` remains static.
- Both Demo-Feedback demos have a **ToolTip** tab with placement, alignment, colour variants, emoji, wrapped text, static SVG, animated SVG, SVG-only hints and icon-menu hints.

## Components (A-Z)

### TDaisyAccordion, TDaisyFmxAccordion

A vertical list of collapsible panels, like daisyUI's *collapse/accordion*. Each item has a title and body text. Clicking a title expands it and, unless `AllowMultiple` is set, collapses the others.

- `Items`: the panels (title, body, expanded state).
- `Icon`: the expand indicator (none, arrow or plus/minus).
- `Joined`: draws the panels as one connected block instead of separate cards.
- `Background`: `dbBase100`, `dbBase200` (default) or `dbBase300` selects the theme base surface used for the panels.
- `AllowMultiple`: lets several panels stay open.
- `OnToggle`: raised when a panel opens or closes.

### TDaisyAlert, TDaisyFmxAlert

A banner showing a message with an icon, for information, success, warning or error. The colour comes from `Variant` and the look from `Style` (solid, outline, dash, soft).
Soft, outline, dashed and ghost alerts adjust low-contrast text and icons for readability
against their actual surface.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300` selects the theme's
  base surface. Soft alerts tint that surface; solid coloured variants retain their
  variant fill. Transparent and disabled fills are composited onto the selected surface.
- `Caption`: the message text.
- `IconKind`: the icon shown at the start (info, success, warning, error, or none).

### TDaisyAnimationButton, TDaisyFmxAnimationButton

A `TDaisyLoadingButton` that automatically plays its loading animation for a short time when clicked, then stops.

- `AnimateOnClick`: enable the click animation.
- `Duration`: how long the animation runs.
- `OnAnimationFinished`: raised when it stops.
- Also has everything from `TDaisyLoadingButton`.

### TDaisyAnimatedSVG, TDaisyFmxAnimatedSVG

Palette: **DaisyUI - Display** (VCL), **DaisyUI FMX - Display** (FMX).

Derived from `TDaisySVGImage` / `TDaisyFmxSVGImage`, with the same `SVG`,
`Colored`, theme, variant and sizing properties. Paste animated SVG into `SVG`
or use the existing SVG property editor to load a file.

- `Active`: True by default. False pauses at the current frame; True resumes
  without jumping forward over the paused interval.
- `Restart`: rewinds to the initial frame. It keeps the current `Active` setting.
- Changing `SVG` restarts playback. Static SVG and bare path data are also accepted.
- `Colored = False` uses the resolved theme/variant colour while preserving fill,
  stroke and opacity; True preserves the SVG colours, with `currentColor` still
  following the control's colour.
- Animations use the shared main-thread animation clock. Design-time previews
  stay at the initial frame and do not subscribe to the clock.
- Both Demo-Display demos contain the supplied clock and shuffling blocks on the
  **Animated SVG** tab, with design-time Pause/Resume and Restart controls.

The renderer supports numeric/colour `animate`, `animateTransform`, `set`,
transforms, `values`, `from`/`to`, key times/splines, repeats and frozen end states.
`begin` can contain semicolon-separated clock values or `id.begin` / `id.end`
syncbases, optionally followed by a nonnegative offset such as `+0.1s`.
Chained end events can loop, as in the blocks example; the most recently started
animation takes precedence over an older frozen value. Unresolved event
references do not start an animation immediately.

CSS keyframes, user-driven events, negative syncbase offsets, `animateMotion`,
`by`, `use`, clip paths and masks are not supported. The same renderer improvements
also apply to animated tooltip SVGs. In code using both the VCL control and shared
renderer, qualify the latter as `Daisy.SVG.Animated.TDaisyAnimatedSVG`.

### TDaisyBadge, TDaisyFmxBadge

A small pill used for counts, tags and short status text.
The default solid Dark badge uses a strengthened single border for visibility.

- `Caption`: the text.
- `Icon`, `SVG`: an optional icon, and `IconPosition` (before or after the text).
- `AutoWidth`: sizes the badge to its text.
- Use `Variant`, `Style` and `SizeKind` for the look.

### TDaisyBadgeButton, TDaisyFmxBadgeButton

A `TDaisyButton` with a badge attached to its top corner, for example an inbox button with a message count.

- `BadgeText`, `ShowBadge`: the badge content and visibility.
- `BadgeVariant`, `BadgeStyle`, `BadgeSize`: the badge's own look.
- `BadgeIcon`, `BadgeSVG`: optional badge icon.

### TDaisyBreadcrumbs, TDaisyFmxBreadcrumbs

A navigation trail (daisyUI "Breadcrumbs"), for example *Home > Documents > Add Document*. When the trail is wider than the control, the mouse wheel scrolls it.

- `Items`: the crumbs. Each has a `Caption`, an optional `Icon` (SVG or emoji), `Enabled`, `Tag` and `OnClick`.
- `Separator`: `dbsChevron` (default) or `dbsSlash`.
- `AutoFit`: sizes the control to its crumbs.
- `OnItemClick`: raised with the index of the clicked crumb.

### TDaisyButton, TDaisyFmxButton

The standard button. Supports every variant, style and size, hover and pressed states, and keyboard focus.

Default-variant solid buttons retain their Base-200 fill and use the theme's
neutral boundary colour, keeping them visible on Base-200 canvases. Keyboard focus
strengthens that same single border rather than adding an inset ring; mouse
clicks do not leave a keyboard-focus cue. This is
a native contrast adaptation; coloured variants, other styles and disabled
colour treatment retain their existing behaviour.
On dark themes these neutral buttons lighten on hover and lighten further while
pressed, so their interaction states remain visible against the dark canvas.
Light, Cupcake, Wireframe, CMYK, Winter, Nord, Silk, Bumblebee and Lofi neutral buttons use a content-derived boundary instead
of the very pale Base-300, retaining their original fills and border widths.
Corporate and the other themes keep their existing boundary colours.
Silk's and Lofi's dark solid primary, secondary, accent and neutral buttons lighten on hover
and press; selected Join buttons use the pressed appearance.
Pastel soft primary, accent and error buttons use light tinted fills and visible
boundaries; primary soft buttons use `#F8F3FD` normally and `#F1E6FD` on hover,
and error soft buttons use `#FEF2F2` and `#FDE0E0` respectively.
Pastel coloured ghost, outline and dashed buttons use readable
captions while ghost buttons remain borderless. The Pastel primary ghost hover
uses a translucent lavender that appears as `#F8F3FD` over Base-200.

- `Caption`: button text.
- `Action`: links a standard action; an explicitly assigned `OnClick` takes
  precedence over the action's execute handler.
- `SVG`, `IconPosition`: optional icon and its placement.
- `ModalResult`: (VCL) closes a modal form with the given result when clicked.
- `WordWrap` (default False): wraps the caption within the available width and
  respects explicit line breaks. Increase `Height` in the designer to fit the
  required lines; wrapping does not resize the button. Wrapped buttons retain
  their chosen height when `SizeKind` or RTL changes; single-line buttons keep
  the usual automatic height when `SizeKind` changes.
- `CaptionAlignment`: `caLeftAligned`, `caCentreAligned` (default), or
  `caRightAligned`, from `Daisy.Theme`. Aligns the caption and its adjacent
  icon/badge/loading indicator as a group; wrapped lines follow the same
  alignment. Left/right follow the existing mirrored layout in RTL.

The same options apply to badge buttons, dropdown-menu triggers and
loading/animation buttons, including their busy captions. Icons, badges and
dropdown chevrons reserve their own space rather than overlapping the text.
The FMX caption property is named `Text`; the layout properties have identical
names in both frameworks. See **Demo-Actions > Button > Wrapping and alignment**
for designer-persisted examples.

To try the examples, run `Demo-Actions-VCL` or `Demo-Actions-FMX`, select
**Button**, then its fourth subtab, **Wrapping and alignment**. Compare the three
alignment columns, open the wrapped dropdown, and try the option controls.
The header's **Light / Dark** and **Right to Left** switches also apply to this
page. Change the sample controls' width in the designer to see captions reflow;
allow enough height for the resulting lines.

After updating the library, rebuild and reload the installed design-time
packages before opening the updated forms in the designer, so the Object
Inspector and form reader recognise the new published properties.

#### Other caption controls

| Controls | Multiline/alignment support |
| --- | --- |
| Check box, radio, toggle | `WordWrap` and `CaptionAlignment`, defaulting to False and `caLeftAligned`. Set `AutoFit = False`, then choose `Width` and `Height` for multiline captions. The checkbox/radio/track stays beside the text. |
| Theme controller | The same options for the external caption on toggle, toggle-icons and checkbox kinds. Set `AutoFit = False` and allow enough height; icon-only kinds and generated theme names in button/radio kinds are unchanged. |
| Label | Already has `WordWrap`, `Alignment`, `VerticalAlignment` and `AutoFit`; existing properties and defaults are unchanged. |
| Alert, chat bubble, toast, card body | Already use multiline text layouts. Their existing sizing/content properties are unchanged. |
| Icon-only square/circle buttons | Remain icon-only; no multiline caption is drawn. |
| Links, badges, menu/tab/breadcrumb items and field legends | Remain compact single-line surfaces. Collection-based items and editors retain their existing alignment, ellipsis and scrolling rules rather than inheriting an unrelated caption setting. |

Shared caption layout lives in `TDaisyControl`, but the properties are published
only by controls that draw these captions. Existing forms retain their previous
single-line layout unless wrapping is enabled.

### TDaisyCalendar, TDaisyFmxCalendar

A month calendar with month navigation, based on daisyUI's calendar.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300` selects the theme's surface.
- `SelectedDate`: the chosen date (single mode).
- `SelectionMode`: `csSingle` or `csRange`.
- `RangeStart`, `RangeEnd`: the chosen range (range mode).
- `FirstDayOfWeek`: Monday to Sunday.
- `ShowOutsideDays`: shows days from the neighbouring months.
- `OnChange`: raised when the selection changes.

### TDaisyCard, TDaisyFmxCard

A container with a title, body text and a soft shadow. It is a panel, so other controls can be placed on it.

- `Title`, `Body`: the heading and the text.
- `ShadowSize` adjusts the shadow.
- Inherits everything from `TDaisyPanel`.
- Supports an animated [aura](#aura-on-buttons-and-cards).

### TDaisyChart, TDaisyFmxChart

A chart in the style of Flowbite (ApexCharts). Drawing and layout are shared by the VCL and FMX versions. An empty chart shows sample data at design time.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300`; `Bordered` defaults to True.
- `ChartType`: `dctLine`, `dctArea`, `dctColumn`, `dctBar`, `dctPie`, `dctDonut` or `dctRadial`.
- `Series`: a collection of items with `Name`, `Data` (comma-separated numbers, such as `6500, 6418, 6456`) and `Color` (an HTML colour such as `#1C64F2`; empty uses the theme palette).
- `Labels`: one category (or slice) name per line.
- `DataLabels`: shows values on the bars and slices (percentages for pie and donut).
- `ChartWidth`, `ChartHeight`: the size of the chart (the same as `Width` and `Height`).
- `Colors`: palette for pie, donut and radial slices.
- `Stacked`: stacks column and bar series.
- `Curve`, `StrokeWidth`, `MarkerSize`: line style.
- `BarRadius`, `HoleSize`: bar corner radius and donut hole size.
- `ShowGrid`, `ShowXAxis`, `ShowYAxis`, `ShowTooltip`: parts of the chart.
- `LegendPosition`: bottom, top, left, right or none.
- `ShowTotal`, `TotalLabel`: the total (donut) or average (radial) shown in the centre.
- `ValuePrefix`, `ValueSuffix`: text around the values, such as `$`.
- With one series, pie, donut and radial charts use its values as the slices. With several series, each series is one slice using the sum of its values.

### TDaisyChatBubble, TDaisyFmxChatBubble

A chat message in a bubble, on the left or right.

- `Caption`: the message.
- `Placement`: start (received) or end (sent).
- `Header`, `HeaderTime`, `Footer`: text above and below the bubble.
- `ShowAvatar`, `Avatar`, `SVG`, `AvatarText`: the avatar picture, SVG or initials.
- `AutoHeight`: grows with the message.

### TDaisyCheckBox, TDaisyFmxCheckBox

A check box.

- `Checked`, `Indeterminate`: state.
- `Caption`: the label.
- `AutoFit`: sizes to the caption.
- `OnChange`: raised when the state changes.

### TDaisyCircleButton, TDaisyFmxCircleButton

A round button that shows only an icon. Set `SVG` for the glyph. Same options as `TDaisyButton`.

### TDaisyCountdown, TDaisyFmxCountdown

A display of numeric segments (for example hours, minutes, seconds) with animated digit changes.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300`; `Bordered` defaults to True.
- `Segments`: the values shown.
- `Separator`: character between segments.
- `LabelPlacement`: where unit labels appear.
- `Boxed`: draws each segment in a box.
- `DigitCount`: minimum digits per segment.
- `Active`: starts and stops the countdown.
- `Animated`: animates digit changes.
- `ShowSeconds`: includes the seconds segment.
- `AutoFit`: fits to content.
- `OnFinished`: raised when the countdown reaches zero.

### TDaisyDatePicker, TDaisyFmxDatePicker

A text input that opens a calendar popup. The picked date is written back into the text field, and typing a date moves the calendar.

- `Date`: the selected date.
- `DateFormat`: how the date is shown in the text.
- `PopupPlacement`: where the calendar appears: `ppShowBelow` (default), `ppShowAbove`, `ppShowLeft`, `ppShowRight`.
- `CalendarVariant`: colour of the popup calendar.
- `FirstDayOfWeek`, `ShowOutsideDays`: passed to the calendar.
- `OnDateChange`: raised when the date changes.
- Also has the text input properties (`Placeholder`, `LabelText`, `Legend` and others).

### TDaisyDivider, TDaisyFmxDivider

A line with optional text that separates content (daisyUI divider). It is transparent, has no shadow and is 240 x 32 by default.

- Caption (VCL) / Text (FMX): the text in the middle of the line. Leave it empty for a plain line.
- Direction: `ddVertical` (the default) draws a horizontal line between stacked content; `ddHorizontal` draws a vertical line between content side by side. At design time, switching Direction swaps the width and height.
- Placement: `dvpCenter` (the default), `dvpStart` or `dvpEnd` positions the text along the line.
- Variant: colours the line; the default is a faint line in the text colour.

### TDaisyDock, TDaisyFmxDock

A bar of icon buttons with labels (daisyUI "Dock"). It sits at the bottom by default and can also dock to the top, left or right. Left and right docks lay their items out vertically.

- `Background`: Base-100 (default), Base-200 or Base-300.
- `Items`: the dock items (`Caption`, `Icon`, `Enabled`, `Tag`, `OnClick`).
- `ItemIndex`: the selected item (default 0).
- `Placement`: `ddpBottom` (default), `ddpTop`, `ddpLeft` or `ddpRight`.
- `Spacing`: `dspEven` spreads the items over the whole dock; `dspNormal` packs them from the start with `IconSpacing` pixels between them.
- `DirectionFlow`: the direction the items flow: `difTopToBottom`, `difBottomToTop`, `difLeftToRight` or `difRightToLeft`. A value for the other axis is converted to its equivalent.
- `ShowLabels`: shows the captions under the icons.
- `AutoThickness`: sizes the dock's thickness from `SizeKind`.
- `Bordered`: shows or hides the dock's border (default True).
- `ShowExpandCollapse`: left and right docks show a `<` / `>` button that steps `VisibleState` between `vsExpanded` (the full `SizeKind` width), `vsCollapsed` (a narrow strip of icons without labels) and `vsFullyCollapsed` (a 16 pixel strip with only the expand button).
- `OnChange`: raised when `ItemIndex` changes. `OnItemClick`: raised with the clicked index. `OnVisibleStateChange`: raised when `VisibleState` changes.
- In a right-to-left layout the items run right to left and left and right docks swap sides.
- Sub-menus: every dock item has its own `Items` (a list of `TDaisyMenuItem`, the same as `TDaisyMenu`). Sub-items can always be added. Only visible sub-items count; clicking an item with at least one opens a flyout instead of selecting it. The flyout opens away from the dock: to the left for `ddpRight`, to the right for `ddpLeft`, below for `ddpTop` and above for `ddpBottom`. It shows icons and captions when the dock is `vsExpanded` and icons only otherwise (only left and right docks can be collapsed). Choosing a flyout item selects its parent dock item and raises `OnSubItemClick(Sender, Item)`. `CloseUp` closes an open flyout.

### TDaisyDrawer, TDaisyFmxDrawer

Palette: **DaisyUI - Navigation** (VCL), **DaisyUI FMX - Navigation** (FMX).

The daisyUI *drawer*: a side panel that slides in over the page and dims it, or sits beside the page. The drawer is only the side panel. Drop the sidebar's controls (a `TDaisyMenu`, buttons and so on) on it. The page is whatever else shares the drawer's parent, so put the drawer and the page in the same panel or form and the drawer works on that panel's area.

- `Placement`: `ddpStart` (default) or `ddpEnd`. The start side is the left, or the right in a right-to-left layout; the drawer slides in from there (daisyUI `drawer-end` is `ddpEnd`).
- `Mode`: `ddmOverlay` (default) slides over the page. `ddmInline` takes its own space and pushes the page aside (a persistent sidebar).
- `Open`: opens or closes the drawer. At design time the drawer always shows fully open at the size you gave it.
- `SideWidth`: the width of the open drawer (default 320, daisyUI `w-80`).
- `Background`: `dbBase100`, `dbBase200` (default) or `dbBase300` selects the theme base surface used for the drawer.
- `RailWidth`: when greater than 0 the drawer is an inline icon rail of that width when closed and expands to `SideWidth` when opened (daisyUI *icon-only drawer*). Default 0.
- `PinWidth`: when greater than 0 and the parent is at least that wide the drawer is pinned: open, inline and not dismissible (daisyUI `lg:drawer-open`). Narrower than that it is a normal overlay drawer again. Default 0.
- `Overlay`: dims the rest of the parent while an overlay drawer is open (default True).
- `CloseOnOverlayClick`: a click on the dimmed area closes the drawer (default True).
- `Animated`: slides and fades over 0.3 seconds instead of jumping (default True).
- `OnOpen`, `OnClose`: raised when `Open` becomes True or False. `OnChange`: raised after either.
- Public: `Toggle`, `OpenDrawer`, `CloseDrawer`, `Pinned` (read only) and `Progress` (0 to 1, how far open it is).

Notes:

- At run time the drawer manages its own `Left`, `Width`, `Align`, `Anchors` and `Visible`. Set `Top` and `Height` (or the page's layout) at design time. A fully closed overlay drawer is hidden.
- Keep the page's own controls outside the drawer. Controls put inside the drawer scroll in and out with it.
- The dimmed area covers only the drawer's parent, so a drawer in a panel dims that panel. The scrim follows its parent when the form is resized or the page is hidden (for example when you switch tabs).
- FMX: when the drawer's parent is not the form itself, set the parent's `ClipChildren` to True so the drawer is clipped to that panel while it slides.
- The Esc key does not close the drawer. Handle it on the form and call `CloseDrawer` if you want that.
- In a right-to-left layout `ddpStart` is on the right.
- VCL repainting: the drawer's parent and child windows are composited together while drawers are attached; the parent's original composition setting is restored when its last drawer is removed. The overlay's opacity and transparent cutout are updated together, without erasing a live window region. A dedicated 15 ms timer drives the 0.3-second slide, including first and repeated openings; actual frame cadence depends on machine load.
- Both Demo-Navigation demos have a **Drawer** tab showing start/end overlays, an expandable icon rail and a width-pinned sidebar. The demo controls are placed on the forms at design time.

### TDaisyDropdownMenu, TDaisyFmxDropdownMenu

A button that opens a popup list of items when clicked.
Click the button again, click outside the popup, or press Escape to dismiss it
without choosing an item.

- `Items`: the menu entries.
- `Placement`: where the popup opens.
- `OnItemClick`: raised when an item is chosen.
- `OnOpen`, `OnClose`: raised as the popup shows and hides.

### TDaisyFieldSet, TDaisyFmxFieldSet

A bordered group container with a legend and an optional description, used to group related input fields. Child controls are placed inside it.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300` selects the surface. Solid and soft coloured variants tint the selected base colour.
- `Bordered`: shows the border independently of style (default True). Dash style draws a dashed border.
- `Legend`: the group heading.
- `Description`: small text under the group.

### TDaisyFloatingActionButton, TDaisyFmxFloatingActionButton

A round button that expands to show a set of round action buttons (a speed dial).

- `Caption`: the main button text or glyph.
- `Items`: the action buttons.
- `Direction`: the direction in which the items expand.
- `OnItemClick`: raised when an action is clicked.

### TDaisyFormStyler, TDaisyFmxFormStyler

A non-visual component that applies a Daisy theme to its form.

- `Theme`: the theme for the form and inheriting controls. Changing it in the
  designer previews that form independently of other open forms; explicit control
  themes are preserved. `dtInherit` follows the current global theme. At run time,
  changing the styler's theme still changes the global theme.
- `ThemedTitleBar`: also themes the window title bar (caption colours require Windows 11). Assigning the current value again reapplies it to existing windows, so it can be used in `OnShow` even if startup updates ran before the form was visible.
- `StyleForm`: paints the form background.
- `Background`: selects Base-100, Base-200 (default) or Base-300. Base-200 stays the
  form canvas and themed caption colour, but its value is swapped with the chosen
  surface, which gives a lighter or darker version of the theme (see
  [Lighter and darker themes with Background](#lighter-and-darker-themes-with-background)).
  Changing it calls `ApplyTheme`, so the IDE and running form update immediately.
  Legacy `Base200Background` form values are still loaded.
- `ApplyTheme`, `Refresh`: reapply the theme and repaint the form.
- `StyleStdControls`: also colours standard labels and check boxes (and VCL radio
  buttons; VCL scroll-box backgrounds are styled when `StyleForm` is enabled).

The design-time preview updates the form's native colour/fill and these standard
controls' colour properties when their respective styling options are enabled;
the designer can save those properties with the form. It does not theme the IDE's
native title bar.

### TDaisyHero, TDaisyFmxHero

A large banner (daisyUI hero) with a title, text, an optional figure and any controls you place on it, such as a call-to-action button. It is 480 x 280 by default and has no shadow.

- Background: `dbBase100`, `dbBase200` (the default) or `dbBase300`.
- Title: the large heading.
- Body: the text under the heading.
- Figure: a picture shown beside the text, scaled to cover its square and drawn with rounded corners.
- FigurePlacement: `hfpLeft` (the default) or `hfpRight`. Without a Figure the text is centred in a column.
- Picture: an image drawn behind everything, scaled to cover the hero and centred.
- Overlay: darkens the Picture with the theme's neutral colour at 50% (daisyUI hero-overlay) and switches the text to the neutral content colour so it stays readable.
- CenterContent: lays the controls that are not aligned out below the text, so the title, text and buttons read as one block that is centred vertically (and horizontally when there is no Figure). It re-applies when the hero is resized.

### TDaisyIndicator, TDaisyFmxIndicator

A wrapper that attaches a small item (badge, status dot or button) to a corner of the control placed inside it, such as a notification count on a card.

The wrapper is transparent. The Layout examples use bordered Base-100 panels
(`Style = dsOutline`) for their content; badge/status variants retain their own colours. An explicitly
soft or coloured content panel remains a different surface by choice.

- `ItemKind`: `ikBadge`, `ikStatus` (a solid dot) or `ikButton`.
- `ItemText`: the badge or button text (not used for a status dot).
- `ItemVariant`, `ItemStyle`, `ItemSize`: the item's look.
- `HorizontalPlacement`: `ihStart`, `ihCenter`, `ihEnd`.
- `VerticalPlacement`: `ivTop`, `ivMiddle`, `ivBottom`.
- `ShowItem`: shows or hides the item.
- `OnItemClick`: raised when the item is clicked.

### TDaisyJoin, TDaisyFmxJoin

A transparent Layout container inspired by [daisyUI Join](https://daisyui.com/components/join/).
Both versions inherit their framework's `TDaisyControl`.

- Place existing Daisy buttons, text inputs or selects inside the Join in their
  desired child order. Visible children are packed with one shared border;
  internal corners become square and the outer corners retain each child's
  `CornerRadius`. Child dimensions and existing `OnClick` handlers are preserved.
- `Direction`: `jdHorizontal` (default) or `jdVertical`.
- `Responsive`: when True, uses vertical layout below `Breakpoint` logical
  pixels of the Join's own width, horizontal layout at or above it. Default
  breakpoint: 768. Resize the Join, not its children, to change orientation.
- Nested wrappers are supported, including an Indicator containing a button;
  the first visible, form-owned Daisy descendant supplies the joined surface.
- `SingleSelect`: gives one member a persistent pressed appearance.
  `SelectedIndex` is the zero-based visible-child slot, or -1 for no selection.
  Clicking or keyboard-activating a member selects it; `OnChange` reports a
  changed selection without replacing the member's own click event.
- Horizontal placement follows RTL. Removing a member or destroying the Join
  restores its normal corners without overwriting its saved radius.

### TDaisyLabel, TDaisyFmxLabel

A themed text label.

- `Caption`, `Alignment`, `VerticalAlignment`, `WordWrap`, `AutoFit`.
- `Muted`: uses a softer text colour.

### TDaisyLink, TDaisyFmxLink

A text link (daisyUI "Link"), coloured by `Variant`.

- `Caption` (VCL) / `Text` (FMX): the link text.
- `URL`: the address to open when the link is clicked (optional; use `OnClick` for your own action).
- `Underline`: `dluAlways` (default) or `dluHover` (only while the mouse is over it).
- `AutoFit`: sizes the control to its text (default True).

### TDaisyList, TDaisyFmxList

A list of rows, each with an image or icon, title, subtitle and optional action buttons.

- `Background`: `dbBase100` (default), `dbBase200` or `dbBase300`; `Bordered` defaults to True.
- `Items`: the rows.
- `Header`: an optional heading above the list.
- `Layout`: arrangement of row content.
- `UppercaseSubtitle`: shows subtitles in capitals.
- `AutoHeight`: sizes to the number of rows.
- `OnItemClick`: raised when a row or action is clicked.

### TDaisyLoading, TDaisyFmxLoading

A standalone loading animation (daisyUI "Loading").

- `Kind`: `dlSpinner` (default), `dlRing`, `dlDots`, `dlBars`, `dlBall` or `dlInfinity`.
- `Active`: runs the animation (default True); a stopped indicator is not drawn.
- `AutoFit`: sizes the control from `SizeKind` (16, 20, 24, 32 or 40 pixels).
- `Variant`: colours the animation (default is the text colour).

On Pastel, enabled coloured indicators use a more visible tint on Base-100 and
Base-200; default and disabled colours remain unchanged.

### TDaisyLoadingButton, TDaisyFmxLoadingButton

A button that can show a loading indicator while work is running.

- `Loading`: shows or hides the indicator (the button ignores clicks while loading).
- `LoadingKind`: spinner, ring, dots, bars, ball or infinity.
- `IndicatorPosition`: before or after the caption.
- `LoadingCaption`: text shown while loading.

### TDaisyMainMenu, TDaisyFmxMainMenu

A themed horizontal menu bar for the top of a form, with drop-down sub menus.

- `Items`: menu entries and sub entries.
- `IconSize`: icon size.
- `OnItemClick`: raised when an entry is clicked.

`Background` uses `TDaisyBackground`: `dbBase100`, `dbBase200` (default), or
`dbBase300`. `Border` defaults to True and affects only the menu bar, not its
drop-down or cascading submenu borders.

**Migration:** replace old `mbStandard` and `mbTheme` values in code and form
files with `dbBase200` and `dbBase100` respectively. The former `mbParent`
transparent-parent option has no equivalent; replace it with a base colour.
Rebuild the design-time packages before opening migrated forms in the designer.

Try **Demo-Navigation > Main menu**: the selector and checkbox change the top
menu, and the example on the green panel uses Base-100 without a bar border.

### TDaisyMenu, TDaisyFmxMenu

A menu that can be vertical or horizontal, with icons, separators, titles and nested items.

- `Items`: the entries.
- `Orientation`: vertical or horizontal.
- `IconSize`, `IconsOnly`: icon display.
- `FlyoutIconsOnly`: sub-menu flyouts show just the icons of their items (the caption becomes the tooltip). Give the sub-items icons.
- `Background`: Base-100 (default), Base-200 or Base-300.
- `Bordered`: draws a border without changing the background.
- `AutoFit`: sizes to its items.
- `AutoActive`: highlights the clicked item.
- `OnItemClick`: raised when an entry is clicked.

#### Menu items (`TDaisyMenuItem`)

Each entry of `TDaisyMenu`, `TDaisyMainMenu` and `TDaisyPopupMenu` is a `TDaisyMenuItem`. Besides `Caption`, `Icon`, `ShortCut`, `Badge`, `Enabled` and `Items` it has:

- `Checked`: shows a check mark.
- `AutoCheck`: toggles `Checked` each time the item is clicked.
- `RadioItem`: makes the item behave like a radio button. Checking it clears the other radio items that share its `GroupIndex` in the same list, and the mark is a dot by default (see `RadioMark`). With `AutoCheck`, clicking selects the item and never clears it, so one item of the group stays checked. Use this for choices such as the theme.
- `GroupIndex`: the radio group number (default 0). Radio items with different numbers in the same list form separate groups.
- `RadioMark`: what a checked radio item shows, `mrmDot` (default) or `mrmTick` for the same check mark as other checked items. Set it on each item of the group.
- `Action`: links a standard action. The item takes the action's `Caption` (or `Text`), `Enabled`, `Visible`, `ShortCut` and `Checked`, follows every later change to them, and runs the action's `OnExecute` when clicked. If the action has `AutoCheck` set, clicking the item toggles the action's `Checked` and the item shows it, so you do not need `AutoCheck` on the item as well.

#### Menu designer

At design time `TDaisyMainMenu`, `TDaisyMenu` and `TDaisyPopupMenu` (and the FMX versions) have a menu designer that shows the whole menu in one window. You can move from one top level entry to another, or into any sub-menu, without closing and reopening editors.

- The window follows the menu's layout. For a horizontal menu (`TDaisyMainMenu`, or `TDaisyMenu` with `Orientation = moHorizontal`) the top level entries run along a bar across the top of the window, left to right, exactly as they do on the menu. When the menu is mirrored (right-to-left `BiDiMode`) the bar runs right to left. Click an entry on the bar to see its sub-items in the tree underneath. A vertical menu (a popup menu or a vertical `TDaisyMenu`) shows every entry in one tree.
- Open it by double-clicking the component, with **Menu Designer...** on its right-click menu, or with the **...** button on `Items`. The **...** button on the `Items` of a sub-item opens the same window with that sub-menu's entry selected.
- Selecting an entry selects its `TDaisyMenuItem` in the Object Inspector, so every other property is edited there. Edit the caption in the box at the bottom (a caption of `-` makes a separator).
- The toolbar and keys: **New Item** (`Ins`) adds an entry after the selected one, **New Sub-item** (`Ctrl+Ins`) adds one inside it, **Separator** adds a separator line, **Delete** (`Del`) removes the entry and its sub-items, **Move Up** / **Move Down** (`Ctrl+Up` / `Ctrl+Down`) reorder, **Outdent** (`Ctrl+Left`) moves an entry out of its sub-menu and **Indent** (`Ctrl+Right`) moves it into the sub-menu of the entry above.
- For an entry on the bar, the move buttons read **Move Left** / **Move Right** (`Ctrl+Left` / `Ctrl+Right`) and move it along the bar, following what you see on screen even when the menu is mirrored. **Indent** still moves it into the sub-menu of the entry before it.

### TDaisyPageControl, TDaisyFmxPageControl

A tabbed container. Add pages with **New Page** at design time; each page is a `TDaisyTabSheet` / `TDaisyFmxTabSheet`. Tab headers are styled by `Variant` and `SizeKind`; `TabStyle` picks the tab look. Pages can be selected at design time by clicking them.

- `TabStyle`: `dtsNone`, `dtsBox`, `dtsBorder` (default) or `dtsLift`. With `dtsBorder` the bar sits directly under the tab caption and is only as long as the caption.
- `TabPosition`: tabs at the top or bottom.
- `Background`: Base-100, Base-200 (default) or Base-300 for the area behind the tabs and page. The active sheet's `Background` controls its own content area.
- `Bordered`: enables the line around the page area (default True); the active sheet's `Bordered` must also be True. `VisibleBorder` remains a legacy alias.
- `StretchBox`: with `dtsBox`, the box behind the tabs spans the whole control (default True); False wraps only the tabs. The box uses the page control's background colour.
- A sheet's `TabOrder` sets its position in the tab strip immediately, including in the form designer. Moving a tab renumbers its siblings; the runtime `PageIndex` API uses the same order. Reordering does not change the active page.
- Tab order is preserved when saving the form, independently of the active page or child-window Z-order. Saved `TabOrder` values are also respected when loading older forms whose object blocks are in a different order.

### TDaisyPagination, TDaisyFmxPagination

Page buttons (daisyUI "Pagination") with previous and next buttons, a highlighted current page and collapsed ranges such as `1 ... 9 10 11 ... 20`.

- `Background`: Base-100 (default), Base-200 or Base-300.
- `Bordered`: shows the outer border (default True), independently of button borders.
- `PageCount`, `CurrentPage`: the number of pages (default 10) and the current one (default 1). `OnChange` is raised when the current page changes.
- `Siblings`: pages shown each side of the current page (default 1). `Boundary`: pages always shown at each end (default 1).
- `ShowPageNumbers`, `ShowPrevNext`: show the page buttons and the previous/next buttons.
- `PrevCaption`, `NextCaption`: texts for the previous and next buttons (when set they replace the arrows).
- `Joined`: draws the buttons as one connected group (default True) instead of separate buttons.
- `Alignment`: left, centre or right within the control.
- `AutoFit`: sizes the control to its buttons.

### TDaisyPanel, TDaisyFmxPanel

A plain themed container with a background, optional border and a soft shadow. Use it to group controls or to set a theme for everything inside it.

`Background` selects `dbBase100` (default), `dbBase200` or `dbBase300` for neutral surfaces; coloured solid and soft variants retain their variant colours. `Bordered` defaults to True and can be set independently of `Style`.

### TDaisyPopupMenu, TDaisyFmxPopupMenu

A themed context menu.

- `Items`: the entries.
- `IconSize`: icon size.
- `Target`: the control the menu belongs to.
- `OnPopup`: raised just before it opens.
- `OnItemClick`: raised when an entry is clicked.

### TDaisyProgress, TDaisyFmxProgress

A horizontal progress bar.

- `Min`, `Max`, `Value`: the range and current position.
- `Indeterminate`: shows a moving bar for unknown progress.
- `AutoFit`: sizes to the theme default.

### TDaisyRadialProgress, TDaisyFmxRadialProgress

A circular progress indicator.

- `Min`, `Max`, `Value`: the range and position.
- `Thickness`: ring width.
- `ShowValue`, `DisplayText`: text shown in the centre.
- `Filled`: fills the centre.

### TDaisyRadio, TDaisyFmxRadio

A radio button (daisyUI "Radio"): a circle with a dot when checked, plus a caption.

- `Checked`: selects this radio; the others in its group are cleared.
- `GroupIndex`: radios with the same parent and `GroupIndex` are mutually exclusive (default 0). Give each group on a shared parent its own index.
- `Caption` (VCL) / `Text` (FMX): the label.
- `SizeKind`: circle size (16, 20, 24, 28 or 32 pixels). `Variant`: colour when checked. If the neutral colour has insufficient contrast against Base-100, the neutral-content or base-content colour is used instead.
- `AutoFit`: sizes to the circle and caption.
- `OnChange`: raised when `Checked` changes. Space selects the radio; the arrow keys move to the previous or next radio in the group.

### TDaisyRange, TDaisyFmxRange

A slider.

- `Min`, `Max`, `Value`, `Step`: range and position.
- `Orientation`: `roHorizontal` or `roVertical`.
- `ShowFill`: colours the track up to the thumb. If the neutral colour has insufficient contrast against Base-100, the neutral-content or base-content colour is used for the fill and thumb instead.
- `TickCount`, `TickLabels`: tick marks and their labels.
- `AutoFit`: sizes to its content.
- `OnChange`: raised when the value changes.
- A focus ring appears around the thumb while the value is being changed and fades away after about two seconds.

### TDaisyRating, TDaisyFmxRating

A star or heart rating.

- `Value`, `Count`: current rating and number of shapes.
- `Shape`: `rsStar`, `rsStar2` or `rsHeart`.
- `AllowHalf`: half-step ratings.
- `AllowClear`: clicking the current value clears it.
- `ReadOnly`: display only.
- `MultiColor`: gives the shapes different colours.
- `Spacing`: gap between shapes.
- `AutoFit`, `OnChange`.

### TDaisyScrollBox, TDaisyFmxScrollBox

A themed scrolling container on the Display palette pages, implemented as a
`TDaisyControl` descendant rather than a standard scrollbox with an OS scrollbar.
The VCL version uses GDI+; FMX uses its canvas and a clipped viewport.

`Background` selects `dbBase100`, `dbBase200` (default) or `dbBase300`; `Bordered` defaults to True. Existing forms without a stored `Background` now use Base-200.

- Place visual children inside it in the form designer. Children are saved
  directly under the ScrollBox in DFM/FMX; internal viewport machinery is not
  serialized. At runtime, `Content` is their actual parent.
- Content bounds grow from visible children. `ContentWidth` / `ContentHeight`
  supply minimum extents (0 means automatic). Client-aligned children stretch
  with the viewport rather than preserving stale overflow after resizing.
- `HorzPosition` / `VertPosition` are nonnegative logical offsets, clamped to
  the content bounds. Scrolling moves the content surface, not child coordinates.
  `ViewWidth`, `ViewHeight`, `ExtentWidth` and `ExtentHeight` expose the ranges.
- `ScrollTo`, `ScrollBy` and `ScrollInView` move the viewport. Call
  `UpdateScrollBars` after a batch of programmatic content changes if needed.
- Wheel scrolls vertically, Shift-wheel horizontally; horizontal-only overflow
  also accepts the ordinary wheel. Scrollbars support thumb dragging and track
  clicking. Focus the ScrollBox for arrows, Page Up/Down, Home and End.
- `OnScroll` fires when a position actually changes, including clamping after
  content shrinks. It does not fire repeatedly for the same clamped position.
- Tracks, thumbs, borders and background follow the existing Daisy theme.
  Nested scrollboxes and RTL are supported. This does not change any theme's
  palette or the background rules of existing controls.

### TDaisySelect, TDaisyFmxSelect

A drop-down selection box.

- `Items`: text choices, including colour emoji. For an emoji-only dropdown, put one emoji per entry; no captions are required. On Windows, VCL draws emoji with Direct2D and FMX uses its colour-font renderer.
- `SVGItems`: a collection of SVG images. Open the collection editor, add an item and edit its `SVG` property (paste markup or load an `.svg` file). Original SVG colours are preserved; `currentColor` follows the theme. Leave `Items` empty for image-only choices, or supply captions at matching indexes for images with text. Each collection item holds one complete SVG document, including multiline markup; it supports the same SVG features as `TDaisySVGImage`.
- `ItemCount` (read-only): the larger of `Items.Count` and `SVGItems.Count`; unmatched entries show just text or just the image.
- `ItemIndex`: the selected index (`-1` for none).
- `Placeholder`: text shown when nothing is selected.
- `LabelText`, `LabelMode`: the label and where it is drawn.
- `Legend`, `Hint`: fieldset-style legend and helper text.
- `SelectedIndicator`: marks the selected item in the list.
- `Emoji`, `SVG`: a fixed leading icon, independent of the selected choice.
- `DropDownRows`: how many rows the list shows.
- `AutoFit`, `OnChange`.

The Input VCL/FMX demos' **Select** tab contains designer-saved emoji-only, SVG-only and SVG-with-caption examples. Image choices use the same keyboard, mouse, scrolling and selection events as text choices. Changing the item lists closes an open popup and clamps a selection that is now out of range.

### TDaisySquareButton, TDaisyFmxSquareButton

A square button that shows only an icon. Set `SVG` for the glyph. Same options as `TDaisyButton`.

### TDaisyStack, TDaisyFmxStack

Places its child controls in layers like a deck of cards, with the last child on top.

- `Direction`: which side the lower layers peek out: `sdBottom`, `sdTop`, `sdStart`, `sdEnd`.
- `LayerOffset`: the offset of each layer.
- `CycleOnClick`: clicking a child sends the front one to the back (for a card, click its title).
- `Animated`, `AnimationTime`: animates the swap, in milliseconds.
- `Cycle` method: cycles from code.

### TDaisyStat, TDaisyFmxStat

A block of statistics, each with a title, large value, description and optional action.

- `Items`: the statistics.
- `Direction`: horizontal or vertical layout.
- `Centered`: centres the text.
- `AutoFit`: sizes to its content.
- `OnActionClick`: raised when an action is clicked.

### TDaisyStatus, TDaisyFmxStatus

A small dot showing a state, such as online or error.

- `Animation`: none, ping or bounce.
- `Emoji`, `SVG`: shows a glyph instead of a dot.
- `AutoFit`.

### TDaisySteps, TDaisyFmxSteps

A process indicator (daisyUI "Steps"): a row or column of numbered or icon circles joined by lines, with the completed steps highlighted.

- `Items`: the steps. Each has a `Caption`, an optional `Icon`, `Content` (text shown in the circle instead of its number), `Variant` (the step's own colour; `dvDefault` follows `ActiveStep`), `Enabled`, `Tag` and `OnClick`.
- `ActiveStep`: the last completed step, counted from 1 (default 1). Steps up to it are drawn in `ActiveVariant`.
- `ActiveVariant`: the colour of the completed steps.
- `Orientation`: `dsoHorizontal` or `dsoVertical`.
- `BreakWidth`: when the control is narrower than this many pixels (0 disables it), a horizontal steps control switches to vertical.

### TDaisySVGImage, TDaisyFmxSVGImage

Displays an SVG image.

- `SVG`: the SVG markup.
- `Colored`: keeps the SVG's own colours instead of using the theme text colour.
- This control is static. Use `TDaisyAnimatedSVG` / `TDaisyFmxAnimatedSVG` for animation.

### TDaisySwap, TDaisyFmxSwap

Toggles between two states (and optionally a third, indeterminate state) by swapping one visual for another.

- `Active`: the on/off state.
- `Indeterminate`: the third state.
- `Effect`: `seFade`, `seRotate`, `seFlip` or `seNone`.
- `OnText`, `OffText`, `IndeterminateText`: text for each state.
- `OnIcon`, `OffIcon`, `IndeterminateIcon`: SVG for each state.
- `OnChange`: raised when the state changes.

### TDaisyTable, TDaisyFmxTable

A data table drawn from `Columns` and `Rows`.

- `Columns`, `Rows`: the content, including cell text, badges, images and buttons.
- `Columns[i].UseCaption`: False by default preserves the kind-specific heading.
  Set True to show `Columns[i].Caption` instead of a checkbox column's select-all
  checkbox (also in the repeated footer). The caption heading is not clickable;
  the individual row checkboxes still work. For a `ckCheckbox` column captioned
  `Favorite`, set `UseCaption = True` to display **Favorite** above the checkboxes.
- `ShowHeader`, `ShowFooter`.
- `Zebra`: alternating row shading.
- `HoverRows`: highlights the row under the mouse.
- `Background`, `HeaderBackground`, `FooterBackground`: independently choose `dbBase100`,
  `dbBase200` or `dbBase300` from the current theme. All default to `dbBase100`.
- `Bordered`: draws an outer border; defaults to True and does not change the background.
  Existing streamed tables that did not explicitly store `Bordered` now use True.
- `RightToLeft`: reverses column order.
- `PinRows`: keeps header and footer visible while scrolling.
- `AutoHeight`: sizes to the row count.
- `OnRowClick`, `OnButtonClick`.

### TDaisyTabSheet, TDaisyFmxTabSheet

A single page of a `TDaisyPageControl`. Place the page's controls on it. Use its `Caption` (`Text` in FMX) for the tab text. It is created by the page control and can be selected at design time. `Visible` maps to `TabVisible`: False hides the tab (and the page) without removing it.

`Background` selects `dbBase100`, `dbBase200` (default) or `dbBase300`.
`Bordered` defaults to True; the page control's `Bordered` must also be True.
The deprecated `Base200Background` property has been removed; use `Background`.

### TDaisyTextArea, TDaisyFmxTextArea

A multi-line text input. It shares the text input properties:

- `Text`, `Placeholder`, `ReadOnly`, `MaxLength`.
- `Legend`, `HelperText`, `LabelText`, `LabelMode`.
- `OnChange`, `OnKeyDown`, `OnKeyPress`, `OnKeyUp`.

### TDaisyTextInput, TDaisyFmxTextInput

A single-line text input.

- Everything listed under `TDaisyTextArea`.
- `PasswordChar`: masks the text.
- `StartEmoji`, `StartSVG`, `EndEmoji`, `EndSVG`: icons at either end.
- `AutoFit`: sizes the height to the font.

### TDaisyThemeController, TDaisyFmxThemeController

A toggle that switches the form between two themes, for example *Corporate* and *Dim*. Place it on a form and choose the two themes; it updates the theme of the form and every control that inherits it. The demos each include one.

### TDaisyTitleBarPanel, TDaisyFmxTitleBarPanel

Not a daisyUI component: a themed title bar that can host other controls (dock, text input, toggle, swap, buttons, badges, labels).

- **VCL**: a `TTitleBarPanel` (it descends from `TCustomTitleBarPanel`, so it is not a `TDaisyControl`). Drop it on the form; the form's `CustomTitleBar.Control` is set to it and `CustomTitleBar.Enabled` to True at run time when `AutoAttach` is True and the form has no title bar control yet. While the form styler's `ThemedTitleBar` is True it colours `CustomTitleBar` from the form's selected canvas surface (there is no `Variant`) and recolours it when the theme changes. When it is False the system colours are used. Colours are only applied at run time. The panel overlays the top of the form's client area, so place the other controls below it. `CustomButtons` and `OnPaint` work as on `TTitleBarPanel`.
- **FMX**: FMX has no custom title bar, so this is one: a bar aligned to the top that draws the form's caption and the minimize, maximize and close buttons, drags the window and maximises on double-click. `HideNativeTitleBar` (default True) sets the form's `BorderStyle` to `None` at run time, so a form with it cannot be resized from its edges; set it to False to keep the native title bar and use the panel as a themed container. `ShowCaption`, `CaptionAlignment`, `SystemButtons` adjust the bar.

When used as actual window chrome, both versions follow the styled form canvas.
Standalone themed containers, including the Layout previews, use Base-100.

### TDaisyToast, TDaisyFmxToast

Transient messages that appear in a corner of the parent and disappear after a delay. Place the toast on the parent that should host the messages (for example a tab sheet) and call `Post(Text, Variant)` (or `Post(Text, Variant, Seconds)`) to show a message. `Clear` removes all messages.

- `HorizontalPlacement`: `thStart`, `thCenter`, `thEnd`, measured from the parent's left edge.
- `VerticalPlacement`: `tvTop`, `tvMiddle`, `tvBottom`.
- `Duration`: 3, 4, 5 or 8 seconds.
- `MaxMessages`: the maximum number shown at once; older ones are removed.

### TDaisyToggle, TDaisyFmxToggle

An on/off switch.

- `Checked`, `Indeterminate`: state.
- `Caption`: the label.
- `ShowIcons`: draws tick and cross icons on the switch.
- `AutoFit`, `OnChange`.

## Upgrading and migration

### Replacing the old demo projects

The six palette-category folders replace the removed `Basic-01` through
`Basic-05`, `Edits-01` and `Charts-01` folders. Each replacement contains both
`Demo-<Category>-VCL.dproj` and `Demo-<Category>-FMX.dproj`.

| Removed demo | Current locations for its examples |
| --- | --- |
| `Basic-01` | Actions: buttons, swap, theme controller; Display: cards; Feedback: alerts; Input: field set; Navigation: breadcrumbs, links, pagination, steps, dock; Layout: indicator, stack, title bar panel |
| `Basic-02` | Actions: square/circle buttons, dropdown menu, FAB, Loading; Display: accordion; Feedback: toast, Loading; Input: rating, range |
| `Basic-03` | Display: badges and SVG images; Actions: badge buttons |
| `Basic-04` | Display: list, stat, chat bubble, countdown; Feedback: progress and radial progress; Navigation: drawer |
| `Basic-05` | Display: tables, SVG image, animated SVG, status, label; Input: select; Layout: panel |
| `Edits-01` | Navigation: menus; Input: text input/area, calendar, date picker, toggle, select, radio; Feedback: ToolTip |
| `Charts-01` | Display: Chart, with nested Line, Column, Bar, Pie, Donut and Radial tabs |

Update build scripts, IDE shortcuts and automation that reference the removed
project paths. The main `DaisyUIGroup.groupproj` contains three packages and
twenty applications; `Demos\DaisyPaletteDemos.groupproj` contains only the twenty
applications. Both use flat per-project targets, not nested project groups.
No component API or streamed form-property changes are required by this demo move.

The [screenshot gallery](Screenshots.md) contains one set of current VCL demo
captures, organized by category, component and nested example tab. The FMX demos
have the same appearance, so duplicate FMX screenshots are omitted.
It also shows open drawers, toast messages, tooltip bubbles, and Dark/RTL views.
Animations are still frames; run the corresponding tabs to see them in motion.

### Breaking changes: shared unit names

The shared units now use dotted names consistently:

| Previous name | Replacement in `Source\Common` |
| --- | --- |
| `Daisy.ThemeController` / `Daisy.ThemeController.pas` | `Daisy.Theme.Controller` / `Daisy.Theme.Controller.pas` |
| `Daisy.SVGAnim` / `Daisy.SVGAnim.pas` (earlier working copies) | `Daisy.SVG.Animated` / `Daisy.SVG.Animated.pas` |

Update application `uses` clauses, package `contains` entries and `.dproj`
references. These are source-breaking renames: the old unit names are not aliases.
`TDaisyThemeController` and `TDaisyFmxThemeController`, their streamed properties,
and the framework-specific `Daisy.VCL.ThemeController` and
`Daisy.FMX.ThemeController` unit names are unchanged.

Save all projects, clean stale DCU/DCP/BPL outputs, rebuild `DaisyCommonpkg`, then
rebuild/reinstall the VCL and/or FMX packages and rebuild dependent applications.
Restart the IDE when necessary to unload an older installed package. A demo built
with runtime packages uses the installed package code, not just its rebuilt EXE.

### Drawers and hints

Drawers belong on the **Navigation** palette pages, rather than Layout. This
palette move does not change existing form files. VCL drawers now coordinate
parent/child repainting with their alpha overlay and animate first and repeated
openings instead of exposing intermediate redraws or snapping open.

Daisy controls render their existing `Hint` / `ShowHint` properties as themed
tooltips; do not add a separate tooltip component. `HintSVG` can contain static or
supported SMIL-animated SVG, with text or on its own. FMX tooltips stay inside the
form and have no hover timeout; non-form FMX drawer parents need
`ClipChildren = True`. See [Tooltips](#tooltips) and
[TDaisyDrawer, TDaisyFmxDrawer](#tdaisydrawer-tdaisyfmxdrawer) for the full API.

The drawer repaint/animation regressions can be run with
`.\Tests\RunTests.ps1 -Test DrawerTest`. The existing default IME test invocation
is unchanged.

## Tips

- Put a `TDaisyFormStyler` on every form so theme changes reach all controls.
- Use `TDaisyThemeController` to let users flip between a light and a dark theme.
- Use `Align` and `Anchors` for layout. Never create Daisy controls at run time just to lay out a form; place them at design time so they can be moved and resized.
- Edit `Source\Common` and `TDaisyControl` to change behavior shared by both sets.
