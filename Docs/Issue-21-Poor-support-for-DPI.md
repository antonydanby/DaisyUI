# Issue #21 – Poor support for D.P.I.

## Summary

Text, edges and lines in the DaisyUI VCL demo applications looked blurry on
high-DPI displays (reported at 4K / 150 %, reproduced at 2K / 125 %), in every
theme. Two separate things were found:

1. **Blur (the main cause):** the demo applications were not declared as
   DPI-aware, so Windows enlarged their windows as a bitmap. **Fixed.**
2. **Faint text in the Wireframe theme:** some soft, outline, dash and ghost
   styles used a very pale colour for their text. **Fixed.**

## 1. Why the demos were blurry

Windows treats any application whose manifest does not declare DPI awareness as
*DPI-unaware*. At 100 % scaling nothing changes. At 125 %, 150 % or more, Windows
renders the whole window at 96 DPI and then stretches the finished bitmap to the
screen size. Every glyph and edge is resampled, which is the soft, blurred look
reported. DevExpress looked sharp because DevExpress applications are normally
built with DPI awareness enabled.

None of the demo projects set *Project Options ▸ Application ▸ Manifest ▸
DPI awareness*, so the built executables contained no `dpiAware` entry.

Because the process was unaware, the controls were also told the DPI was 96
(`CurrentPPI = 96`), so their own scaling code never had anything to scale.

### What was ruled out

The DaisyUI VCL controls themselves are not the cause. They keep no cached
bitmaps; sizes, fonts, radii and borders are all computed at paint time from the
control's `CurrentPPI`, and text is drawn with the DPI-scaled font height. Once
the process is DPI-aware, text is re-rendered natively at the real pixel size
instead of being stretched.

### The fix

`<AppDPIAwarenessMode>PerMonitorV2</AppDPIAwarenessMode>` was added to every VCL
demo project (and the IME test project). The built executables now carry
`dpiAware = true/pm` and `dpiAwareness = PerMonitorV2` in their manifest.

**For your own applications:** open *Project ▸ Options ▸ Application ▸ Manifest*
and set *DPI Awareness* to **Per Monitor V2**. Also keep `Scaled = True` on
your forms so Delphi scales the layout when the monitor DPI changes.

## 2. Low contrast in the Wireframe theme

In Wireframe the Primary, Secondary, Accent and Neutral colours are all
`#D4D4D4`. The soft, outline, dash and ghost styles use the variant colour as
text colour, giving roughly 1.5 : 1 contrast on a white background – hard to read
at any DPI, and easy to mistake for blur.

A helper, `DaisyLegibleText`, now keeps the text colour unchanged when it already
has at least 2 : 1 contrast against its background, and otherwise falls back to
the theme's alert text colour (targeting 4.5 : 1). It is applied to buttons
and badges in those styles. Other bundled themes with very pale tint colours
may see a slight darkening of their text in these styles.

## Tests

`Tests\DpiTest.dpr` (run with `Tests\RunDpiTests.ps1`, Win32 and Win64) checks:

- every `Demos\*-VCL.dproj` declares PerMonitorV2;
- a `TDaisyButton` scaled to 120, 144 and 192 PPI grows in width, height and
  caption glyph height in proportion, showing text is re-rendered, not stretched;
- Wireframe text contrast is at least 2 : 1 for all variants and styles.

## Limitations

The development machine used has a single 100 % monitor, so the following were
**not** verified visually: rendering at 125 % / 150 % / 4K, and moving a window
between monitors of different scaling. The cause is confirmed from the missing
manifest entry and from the code, but please confirm on a real high-DPI display.
Edge softness from anti-aliasing at fractional scale factors (e.g. 150 %) is
expected to remain slightly smoother than GDI text, but not blurred.
