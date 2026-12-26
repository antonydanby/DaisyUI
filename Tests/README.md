# Tests

## Enhanced Select

```powershell
.\Tests\RunSelectTests.ps1
```

Loads the existing Input VCL/FMX demos on Win32/Win64 and checks their persisted
emoji-only, SVG-only and SVG-with-caption examples. Checks actual coloured
pixels in both selected fields and popups under Light/Dark and LTR/RTL,
keyboard commit/cancel, mouse selection, scrolling, optional/mismatched
captions, item edits/removal, collection copying and form streaming. Existing
text selection and Pastel FMX popup highlight geometry are also checked. The
persisted Toggle tab is checked for action-caption overlap.
Captures are saved under `Tests\Output\Select`.

## Join and ScrollBox

```powershell
.\Tests\RunContainerTests.ps1
```

Runs Win32/Win64 VCL/FMX checks for joined corners and borders, responsive
orientation roundtrips, selection and preserved click handlers, RTL and member
removal. ScrollBox checks cover child parenting/streaming, automatic bounds,
clamping and notifications, wheel/Shift-wheel, keyboard navigation, thumb
dragging, VCL focus scrolling, hidden/removed content and aligned-child resizing.
Also loads all six component demos and checks their saved tab orders, including
nested page controls. New sheets default to Base-200; alternate surfaces and
form backgrounds survive streaming. Exercises immediate `TabOrder` property edits in runtime
and design mode, header hit testing, sibling renumbering, reparenting, arbitrary
saved object order, and streaming after page-index/Z-order changes.
The Layout/Display cases exercise their saved controls and actions, check
alphabetical tab order, and capture Light and Dark/RTL examples under
`Tests\Output\Containers`. Display also checks the Card tab's Base-200 fixture,
Base-100 neutral cards and primary card surfaces. Feedback checks the Progress and Radial Progress Add and Reset buttons,
including synchronized values and wrapping at maximum.
Use `-Platforms Win32` for a shorter run.

Use `.\Tests\RunContainerTests.ps1 -BackdropOnly` for focused Layout VCL/FMX
backdrop and boundary regressions: rendered form and page Base-200/Base-100 colours,
preserved primary fill, `StyleForm` gating, independent form/page opt-outs and
restoration. These use the saved Layout examples and independently recorded
Corporate daisyUI 5.8.3 colours.
Also checks the eleven Indicator content panels, themed-caption startup/toggle
roundtrips, per-form canvas selection and standalone/replacement title-bar
surfaces. Native caption colour checks explicitly skip Windows versions before 11.
The same focused run checks neutral Join boundaries in
Light/Corporate/Dark/Cupcake/Dracula/Pastel/Wireframe/CMYK/Winter/Nord/Silk/Bumblebee/Halloween/Garden/Forest/Lofi, mouse-click and single keyboard-focus borders, bordered Indicator content,
and preserved responsive layout, selection and search events.
Dark vertical Join checks also require visibly lighter hover and pressed fills,
restoration on mouse leave, unchanged adjacent buttons and preserved Corporate
interaction colours. Light checks use independently recorded daisyUI 5.8.3
base swatches, check the form, page and caption surfaces, preserve the stronger
neutral button boundary and verify distinct hover and pressed states.
Cupcake checks independently recorded daisyUI 5.8.3 base swatches, Indicator
content and single-pixel boundary, contrast-adapted neutral button borders and
interaction states, without changing the other themes' approved boundaries.
Dracula checks independently recorded daisyUI 5.8.3 base and content swatches,
Indicator and Join boundaries, and dark hover and pressed states.
Pastel checks its independently recorded base swatches and original neutral Join
boundary while preserving its two-pixel width and focus treatment.
Wireframe checks its independently recorded base swatches and strengthened
one-pixel Join and Indicator boundaries, while preserving Base-100 content.
CMYK checks its independently recorded base swatches and strengthened
one-pixel Join boundaries without changing Indicator surfaces.
Winter checks its independently recorded base swatches and strengthened
one-pixel Join and Indicator boundaries, while preserving Base-100 content.
Nord checks the same boundaries and its independently recorded base swatches.
Silk checks its base swatches and strengthened two-pixel Join and Indicator boundaries.
Silk's dark Join buttons also check visible hover and selection states.
Lofi checks its base swatches, one-pixel Join and Indicator boundaries, and distinct dark-button hover and selection states.
Bumblebee checks its base swatches and strengthened one-pixel Join and Indicator boundaries.
Halloween checks its reference base swatches and existing dark Layout boundaries and interactions.
Garden checks its reference base swatches and existing Layout boundaries and interactions.
Forest checks its reference base swatches and existing dark Layout boundaries and interactions.

