program DpiTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.IOUtils, System.Math, Winapi.Windows,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, System.UITypes, Daisy.Theme, Daisy.Heroes, Daisy.VCL.Button,
  Daisy.VCL.Hero, Daisy.Menus, Daisy.VCL.Menu, Daisy.VCL.MenuPopup;

var
  Failures: Integer;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
  begin
    Inc(Failures);
    Writeln('FAIL: ', AMessage);
  end;
end;

// The root cause of the blur: a project without this setting is DPI-unaware and
// Windows bitmap-stretches the whole window at 125% and above.
procedure CheckProjectsAreDpiAware(const ARoot: string);
var
  LFile, LText: string;
begin
  for LFile in TDirectory.GetFiles(ARoot, '*-VCL.dproj', TSearchOption.soAllDirectories) do
  begin
    LText := TFile.ReadAllText(LFile);
    Check(LText.Contains('<AppDPIAwarenessMode>PerMonitorV2</AppDPIAwarenessMode>'),
      'Project is not Per-Monitor V2 aware: ' + ExtractFileName(LFile));
  end;
end;

// Height of the text ink inside the button, found as the pixels that differ from the fill
function CaptionInkHeight(AButton: TDaisyButton): Integer;
var
  LBitmap: TBitmap;
  LFill: TColor;
  X, Y, LTop, LBottom, LInset: Integer;
begin
  LBitmap := TBitmap.Create;
  try
    LBitmap.PixelFormat := pf24bit;
    LBitmap.SetSize(AButton.Width, AButton.Height);
    AButton.PaintTo(LBitmap.Canvas, 0, 0);
    LInset := AButton.Height div 5;
    LFill := LBitmap.Canvas.Pixels[LInset, AButton.Height div 2];
    LTop := MaxInt;
    LBottom := -1;
    for Y := LInset to AButton.Height - LInset - 1 do
      for X := LInset to AButton.Width - LInset - 1 do
        if LBitmap.Canvas.Pixels[X, Y] <> LFill then
        begin
          LTop := Min(LTop, Y);
          LBottom := Max(LBottom, Y);
        end;
    Result := Max(0, LBottom - LTop + 1);
  finally
    LBitmap.Free;
  end;
end;

function Luminance(AColor: TAlphaColor): Double;

  function Channel(AValue: Byte): Double;
  begin
    Result := AValue / 255;
    if Result <= 0.03928 then
      Result := Result / 12.92
    else
      Result := Power((Result + 0.055) / 1.055, 2.4);
  end;

begin
  Result := 0.2126 * Channel(TAlphaColorRec(AColor).R) + 0.7152 * Channel(TAlphaColorRec(AColor).G) +
    0.0722 * Channel(TAlphaColorRec(AColor).B);
end;

function Contrast(AText, ASurface: TAlphaColor): Double;
var
  LHigh, LLow: Double;
begin
  LHigh := Max(Luminance(AText), Luminance(ASurface));
  LLow := Min(Luminance(AText), Luminance(ASurface));
  Result := (LHigh + 0.05) / (LLow + 0.05);
end;

// Wireframe's primary is light grey; tinted text in the soft/outline/ghost styles was unreadable
procedure CheckWireframeLegibility;
var
  LTheme: TDaisyTheme;
  LVariant: TDaisyVariant;
  LStyle: TDaisyStyle;
  LColors: TDaisyColors;
begin
  LTheme := DaisyGetTheme(dtWireframe);
  for LVariant := Low(TDaisyVariant) to High(TDaisyVariant) do
    for LStyle in [dsOutline, dsDash, dsSoft, dsGhost] do
    begin
      LColors := DaisyBadgeColors(LTheme, LVariant, LStyle);
      if LStyle <> dsGhost then
        Check(Contrast(LColors.Text, DaisyMix(LTheme.Base100, LColors.Background or $FF000000,
          TAlphaColorRec(LColors.Background).A / 255)) >= 2,
          Format('Wireframe badge text is illegible (variant %d, style %d)', [Ord(LVariant), Ord(LStyle)]));
      LColors := DaisyResolveColors(LTheme, LVariant, LStyle, dstNormal);
      Check(Contrast(LColors.Text, DaisyMix(LTheme.Base100, LColors.Background or $FF000000,
        TAlphaColorRec(LColors.Background).A / 255)) >= 2,
        Format('Wireframe control text is illegible (variant %d, style %d)', [Ord(LVariant), Ord(LStyle)]));
    end;
end;

procedure CheckControlScaling;
const
  PPIs: array[0..2] of Integer = (120, 144, 192);
var
  LForm: TForm;
  LButton: TDaisyButton;
  LBaseWidth, LBaseHeight, LBaseInk, I: Integer;
  LRatio: Double;
