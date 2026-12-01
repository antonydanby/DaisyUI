# Tests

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

Visual smoothness should also be checked in the Basic-04 VCL Drawer tab.