## Main-menu appearance

```powershell
.\Tests\RunAppearanceTests.ps1
```

Runs Win32/Win64 VCL/FMX Navigation regressions against the existing persisted
forms. Checks painted Base-100/200/300 menu backgrounds and top-level border
toggling across the bundled themes. Also checks streaming, demo controls,
opening popups and preservation of cascading borders.

`NavigationBackgroundTest.dpr` checks Dock, Menu, MainMenu and Pagination
backgrounds, rendered menu and pagination borders, selected buttons and streaming.
Compile with `Source\Common` and the appropriate framework source directory on
the unit search path; define `NAVIGATION_FMX` for FMX.

## Surface backgrounds and borders

`SurfaceBackgroundTest.dpr` checks selected backgrounds, painted borders,
streaming and legacy property aliases for Dock, PageControl, TabSheet, Panel,
Card, Chart, Countdown, List, ScrollBox and FieldSet, and the default, styler swap rule and streaming of Background on\r\nthe form controls (Select, TextInput, TextArea, DatePicker, CheckBox, Radio, Toggle, ThemeController). Compile with `Source\Common` and the
appropriate framework source directory; define `SURFACE_FMX` for FMX.

## Schedule demo scrolling

`ScheduleScrollTest.dpr` loads the Schedule demo, adds and removes saved sessions,
and checks scroll extents and position clamping. Compile with `Source\Common`, the
appropriate framework source directory and `Demos\FeatureDemo-Schedule` on the
unit search path; define `SCHEDULE_FMX` for FMX.

## Calendar backgrounds

`CalendarBackgroundTest.dpr` checks selected theme surfaces, day and arrow hover,
selected dates, property visibility and streaming in VCL and FMX. Compile with
`Source\Common` and the appropriate framework source directory on the unit search
path; define `CALENDAR_FMX` for FMX.

## CaptionLayoutTest

Renders actual VCL/FMX controls and compares caption pixel bounds for wrapping,
left/centre/right alignment, explicit line breaks, resizing, SVG placement,
RTL and component streaming. Exercises badge/dropdown/loading/animation buttons
and check box, radio, toggle and external theme-controller captions. Checks
single-border keyboard focus for option controls, coloured buttons and pagination,
neutral radio selection and range thumb contrast across bundled themes, and
the default Dark badge's visible single border. Alert checks cover soft,
outline, dashed and ghost text contrast across themes and variants, rendered warning
text on selected backgrounds, streaming, and preserved solid variant colours. Define `ALERT_ONLY`
to run only the alert checks. Button checks also cover linked actions, explicit `OnClick` handlers,
Pastel button caption and boundary contrast, light soft fills and unchanged
disabled colours, and the Pastel dropdown selection highlight shape.
Standalone Pastel loading checks cover visible variant tints and rendered bars.
FMX dropdown checks cover repeated clicks, outside dismissal, keyboard and item
selection, resizing, and cleanup.

```powershell
.\Tests\RunCaptionLayoutTests.ps1
```

Both Win32 and Win64 run by default.

## UseCaseDemoTest

Loads the persisted Dashboard, Login, Application and Schedule forms from
`Demos\FeatureDemo-*` in VCL and FMX. Exercises theme selection, title-bar switching, RTL roundtrips, order and
ticket actions, login validation, sidebar navigation, project creation, local
replies, event dates, session bookmarks and scrolling a fully saved schedule.
Checks actual painted SVG pixels and navigation for every collapsed sidebar
icon after first/repeated collapse, animation reversal, resizing, minimise/restore,
Light/Dark and LTR/RTL changes. A separate resize-notification suppression case
ensures icon placement, hit testing and hints use the current menu width rather
than stale row bounds. Blank-icon failures save `CollapsedMenu.bmp` beside the
test executable.
No external service is contacted.

On Windows 11, also checks the actual rendered caption colour at first show
after draining startup callbacks, across every theme, and after toggling the
title bar under Light and Cupcake, along with Base-200 form backgrounds and
loaded form/tab settings. Caption strips are saved as `*-caption.bmp`
beside each executable under `Tests\Output\UseCaseDemos`; older Windows versions
explicitly skip these colour checks.

```powershell
.\Tests\RunUseCaseDemoTests.ps1
```

Both Win32 and Win64 run by default. Use `-Platforms Win32` for a shorter run.

## DpiTest