begin
  LForm := TForm.CreateNew(nil);
  try
    LForm.PixelsPerInch := 96;
    LForm.Scaled := False; // CurrentPPI then follows ScaleForPPI instead of the real monitor
    LForm.SetBounds(0, 0, 500, 300);
    LButton := TDaisyButton.Create(LForm);
    LButton.Parent := LForm;
    LButton.SetBounds(20, 20, 200, 60);
    LButton.Caption := 'Hxg';
    LForm.Show;
    Application.ProcessMessages;
    Check(LButton.CurrentPPI = 96, 'Baseline PPI is not 96');
    LBaseWidth := LButton.Width;
    LBaseHeight := LButton.Height;
    LBaseInk := CaptionInkHeight(LButton);
    Check(LBaseInk > 0, 'No caption ink at 96 DPI');
    for I := Low(PPIs) to High(PPIs) do
    begin
      LButton.ScaleForPPI(PPIs[I]);
      Application.ProcessMessages;
      LRatio := PPIs[I] / 96;
      Check(LButton.CurrentPPI = PPIs[I], Format('Button PPI is %d, expected %d', [LButton.CurrentPPI, PPIs[I]]));
      Check(Abs(LButton.Width - LBaseWidth * LRatio) <= 2,
        Format('Width at %d DPI is %d, expected %.0f', [PPIs[I], LButton.Width, LBaseWidth * LRatio]));
      Check(Abs(LButton.Height - LBaseHeight * LRatio) <= 2,
        Format('Height at %d DPI is %d, expected %.0f', [PPIs[I], LButton.Height, LBaseHeight * LRatio]));
      // text must be redrawn with a larger font, not stretched, so its ink grows in step
      Check(Abs(CaptionInkHeight(LButton) - LBaseInk * LRatio) <= Max(3, LBaseInk * LRatio * 0.15),
        Format('Caption ink at %d DPI is %d px, expected about %.0f', [PPIs[I], CaptionInkHeight(LButton), LBaseInk * LRatio]));
    end;
  finally
    LForm.Free;
  end;
end;

// The controls on a hero are laid out in the text column, below the title and text, at every DPI
procedure CheckHeroScaling;
const
  PPIs: array[0..3] of Integer = (96, 120, 144, 192);
var
  LForm: TForm;
  LHero: TDaisyHero;
  LButton: TDaisyButton;
  LLayout: TDaisyHeroLayout;
  I: Integer;
  LRatio: Double;
begin
  LForm := TForm.CreateNew(nil);
  try
    LForm.PixelsPerInch := 96;
    LForm.Scaled := False;
    LForm.SetBounds(0, 0, 900, 600);
    LHero := TDaisyHero.Create(LForm);
    LHero.Parent := LForm;
    LHero.SetBounds(10, 10, 640, 290);
    LHero.Title := 'Hi, I am Maria';
    LHero.Body := 'Set Figure to place a rounded picture beside the text.';
    LHero.Figure.Bitmap.SetSize(40, 40);
    LHero.CenterContent := True;
    LButton := TDaisyButton.Create(LHero);
    LButton.Parent := LHero;
    LButton.SetBounds(100, 200, 120, 36);
    LForm.Show;
    Application.ProcessMessages;
    for I := Low(PPIs) to High(PPIs) do
    begin
      if PPIs[I] <> 96 then
        LHero.ScaleForPPI(PPIs[I]);
      Application.ProcessMessages;
      LRatio := PPIs[I] / 96;
      LLayout := DaisyHeroLayout(RectF(0, 0, LHero.ClientWidth, LHero.ClientHeight), True, hfpLeft, LRatio);
      Check(LButton.Left >= Floor(LLayout.TextRect.Left) - 1,
        Format('Hero button at %d DPI starts at %d, left of the text column %.0f', [PPIs[I], LButton.Left,
        LLayout.TextRect.Left]));
      Check(LButton.Left + LButton.Width <= Ceil(LLayout.TextRect.Right) + 1,
        Format('Hero button at %d DPI ends at %d, right of the text column %.0f', [PPIs[I],
        LButton.Left + LButton.Width, LLayout.TextRect.Right]));
      Check((LButton.Top >= LLayout.TextRect.Top - 1) and (LButton.Top + LButton.Height <= LLayout.TextRect.Bottom + 1),
        Format('Hero button at %d DPI is outside the text column vertically (%d..%d)', [PPIs[I], LButton.Top,
        LButton.Top + LButton.Height]));
    end;
  finally
    LForm.Free;
  end;
end;

// An icons-only flyout is narrower than a text one and is sized from the control's own PPI. A
// parentless popup takes its PPI from the monitor, so 125% can only be checked on such a display.
procedure CheckIconFlyoutScaling;
var
  LForm: TForm;
  LPopup: TDaisyMenuPopup;
  LItems: TDaisyMenu;
  LTextW, LIconW, LExpected: Integer;
