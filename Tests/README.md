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
text selection is also checked. Captures are saved under `Tests\Output\Select`.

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
nested page controls. Exercises immediate `TabOrder` property edits in runtime
and design mode, header hit testing, sibling renumbering, reparenting, arbitrary
saved object order, and streaming after page-index/Z-order changes.
The Layout/Display cases exercise their saved controls and actions, check
alphabetical tab order, and capture Light and Dark/RTL examples under
`Tests\Output\Containers`. Use `-Platforms Win32` for a shorter run.

## Main-menu appearance

```powershell
.\Tests\RunAppearanceTests.ps1
```

Runs Win32/Win64 VCL/FMX Navigation regressions against the existing persisted
forms. Checks painted Standard/Theme/Parent menu backgrounds, custom-parent
changes and top-level border toggling across the bundled themes. Also checks
streaming, demo controls, opening popups and preservation of cascading borders.

## CaptionLayoutTest

Renders actual VCL/FMX controls and compares caption pixel bounds for wrapping,
left/centre/right alignment, explicit line breaks, resizing, SVG placement,
RTL and component streaming. Exercises badge/dropdown/loading/animation buttons
and check box, radio, toggle and external theme-controller captions.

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
title bar under Light and Cupcake. Caption strips are saved as `*-caption.bmp`
beside each executable under `Tests\Output\UseCaseDemos`; older Windows versions
explicitly skip these colour checks.

```powershell
.\Tests\RunUseCaseDemoTests.ps1
```

Both Win32 and Win64 run by default. Use `-Platforms Win32` for a shorter run.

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