VCL checks for Windows display scaling (issue 21). Confirms every VCL demo project declares
`PerMonitorV2` DPI awareness (without it Windows bitmap-stretches the window at 125%+ and
all text and edges go soft), that a `TDaisyButton` re-lays out and re-renders its caption at
120, 144 and 192 DPI instead of stretching, and that Wireframe's soft/outline/dash/ghost
text keeps at least 2:1 contrast, and that the controls on a TDaisyHero stay in its text column at 96, 120, 144 and 192 DPI. The scaling check drives `ScaleForPPI` with the form's
`Scaled` off, so it does not need a high-DPI monitor, but it cannot replace a visual check
on one.

```powershell
.\Tests\RunDpiTests.ps1
```

Both Win32 and Win64 run by default.

## FMX Hero capture

`RunScreenshots` only captures the VCL demos. `RunHeroFmxCapture.ps1` builds `CaptureHeroFMX.dpr` and saves a screenshot of the FMX Demo-Layout Hero tab to `Tests\Output\Screenshots\Demo-Layout\Hero-FMX-Light.png` so the FMX hero can be checked by eye. Run it on a desktop session at 100% scaling.

```powershell
.\Tests\RunHeroFmxCapture.ps1
```

## ImeTest

Console test for the VCL text editors (`TDaisyTextInput`, `TDaisyTextArea`). It feeds the controls the data a real IME would send (composing, replacing, committing and cancelling Korean, Japanese and Arabic text) in LTR and RTL, and checks plain typing still works.

Run from the repo root:

```powershell
.\Tests\RunTests.ps1
```

Or open `Tests\ImeTest.dproj` in the IDE and build it (Win32). Both write to `Tests\Output`.

The exit code is the number of failed checks. Screenshots of the composition rendering are written to `Tests\Output` (git-ignored).

It simulates composition by calling the editors' protected methods and sending IME messages without an IME context. It cannot exercise a real IME, such as the candidate window position, so a manual check with a real Korean IME is still worthwhile.

## DrawerTest

VCL drawer regression test for screen erases during scrim animation, transparent
cutout hit testing, overlay resizing and dismissal, cold/repeated slides, reversal,
frame geometry, icon-rail endpoints and parent-composition lifecycle. It opens a
temporary test window and reports animation frame counts and elapsed times; frame
cadence depends on machine load.

```powershell
.\Tests\RunTests.ps1 -Test DrawerTest
```

Visual smoothness should also be checked in the Demo-Navigation VCL Drawer tab.

## NavigationDemoTest

Loads the persisted Navigation demo form and checks that the pinned example fits
inside its tab, follows window resizing, pins at 900 pixels, unpins below that
threshold, opens and dismisses as an overlay, and reserves page space again when
repinned.

```powershell
.\Tests\RunTests.ps1 -Test NavigationDemoTest
```

The same harness can be compiled from `Tests` with `NAVIGATION_FMX` defined and `Source\Common` /
`Source\FMX` on the unit search path to exercise the FMX demo.

## AnimatedSVGTest

Checks the supplied clock's two rotation rates and every intermediate shuffle
step over three blocks cycles, including frozen-value precedence, long seeks and
rewinding. Also covers unresolved syncbases, zero-offset begin cycles, repeat/end
offset timing, static transforms and monochrome alpha preservation.

```powershell
.\Tests\RunTests.ps1 -Test AnimatedSVGTest
```

The SVG fixtures are in `Tests\Fixtures`. The Basic-05 SVG tabs contain persisted
copies of both examples, with controls for pausing/resuming and restarting.

## TableColumnTest

Checks checkbox headings versus `UseCaption`, rendered caption text, unchanged row
checkboxes, select-all/caption mouse behaviour, collection assignment and component
streaming. No demo form changes are required.

```powershell
.\Tests\RunTests.ps1 -Test TableColumnTest
```

The same harness can be compiled with `TABLE_FMX` defined and `Source\Common` /
`Source\FMX` on the unit search path to exercise `TDaisyFmxTable`.

## Gallery screenshots

```powershell
.\Tests\RunScreenshots.ps1 [-Demos Demo-Actions] [-SkipBackground]
```

Builds `CaptureScreenshots.dpr` for each demo, drives the form (themes, nested tabs, RTL) from the image list in `Screenshots.md`, and copies the window from the screen into `Screenshots\`. It also writes the `Background-*` set (dbBase100/200/300 for four themes). Keep the desktop unlocked and the demo window uncovered while it runs. Images that need a manual state (open toasts, tooltips and the open drawer) are skipped and keep their existing file.