begin
  LForm := TForm.CreateNew(nil);
  try
    LForm.SetBounds(0, 0, 400, 300);
    LItems := TDaisyMenu.Create(LForm);
    LItems.Parent := LForm;
    LItems.Items.Add.Caption := 'Active';
    LItems.Items.Add.Caption := 'Archived';
    LPopup := TDaisyMenuPopup.Create(LForm);
    LForm.Show;
    Application.ProcessMessages;
    LPopup.Popup(LItems.Items, 16, Rect(100, 100, 140, 140), False, 0, False);
    LTextW := LPopup.Width;
    LPopup.CloseAll;
    LPopup.Popup(LItems.Items, 16, Rect(100, 100, 140, 140), False, 0, True);
    LIconW := LPopup.Width;
    LExpected := MulDiv(36, LPopup.CurrentPPI, 96) + 2 * MulDiv(6, LPopup.CurrentPPI, 96);
    LPopup.CloseAll;
    Check(LIconW < LTextW, Format('Icons-only flyout is not narrower (%d vs %d)', [LIconW, LTextW]));
    Check(LIconW = LExpected, Format('Icons-only flyout is %d wide at %d DPI, expected %d', [LIconW,
      LPopup.CurrentPPI, LExpected]));
  finally
    LForm.Free;
  end;
end;

// An icons-only menu lists its top-level rows only, and scales with the DPI like any other
procedure CheckSidebarMenuScaling;
const
  PPIs: array[0..3] of Integer = (96, 120, 144, 192);
var
  LForm: TForm;
  LExpanded, LCollapsed: TDaisyMenu;
  LParent: TDaisyMenuItem;
  I, J, LBase: Integer;
begin
  LForm := TForm.CreateNew(nil);
  try
    LForm.PixelsPerInch := 96;
    LForm.Scaled := False;
    LForm.SetBounds(0, 0, 400, 600);
    LExpanded := TDaisyMenu.Create(LForm);
    LCollapsed := TDaisyMenu.Create(LForm);
    LExpanded.Parent := LForm;
    LCollapsed.Parent := LForm;
    LCollapsed.Left := 200;
    for J := 0 to 2 do
    begin
      LParent := LExpanded.Items.Add;
      LParent.Caption := 'Parent ' + IntToStr(J);
      LParent.Items.Add.Caption := 'Child A';
      LParent.Items.Add.Caption := 'Child B';
    end;
    LCollapsed.Items.Assign(LExpanded.Items);
    for J := 0 to LCollapsed.Items.Count - 1 do
      LCollapsed.Items[J].Expanded := False;
    LExpanded.IconsOnly := True;
    LCollapsed.IconsOnly := True;
    LForm.Show;
    Application.ProcessMessages;
    LBase := LExpanded.Height;
    for I := Low(PPIs) to High(PPIs) do
    begin
      if PPIs[I] <> 96 then
      begin
        LExpanded.ScaleForPPI(PPIs[I]);
        LCollapsed.ScaleForPPI(PPIs[I]);
      end;
      Application.ProcessMessages;
      // The menu measures its rows when a property changes, so nudge both after the DPI change
      LExpanded.IconsOnly := False;
      LExpanded.IconsOnly := True;
      LCollapsed.IconsOnly := False;
      LCollapsed.IconsOnly := True;
      Check(LExpanded.Height = LCollapsed.Height,
        Format('Icons-only menu at %d DPI lists expanded children (%d, expected %d)', [PPIs[I],
        LExpanded.Height, LCollapsed.Height]));
      Check(Abs(LExpanded.Height - Round(LBase * PPIs[I] / 96)) <= 8,
        Format('Icons-only menu at %d DPI is %d high, expected about %d', [PPIs[I], LExpanded.Height,
        Round(LBase * PPIs[I] / 96)]));
    end;
  finally
    LForm.Free;
  end;
end;

var
  LRoot: string;
begin
  try
    SetProcessDpiAwarenessContext(DPI_AWARENESS_CONTEXT_PER_MONITOR_AWARE_V2);
    Application.Initialize;
    if ParamCount > 0 then
      LRoot := ParamStr(1)
    else
      LRoot := GetCurrentDir;
    CheckProjectsAreDpiAware(TPath.Combine(LRoot, 'Demos'));
    CheckControlScaling;
    CheckHeroScaling;
    CheckSidebarMenuScaling;
    CheckIconFlyoutScaling;
    CheckWireframeLegibility;
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.ClassName, ': ', E.Message);
      Inc(Failures);
    end;
  end;
  if Failures = 0 then
    Writeln('All DPI checks passed.');
  ExitCode := Failures;
end.
