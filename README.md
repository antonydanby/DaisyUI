# Daisy UI for Delphi

A set of **VCL** and **FireMonkey (FMX)** components for Delphi (RAD Studio 11 and later) that bring the look, feel and behavior of [daisyUI](https://daisyui.com) to native Windows applications.

## Credit and disclaimer

All of the visual design ideas come from **[daisyUI](https://daisyui.com)**, the component plugin for Tailwind CSS. Full credit goes to the daisyUI authors and contributors.

These components are **not an exact copy** of daisyUI. They are *inspired by* it: they aim to look and behave similarly, but pixel perfection is not a goal, some components are named differently, and not every daisyUI component has been implemented.

## Thanks to users
- A massive thanks to Samer Assil for helping with Arabic RTL code. This has now been merged in main.
- Thanks also go's to Kenneth Rundt for helping out with menu testing

## ☕ Supporting my work

Building these projects unfortunately isn't free.

AI-assisted development can consume a significant number of tokens. 

Developing the **DaisyUI component set cost me around $180 in AI tokens as of 21/12/2026**.

<a href="https://ko-fi.com/antonydanby">
  <img
    src="https://storage.ko-fi.com/cdn/brandasset/v2/support_me_on_kofi_blue.png"
    alt="Support me on Ko-fi"
    width="200"
  >
</a>

## Two identical sets

There is a VCL set and an FMX set, and **they are identical to each other** in appearance, properties and behavior.

| Set | Class prefix | Package |
| --- | --- | --- |
| VCL | `TDaisy...` | `DaisyVCLpkg` |
| FMX | `TDaisyFmx...` | `DaisyFMXpkg` |

The palette pages follow the component groups on [daisyui.com](https://daisyui.com/components/). VCL uses **DaisyUI - Actions**, **DaisyUI - Display**, **DaisyUI - Feedback**, **DaisyUI - Input**, **DaisyUI - Navigation** and **DaisyUI - Layout**. FMX uses the same six groups as **DaisyUI FMX - Actions**, **DaisyUI FMX - Display** and so on.

- Every VCL component descends from `TDaisyControl`; every FMX component descends from `TDaisyFmxControl`. These hold everything common: theme, variant, style, size, corner radius, shadow and padding.
- VCL and FMX components share the same palette icon.
- Tooltips are not a separate component. Every control shows a daisyUI tooltip through its `Hint` and `ShowHint` properties, with `HintPlacement`, `HintAlign`, `HintVariant`, `HintOpen` and `HintSVG` (static or animated SVG). Emoji work in the text. See [Manual.md](Manual.md#tooltips).
- Shared, framework independent logic lives in `Source\Common` (`DaisyCommonpkg`). The design-time menu designer shared by the VCL and FMX menus lives in `Source\Design`, compiled into the same package, so `DaisyCommonpkg` requires `vcl` and `designide`.
- Drawing is anti-aliased (GDI+ / Direct2D for VCL, native canvas for FMX).

## Themes, variants, styles and sizes

- **Themes (26):** light, dark, cupcake, dracula, corporate, pastel, wireframe, cmyk, winter, dim, nord, silk, bumblebee, emerald, halloween, garden, forest, lofi, fantasy, autumn, professional, grass green, enterprise, minimal, soft grey, plus *inherit*.
- **Lighter or darker themes:** set `Background` (`dbBase100`, `dbBase200` or `dbBase300`) on the form styler to get a lighter or darker version of any theme. Containers, tab sheets, accordions and drawers also have their own `Background`. See the [manual](Manual.md#lighter-and-darker-themes-with-background).
- **Variants:** default, neutral, primary, secondary, accent, info, success, warning, error.
- **Styles:** solid, outline, dash, soft, ghost.
- **Sizes:** XS, SM, MD, LG, XL.

## Components

Listed alphabetically. See [Manual.md](Manual.md) for full detail.

- **TDaisyAccordion, TDaisyFmxAccordion:** collapsible panels, optionally joined, with single or multiple panels open at once.
- **TDaisyAlert, TDaisyFmxAlert:** a message banner with an icon, coloured by variant.
- **TDaisyAnimationButton, TDaisyFmxAnimationButton:** a loading button that plays a short busy animation when clicked.
- **TDaisyBadge, TDaisyFmxBadge:** a small pill label for counts, tags and status text, with optional icon.
- **TDaisyBadgeButton, TDaisyFmxBadgeButton:** a button with a badge attached to its corner.
- **TDaisyBreadcrumbs, TDaisyFmxBreadcrumbs:** a navigation trail of items with optional icons, chevron or slash separators, and mouse-wheel scrolling when it is too wide.
- **TDaisyButton, TDaisyFmxButton:** the standard button, with variants, styles, sizes, an optional SVG icon, an optional animated Aura, opt-in `WordWrap` and `CaptionAlignment` (left/centre/right). Badge, dropdown and loading/animation button captions support the same layout options. Check box, radio, toggle and external theme-controller captions also wrap when given fixed bounds (`AutoFit = False`).
- **TDaisyCalendar, TDaisyFmxCalendar:** a month calendar with single date or date range selection.
- **TDaisyCard, TDaisyFmxCard:** a titled container with body text, a soft shadow and an optional animated Aura.
- **TDaisyChart, TDaisyFmxChart:** line, area, column, bar, pie, donut and radial charts in the style of Flowbite (ApexCharts), driven by `ChartType`, `Series`, `Labels` and `DataLabels`, with `ChartWidth` and `ChartHeight`.
- **TDaisyChatBubble, TDaisyFmxChatBubble:** a chat message bubble with avatar, header and footer.
- **TDaisyCheckBox, TDaisyFmxCheckBox:** a check box with checked and indeterminate states.
- **TDaisyCircleButton, TDaisyFmxCircleButton:** a round icon-only button.
- **TDaisyCountdown, TDaisyFmxCountdown:** a segmented countdown display with animated digits.
- **TDaisyDatePicker, TDaisyFmxDatePicker:** a text input that drops down a calendar and writes the chosen date back into the text.
- **TDaisyDivider, TDaisyFmxDivider:** a line with optional text that separates content, horizontally or vertically, with the text at the start, centre or end and an optional variant colour.
- **TDaisyDock, TDaisyFmxDock:** a bottom navigation bar of icon buttons with labels. It can also dock left, right or top. `Spacing` spaces its items evenly or normally (packed with an `IconSpacing` gap), and `DirectionFlow` makes them flow top to bottom, bottom to top, left to right or right to left. A left or right dock shows a `<` / `>` button (`ShowExpandCollapse`) that steps `VisibleState` between `vsExpanded` (the `SizeKind` width), `vsCollapsed` (a narrow strip of icons without labels) and `vsFullyCollapsed` (a 16 px strip with only the expand button). `VisibleBorder` shows or hides the dock's border.
- **TDaisyDrawer, TDaisyFmxDrawer:** on the **Navigation** palette page. A side panel that slides in over the page and dims it (the daisyUI drawer), from the start or end side. It can also sit inline beside the page, shrink to an icon rail (`RailWidth`) or pin open when its parent is wide enough (`PinWidth`). The VCL drawer composites the page and its children with the fading overlay to avoid repaint flashes during animation.
- **TDaisyDropdownMenu, TDaisyFmxDropdownMenu:** a button that opens a popup list of items.
- **TDaisyFieldSet, TDaisyFmxFieldSet:** a grouping container with a legend and description.
- **TDaisyFloatingActionButton, TDaisyFmxFloatingActionButton:** a round button that expands into a set of action buttons.
- **TDaisyFormStyler, TDaisyFmxFormStyler:** non-visual component that applies a theme to a whole form.
- **TDaisyHero, TDaisyFmxHero:** a large banner with a title, text, an optional left or right figure, a background picture with a neutral overlay, and controls laid out below the text.
- **TDaisyIndicator, TDaisyFmxIndicator:** attaches a badge, status dot or button to the corner of another control.
- **TDaisyJoin, TDaisyFmxJoin:** a Layout container joining buttons, inputs and selects with shared inner borders and rounded outer corners. Supports horizontal, vertical, responsive and single-select groups.
- **TDaisyLabel, TDaisyFmxLabel:** a themed text label.
- **TDaisyLink, TDaisyFmxLink:** a text link coloured by variant, underlined always or only on hover, with an optional URL.
- **TDaisyList, TDaisyFmxList:** a list of rows with title, subtitle and actions.
- **TDaisyLoadingButton, TDaisyFmxLoadingButton:** a button that can show a spinner while work is in progress.
- **TDaisyLoading, TDaisyFmxLoading:** a standalone loading animation: spinner, ring, dots, bars, ball or infinity.
- **TDaisyMainMenu, TDaisyFmxMainMenu:** a themed horizontal main menu bar. `Background` selects Standard (`mbStandard`, base-200), Theme (`mbTheme`, base-100), or Parent (`mbParent`, the actual parent fill). `Border` controls only the top-level outline; popup/submenu borders remain.
- **TDaisyMenu, TDaisyFmxMenu:** a vertical or horizontal menu with icons and nested items.
- **TDaisyPageControl, TDaisyFmxPageControl:** a tabbed container.
- **TDaisyPagination, TDaisyFmxPagination:** page buttons with previous/next, collapsed ranges and a highlighted current page, joined or separate.
- **TDaisyPanel, TDaisyFmxPanel:** a plain themed container panel.
- **TDaisyPopupMenu, TDaisyFmxPopupMenu:** a themed context menu.
- **TDaisyProgress, TDaisyFmxProgress:** a horizontal progress bar, determinate or indeterminate.
- **TDaisyRadialProgress, TDaisyFmxRadialProgress:** a circular progress indicator.
- **TDaisyRadio, TDaisyFmxRadio:** a radio button, exclusive within its parent and `GroupIndex`.
- **TDaisyRange, TDaisyFmxRange:** a slider with optional ticks and labels.
- **TDaisyRating, TDaisyFmxRating:** a star or heart rating control.
- **TDaisyScrollBox, TDaisyFmxScrollBox:** a Display container with themed scrollbars, automatic content extents, both-axis scrolling and `ScrollInView`. Implements the themed scrollbox requested in #15.
- **TDaisySelect, TDaisyFmxSelect:** a drop-down selection box with text, colour emoji and SVG image choices, including image-only lists.
- **TDaisySquareButton, TDaisyFmxSquareButton:** a square icon-only button.
- **TDaisyStack, TDaisyFmxStack:** layers child controls like a deck; click to bring the next one forward.
- **TDaisyStat, TDaisyFmxStat:** a statistics panel showing titles, values and descriptions.
- **TDaisyStatus, TDaisyFmxStatus:** a small status dot, optionally animated.
- **TDaisySteps, TDaisyFmxSteps:** a process indicator with numbered or icon steps, horizontal or vertical, switching to vertical when too narrow.
- **TDaisyAnimatedSVG, TDaisyFmxAnimatedSVG:** derived SVG image controls that play SMIL animation, including chained `id.begin` / `id.end` timings. `Active` pauses/resumes; `Restart` rewinds. Available on the Display palette pages, with clock and shuffling-block examples on Demo-Display's Animated SVG tab.
- **TDaisySVGImage, TDaisyFmxSVGImage:** displays a static SVG image.
- **TDaisySwap, TDaisyFmxSwap:** toggles between two (or three) states with a fade, rotate or flip effect.
- **TDaisyTable, TDaisyFmxTable:** a data table with header, footer, zebra rows and hover.
- **TDaisyTabSheet, TDaisyFmxTabSheet:** a page of a `TDaisyPageControl`.
- **TDaisyTextArea, TDaisyFmxTextArea:** a multi-line text input.
- **TDaisyTextInput, TDaisyFmxTextInput:** a single-line text input with label, legend and icons.
- **TDaisyThemeController, TDaisyFmxThemeController:** a toggle that switches a form between two themes.
- **TDaisyTitleBarPanel, TDaisyFmxTitleBarPanel:** (not in daisyUI, Layout page) a themed title bar that hosts other controls. VCL: a `TTitleBarPanel` that follows the Daisy theme through the form's `CustomTitleBar` and the form styler's `ThemedTitleBar`. FMX: draws the caption and window buttons itself, drags the window and replaces the native title bar (`HideNativeTitleBar`).
- **TDaisyToast, TDaisyFmxToast:** transient popup messages stacked in a corner of the parent.
- **TDaisyToggle, TDaisyFmxToggle:** an on/off switch.

## Source layout

| Path | Purpose |
| --- | --- |
| `Source\Common` | Framework independent logic: themes, colours, items, calendars, ranges, SVG and more |
| `Source\VCL` | VCL components and `Daisy.VCL.Reg.pas` registration |
| `Source\FMX` | FMX components and `Daisy.FMX.Reg.pas` registration |
| `Icons` | Component palette icons (shared by VCL and FMX) and the script that generates them |
| `Demos` | Six palette-category and four practical-use-case folders, each with VCL and FMX applications |
| `Demos\DaisyPaletteDemos.groupproj` | Demo-only group containing all twenty applications |
| `Tests` | IME tests (`Tests\RunTests.ps1`) and drawer repaint/animation regressions (`Tests\RunTests.ps1 -Test DrawerTest`) |
| `DaisyCommonpkg`, `DaisyVCLpkg`, `DaisyFMXpkg` | Runtime/design-time packages |
| `DaisyUIGroup.groupproj` | Main group containing the three packages and twenty demo applications |

## Getting started

1. Open `DaisyUIGroup.groupproj` in RAD Studio.
2. Build `DaisyCommonpkg`, then install `DaisyVCLpkg` and/or `DaisyFMXpkg`.
3. Add `Source\Common`, `Source\VCL` and/or `Source\FMX` to your library path.
4. Drop components from the **DaisyUI - ...** (VCL) or **DaisyUI FMX - ...** (FMX) palette pages (Actions, Display, Feedback, Input, Navigation, Layout) onto a form.
5. To run a demo, activate its `Demo-<Category>-VCL/FMX` (palette) or `FeatureDemo-<Name>-VCL/FMX` (feature) application in the Project Manager and press F9. A package project cannot run without a host application.

## Upgrading: breaking unit renames

The shared units have been renamed for consistent dotted names:

| Old unit/file | New unit/file |
| --- | --- |
| `Daisy.ThemeController.pas` | `Daisy.Theme.Controller.pas` |
| `Daisy.SVGAnim.pas` (earlier working copies) | `Daisy.SVG.Animated.pas` |

**Breaking change:** update your `uses` clauses, package `contains` entries and project file references to the new names in `Source\Common`. No compatibility units are supplied. The component class names and streamed form properties are unchanged; the framework units `Daisy.VCL.ThemeController` and `Daisy.FMX.ThemeController` keep their names.

Clean stale build outputs, rebuild `DaisyCommonpkg` first, then rebuild/reinstall `DaisyVCLpkg` and/or `DaisyFMXpkg`, and rebuild applications that use them. Restart RAD Studio if it still has an older package loaded. When a demo uses runtime packages, rebuilding only its executable will not update the installed component code.

The new drawers are registered under **Navigation**, not Layout. Existing forms do not need to be recreated. See the [manual's migration notes](Manual.md#upgrading-and-migration) for tooltip and SVG details.

## Demos

Each demo exists as a VCL and an FMX application with identical content.

The main **`DaisyUIGroup.groupproj`** includes all twenty demo projects.
Use **`Demos\DaisyPaletteDemos.groupproj`** to open just the six palette-category
and four practical-use-case demo pairs. Palette projects use `Demo-<Category>-VCL.dproj`
and `Demo-<Category>-FMX.dproj`; feature projects use `FeatureDemo-<Name>-VCL.dproj`
and `FeatureDemo-<Name>-FMX.dproj` in matching folders. Activate an application project before pressing F9.

| Folder under `Demos` | Component tabs |
| --- | --- |
| [`Demo-Actions`](Demos/Demo-Actions) | Button (with an Aura tab), square/circle/badge buttons, dropdown menu, floating action button, loading and animation buttons, swap, theme controller |
| [`Demo-Display`](Demos/Demo-Display) | Accordion, animated SVG, badge, card, chart, chat bubble, countdown, label, list, scrollbox, stat, status, SVG image, table |
| [`Demo-Feedback`](Demos/Demo-Feedback) | Alert, loading indicators and buttons, progress, radial progress, toast; also tooltip examples |
| [`Demo-Input`](Demos/Demo-Input) | Calendar, check box, date picker, field set, radio, range, rating, select, text area, text input, toggle |
| [`Demo-Navigation`](Demos/Demo-Navigation) | Breadcrumbs, dock, drawer, link, main menu, menu, page control, pagination, popup menu, steps, tab sheet |
| [`Demo-Layout`](Demos/Demo-Layout) | Divider, form styler, hero, indicator, join, panel, stack, title bar panel |

The palette demos reuse the previous demos' examples. Larger example sets have
nested tabs; the **Loading** tabs combine indicators, loading buttons and animation buttons.

**Demo-Navigation > Main menu** has a background selector, a top-level border
switch and a borderless menu on a custom-coloured parent. These examples are
stored in the existing VCL/FMX forms, including the nested popup items.

In **Demo-Actions**, open **Button > Wrapping and alignment** for side-by-side
left/centre/right captions, multiline buttons with SVG icons, badges, dropdowns
and loading indicators, and wrapped check box, radio, toggle and theme-controller
captions. All examples are designer-editable in both VCL and FMX. See the
[caption guide](Manual.md#tdaisybutton-tdaisyfmxbutton) and
[screenshot](Screenshots.md#button).

The additional demos compose controls into original native application layouts,
inspired by common daisyUI / Flowbite dashboard, login, shell and schedule patterns:

| Folder under `Demos` | Pages and interactions |
| --- | --- |
| [`FeatureDemo-Dashboard`](Demos/FeatureDemo-Dashboard) | Overview with reporting periods, statistics, area/donut charts and lists; Orders with approval; Service desk with ticket resolution |
| [`FeatureDemo-Login`](Demos/FeatureDemo-Login) | Sign in, Create account and Reset password; field validation, password visibility and navigation |
| [`FeatureDemo-Application`](Demos/FeatureDemo-Application) | Workspace, Projects and Team inbox; collapsible sidebar/icon rail, project creation, channels and local replies |
| [`FeatureDemo-Schedule`](Demos/FeatureDemo-Schedule) | Conference agenda, My schedule and Speakers; calendar/day selection, session bookmarks and saved-session progress |

These are local, in-memory examples: Login does not authenticate, store credentials
or send email; the other demos do not contact services or persist changes.
Schedule uses a fixed sample event on 1-3 December 2026.

All twenty applications use designer-persisted controls and tab sheets; event
handlers update properties and data collections, never create visual controls.
Every new demo header has a
`TDaisySelect` / `TDaisyFmxSelect` labelled **Theme** (`LabelMode = slmBefore`),
plus themed-title-bar, Light / Dark and Right to Left switches. The projects
source-link the library and support Win32/Win64 Debug/Release.

The old `Basic-01` through `Basic-05`, `Edits-01` and `Charts-01` projects have
been replaced by these category demos and removed. Update any scripts or
shortcuts that reference their old project paths. The
[migration table](Manual.md#replacing-the-old-demo-projects) shows where their
examples moved. Existing application component APIs are unaffected by this demo reorganization.

## Screenshots

See [Screenshots.md](Screenshots.md) for runtime captures of the ten current VCL demos, organized by component category and practical use case. The identical-looking FMX demos are represented by this single screenshot set. The gallery includes every new application page, nested component examples, open drawers, toast messages, tooltip bubbles, and Dark/RTL views. No legacy demo screenshots are used.

## Right-to-left (RTL) support

Every Daisy control has published `BiDiMode` and `ParentBiDiMode` properties, as on the standard controls. With `bdRightToLeft` (or `bdRightToLeftReadingOnly` for text only) a control mirrors its drawing, text alignment and reading order, hit-testing, popups and drop-downs, tables, menus and calendars. Directional icons (chevrons, arrows) flip; icons that are not directional (check marks, logos, emoji) stay upright.

- **VCL:** like the standard VCL, child positions are not moved automatically. Set `BiDiMode` on the form, then call `FlipChildren(True)` to mirror the layout.
- **FMX:** call `TDaisyControl.ApplyBiDiMode(Form, bdRightToLeft)`. It sets `BiDiMode` and flips the children.
- Popups (select, dropdown, menus, date picker) inherit `BiDiMode` from their owner.
- In your own controls, draw through the `TDaisyControl` helpers and use `FlipGlyphs` for directional glyphs.

The demos have a "Right-to-left" check box to try it. See [Screenshots.md](Screenshots.md).

## Input method (IME) support

The VCL `TDaisyTextInput` and `TDaisyTextArea` support input method editors such as Korean, Japanese and Chinese. The in-progress composition is drawn inline at the caret, with an underline, instead of in a separate IME window. The IME's composition and candidate windows are placed at the caret, and the final text is inserted once, when the composition is committed. Thanks to IksuLee for the report and the approach (issue #6).

## Notes

- Demos use components placed at design time; nothing is created on the fly.
- Components that are not visual in both frameworks, such as `TDaisyFormStyler`, are registered so each designer only offers its own version.
- Change shared behavior in `TDaisyControl` and the `Source\Common` units so both sets stay in step.

# License

This project is licensed under the MIT License - see the LICENSE file for details.
