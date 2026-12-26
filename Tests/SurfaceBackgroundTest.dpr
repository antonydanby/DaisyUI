program SurfaceBackgroundTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo,
{$IFDEF SURFACE_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.Control, Daisy.FMX.Dock,
  Daisy.FMX.PageControl, Daisy.FMX.Panel, Daisy.FMX.Card, Daisy.FMX.Chart,
  Daisy.FMX.Countdown, Daisy.FMX.List, Daisy.FMX.ScrollBox, Daisy.FMX.FieldSet,
  Daisy.FMX.Accordion, Daisy.FMX.Drawer, Daisy.FMX.Select, Daisy.FMX.TextInput,
  Daisy.FMX.CheckBox, Daisy.FMX.ThemeController, Daisy.FMX.DatePicker, Daisy.FMX.Radio,
  Daisy.FMX.TextArea, Daisy.FMX.Toggle,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.VCL.Control, Daisy.VCL.Dock,
  Daisy.VCL.PageControl, Daisy.VCL.Panel, Daisy.VCL.Card, Daisy.VCL.Chart,
  Daisy.VCL.Countdown, Daisy.VCL.List, Daisy.VCL.ScrollBox, Daisy.VCL.FieldSet,
  Daisy.VCL.Accordion, Daisy.VCL.Drawer, Daisy.VCL.Select, Daisy.VCL.TextInput,
  Daisy.VCL.CheckBox, Daisy.VCL.ThemeController, Daisy.VCL.DatePicker, Daisy.VCL.Radio,
  Daisy.VCL.TextArea, Daisy.VCL.Toggle,
{$ENDIF}
  Daisy.Theme, Daisy.Widgets;

type
  TControlProbe = class(TDaisyControl);
{$IFDEF SURFACE_FMX}
  TTestDock = TDaisyFmxDock;
  TTestSheet = TDaisyFmxTabSheet;
  TTestPage = TDaisyFmxPageControl;
  TTestPanel = TDaisyFmxPanel;
  TTestCard = TDaisyFmxCard;
  TTestChart = TDaisyFmxChart;
  TTestCountdown = TDaisyFmxCountdown;
  TTestList = TDaisyFmxList;
  TTestScrollBox = TDaisyFmxScrollBox;
  TTestFieldSet = TDaisyFmxFieldSet;
  TTestAccordion = TDaisyFmxAccordion;
  TTestDrawer = TDaisyFmxDrawer;
  TTestSelect = TDaisyFmxSelect;
  TTestTextInput = TDaisyFmxTextInput;
  TTestCheckBox = TDaisyFmxCheckBox;
  TTestThemeController = TDaisyFmxThemeController;
  TTestDatePicker = TDaisyFmxDatePicker;
  TTestRadio = TDaisyFmxRadio;
  TTestTextArea = TDaisyFmxTextArea;
  TTestToggle = TDaisyFmxToggle;
{$ELSE}
  TTestDock = TDaisyDock;
  TTestSheet = TDaisyTabSheet;
  TTestPage = TDaisyPageControl;
  TTestPanel = TDaisyPanel;
  TTestCard = TDaisyCard;
  TTestChart = TDaisyChart;
  TTestCountdown = TDaisyCountdown;
  TTestList = TDaisyList;
  TTestScrollBox = TDaisyScrollBox;
  TTestFieldSet = TDaisyFieldSet;
  TTestAccordion = TDaisyAccordion;
  TTestDrawer = TDaisyDrawer;
  TTestSelect = TDaisySelect;
  TTestTextInput = TDaisyTextInput;
  TTestCheckBox = TDaisyCheckBox;
  TTestThemeController = TDaisyThemeController;
  TTestDatePicker = TDaisyDatePicker;
  TTestRadio = TDaisyRadio;
  TTestTextArea = TDaisyTextArea;
  TTestToggle = TDaisyToggle;
{$ENDIF}

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

function ControlPixel(AControl: TDaisyControl; X, Y: Integer): Cardinal;
var
  LBitmap: TBitmap;
{$IFDEF SURFACE_FMX}
  LData: TBitmapData;
{$ENDIF}
begin
  Application.ProcessMessages;
{$IFDEF SURFACE_FMX}
  LBitmap := AControl.MakeScreenshot;
{$ELSE}
  LBitmap := TBitmap.Create;
  LBitmap.SetSize(AControl.Width, AControl.Height);
  AControl.PaintTo(LBitmap.Canvas, 0, 0);
{$ENDIF}
  try
{$IFDEF SURFACE_FMX}
    Check(LBitmap.Map(TMapAccess.Read, LData), 'Cannot map screenshot');
    try
      Result := LData.GetPixel(X, Y) and $FFFFFF;
    finally
      LBitmap.Unmap(LData);
    end;
{$ELSE}
    Result := ColorToRGB(LBitmap.Canvas.Pixels[X, Y]) and $FFFFFF;
{$ENDIF}
  finally
    LBitmap.Free;
  end;
end;

function ExpectedPixel(AColor: TAlphaColor): Cardinal;
begin
{$IFDEF SURFACE_FMX}
  Result := Cardinal(AColor) and $FFFFFF;
{$ELSE}
  Result := ((Cardinal(AColor) and $FF) shl 16) or (Cardinal(AColor) and $FF00) or
    ((Cardinal(AColor) shr 16) and $FF);
{$ENDIF}
end;

procedure CheckStreaming(AControl: TComponent);
var
  LCopy: TComponent;
  LStream: TMemoryStream;
  LHost: TForm;
begin
  LCopy := TComponentClass(AControl.ClassType).Create(nil);
  LStream := TMemoryStream.Create;
  LHost := nil;
  try
    if LCopy is TTestScrollBox then
    begin
      LHost := TForm.CreateNew(nil);
      TTestScrollBox(LCopy).Parent := LHost;
    end;
    SetOrdProp(AControl, 'Background', Ord(dbBase300));
    SetOrdProp(AControl, 'Bordered', 0);
    LStream.WriteComponent(AControl);
    LStream.Position := 0;
    LStream.ReadComponent(LCopy);
    Check(GetOrdProp(LCopy, 'Background') = Ord(dbBase300),
      AControl.ClassName + ': background did not stream');
    Check(GetOrdProp(LCopy, 'Bordered') = 0, AControl.ClassName + ': border did not stream');
  finally
    LStream.Free;
    LCopy.Free;
    LHost.Free;
  end;
end;

procedure ReadLegacy(AComponent: TComponent; const AProperty, AValue: string);
var
  LText: TStringStream;
  LBinary: TMemoryStream;
begin
  LText := TStringStream.Create('object Legacy: ' + AComponent.ClassName + sLineBreak +
    '  ' + AProperty + ' = ' + AValue + sLineBreak + 'end' + sLineBreak);
  LBinary := TMemoryStream.Create;
  try
    ObjectTextToBinary(LText, LBinary);
    LBinary.Position := 0;
    LBinary.ReadComponent(AComponent);
  finally
    LBinary.Free;
    LText.Free;
  end;
end;

procedure TestControl(AForm: TForm; AClass: TComponentClass;
  ADefaultBackground: TDaisyBackground = dbBase100);
var
  C: TDaisyControl;
  LTheme: TDaisyTheme;
  LKind: TDaisyThemeKind;
  LBackground: TDaisyBackground;
  LColors: TDaisyColors;
  LWithBorder, LWithoutBorder: Cardinal;
begin
  C := TDaisyControl(AClass.Create(AForm));
  try
    Check(GetPropInfo(C.ClassInfo, 'Background') <> nil, C.ClassName + ': missing Background');
    Check(GetPropInfo(C.ClassInfo, 'Bordered') <> nil, C.ClassName + ': missing Bordered');
    Check(GetOrdProp(C, 'Background') = Ord(ADefaultBackground), C.ClassName + ': wrong default background');
    Check(GetOrdProp(C, 'Bordered') = 1, C.ClassName + ': wrong default border');
    C.Parent := AForm;
    if GetPropInfo(C.ClassInfo, 'AutoFit') <> nil then SetOrdProp(C, 'AutoFit', 0);
    if GetPropInfo(C.ClassInfo, 'AutoHeight') <> nil then SetOrdProp(C, 'AutoHeight', 0);
    C.SetBounds(0, 0, 220, 100);
    C.ShadowSize := 0;
    C.CornerRadius := 0;
    for LKind in [dtLight, dtDark] do
    begin
      C.ThemeKind := LKind;
      LTheme := C.Theme;
      for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        SetOrdProp(C, 'Background', Ord(LBackground));
        SetOrdProp(C, 'Bordered', 1);
        LColors := TControlProbe(C).DefaultStyleColors(dstNormal);
        Check(LColors.Background = DaisyBaseColor(LTheme, LBackground),
          C.ClassName + ': wrong background');
        Check(ControlPixel(C, 210, 8) = ExpectedPixel(DaisyBaseColor(LTheme, LBackground)),
          C.ClassName + ': background was not painted');
        LWithBorder := ControlPixel(C, 110, 0);
        SetOrdProp(C, 'Bordered', 0);
        LColors := TControlProbe(C).DefaultStyleColors(dstNormal);
        Check(LColors.Background = DaisyBaseColor(LTheme, LBackground),
          C.ClassName + ': border changed background');
        LWithoutBorder := ControlPixel(C, 110, 0);
        Check(LWithBorder <> LWithoutBorder, C.ClassName + ': border was not painted');
      end;
    end;
    CheckStreaming(C);
  finally
    C.Free;
  end;
end;

procedure TestBackgroundOnly(AForm: TForm; AClass: TComponentClass);
var
  C, LCopy: TDaisyControl;
  LTheme: TDaisyTheme;
  LKind: TDaisyThemeKind;
  LBackground: TDaisyBackground;
  LStream: TMemoryStream;
begin
  C := TDaisyControl(AClass.Create(AForm));
  LCopy := TDaisyControl(AClass.Create(AForm));
  LStream := TMemoryStream.Create;
  try
    Check(GetPropInfo(C.ClassInfo, 'Background') <> nil, C.ClassName + ': missing Background');
    Check(GetOrdProp(C, 'Background') = Ord(dbBase200), C.ClassName + ': wrong default background');
    for LKind in [dtLight, dtDark] do
    begin
      C.ThemeKind := LKind;
      LTheme := C.Theme;
      for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        SetOrdProp(C, 'Background', Ord(LBackground));
        Check(TControlProbe(C).DefaultStyleColors(dstNormal).Background = DaisyBaseColor(LTheme, LBackground),
          C.ClassName + ': wrong background');
      end;
    end;
    SetOrdProp(C, 'Background', Ord(dbBase300));
    LStream.WriteComponent(C);
    LStream.Position := 0;
    LStream.ReadComponent(LCopy);
    Check(GetOrdProp(LCopy, 'Background') = Ord(dbBase300), C.ClassName + ': background did not stream');
  finally
    LStream.Free;
    LCopy.Free;
    C.Free;
  end;
end;

procedure TestPage(AForm: TForm);
var
  P: TTestPage;
  S, LCopy: TTestSheet;
  LBackground: TDaisyBackground;
  LWithBorder, LWithoutBorder: Cardinal;
  LTabStyle: TDaisyTabStyle;
  LKind: TDaisyThemeKind;
  LStretch: Boolean;
  LStream: TMemoryStream;
  LText: TStringStream;
begin
  P := TTestPage.Create(AForm);
  S := TTestSheet.Create(AForm);
  try
    P.Parent := AForm;
    P.SetBounds(0, 0, 220, 150);
    P.CornerRadius := 0;
    P.ThemeKind := dtLight;
    S.Parent := P;
    P.ActivePage := S;
    Check(P.Background = dbBase200, 'PageControl must default to Base-200');
    Check(P.Bordered, 'PageControl must default to bordered');
    Check(S.Background = dbBase200, 'TabSheet must default to Base-200');
    Check(S.Bordered, 'TabSheet must default to bordered');
    S.Background := dbBase100;
    for LKind in [dtLight, dtDark] do
    begin
      P.ThemeKind := LKind;
      for LTabStyle in [dtsBorder, dtsBox] do
      begin
        P.TabStyle := LTabStyle;
        for LStretch in [False, True] do
        begin
          P.StretchBox := LStretch;
          for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
          begin
            P.Background := LBackground;
            Check(ControlPixel(P, 210, 12) = ExpectedPixel(DaisyBaseColor(P.Theme, LBackground)),
              'PageControl tab background was not painted');
            Check(ControlPixel(P, 110, 100) = ExpectedPixel(DaisyBaseColor(S.Theme, S.Background)),
              'PageControl background changed the sheet background');
          end;
        end;
      end;
    end;
    P.ThemeKind := dtLight;
    P.TabStyle := dtsBorder;
    P.Bordered := True;
    LStream := TMemoryStream.Create;
    LText := TStringStream.Create;
    try
      for LBackground := dbBase100 to dbBase200 do
      begin
        S.Background := LBackground;
        LStream.Size := 0;
        LStream.Position := 0;
        LStream.WriteComponent(S);
        LStream.Position := 0;
        LText.Size := 0;
        LText.Position := 0;
        ObjectBinaryToText(LStream, LText);
        Check((Pos('  Background = ', LText.DataString) <> 0) = (LBackground <> dbBase200),
          'TabSheet background default streaming is incorrect');
        LCopy := TTestSheet.Create(nil);
        try
          LStream.Position := 0;
          LStream.ReadComponent(LCopy);
          Check(LCopy.Background = LBackground, 'TabSheet background round-trip failed');
        finally
          LCopy.Free;
        end;
      end;
    finally
      LText.Free;
      LStream.Free;
    end;
    for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      S.Background := LBackground;
      S.Bordered := True;
      Check(ControlPixel(P, 110, 100) = ExpectedPixel(DaisyBaseColor(P.Theme, LBackground)),
        'TabSheet background was not painted');
      LWithBorder := ControlPixel(P, 0, 100);
      S.Bordered := False;
      LWithoutBorder := ControlPixel(P, 0, 100);
      Check(LWithBorder <> LWithoutBorder, 'TabSheet border was not painted');
    end;
    S.ThemeKind := dtDark;
    Check(ControlPixel(P, 110, 100) = ExpectedPixel(DaisyBaseColor(S.Theme, S.Background)),
      'TabSheet theme change did not repaint its background');
    S.ThemeKind := dtInherit;
    S.Bordered := True;
    P.Bordered := False;
    LWithoutBorder := ControlPixel(P, 0, 100);
    S.Bordered := False;
    Check(LWithoutBorder = ControlPixel(P, 0, 100), 'Page-control border opt-out was ignored');
    CheckStreaming(S);
  finally
    S.Free;
    P.Free;
  end;
end;

procedure TestPageStreaming;
var
  P, LCopy: TTestPage;
  LStream: TMemoryStream;
  LText: TStringStream;
  LHost: TForm;
  I: Integer;
begin
  LHost := TForm.CreateNew(nil);
  P := TTestPage.Create(nil);
  LStream := TMemoryStream.Create;
  LText := TStringStream.Create;
  try
    P.Parent := LHost;
    for I := 0 to 1 do
    begin
      if I = 0 then
      begin
        P.Background := dbBase200;
        P.Bordered := True;
      end
      else
      begin
        P.Background := dbBase100;
        P.Bordered := False;
      end;
      LStream.Size := 0;
      LStream.Position := 0;
      LStream.WriteComponent(P);
      LStream.Position := 0;
      LText.Size := 0;
      LText.Position := 0;
      ObjectBinaryToText(LStream, LText);
      Check((Pos('  Background = ', LText.DataString) <> 0) = (I = 1),
        'PageControl background default streaming is incorrect');
      Check((Pos('  Bordered = ', LText.DataString) <> 0) = (I = 1),
        'PageControl border default streaming is incorrect');
      Check(Pos('  VisibleBorder = ', LText.DataString) = 0,
        'PageControl streamed its legacy border alias');
      LCopy := TTestPage.Create(nil);
      try
        LCopy.Parent := LHost;
        LStream.Position := 0;
        LStream.ReadComponent(LCopy);
        Check((LCopy.Background = P.Background) and (LCopy.Bordered = P.Bordered),
          'PageControl surface round-trip failed');
      finally
        LCopy.Free;
      end;
    end;
    ReadLegacy(P, 'VisibleBorder', 'False');
    Check(not P.Bordered, 'Legacy page border opt-out did not load');
    ReadLegacy(P, 'VisibleBorder', 'True');
    Check(P.Bordered, 'Legacy page border did not load');
    P.VisibleBorder := False;
    Check(not P.Bordered, 'Legacy page border alias is inconsistent');
  finally
    LText.Free;
    LStream.Free;
    P.Free;
    LHost.Free;
  end;
end;

procedure TestDockAlias(AForm: TForm);
var
  D: TTestDock;
  LWithBorder, LWithoutBorder: Cardinal;
begin
  D := TTestDock.Create(nil);
  try
    Check(D.Bordered, 'Dock must default to bordered');
    Check(GetPropInfo(D.ClassInfo, 'VisibleBorder') = nil, 'Dock VisibleBorder must not be published');
    D.Parent := AForm;
    D.AutoThickness := False;
    D.Items.Clear;
    D.SetBounds(0, 0, 220, 100);
    LWithBorder := ControlPixel(D, 110, 0);
    D.Bordered := False;
    LWithoutBorder := ControlPixel(D, 110, 0);
    Check(LWithBorder <> LWithoutBorder, 'Dock border was not painted');
    ReadLegacy(D, 'VisibleBorder', 'True');
    Check(D.Bordered, 'Legacy dock border did not load');
    ReadLegacy(D, 'VisibleBorder', 'False');
    Check(not D.Bordered, 'Legacy dock border did not load');
    CheckStreaming(D);
  finally
    D.Free;
  end;
end;

procedure TestBoxedCountdown(AForm: TForm);
var
  C: TTestCountdown;
  LWithBorder, LWithoutBorder: Cardinal;
  X: Integer;
begin
  C := TTestCountdown.Create(AForm);
  try
    C.Parent := AForm;
    C.ThemeKind := dtLight;
    C.CornerRadius := 0;
    C.Boxed := True;
    X := Round(C.Width / 2);
    C.Bordered := True;
    LWithBorder := ControlPixel(C, X, 0);
    C.Bordered := False;
    LWithoutBorder := ControlPixel(C, X, 0);
    Check(LWithBorder <> LWithoutBorder, 'Boxed countdown border was not painted');
  finally
    C.Free;
  end;
end;

procedure TestPanelStyles;
var
  P: TTestPanel;
  LBackground: TDaisyBackground;
  LStyle: TDaisyStyle;
  LColors: TDaisyColors;
begin
  P := TTestPanel.Create(nil);
  try
    P.ThemeKind := dtLight;
    for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      P.Background := LBackground;
      for LStyle in [dsSolid, dsOutline, dsDash, dsSoft, dsGhost] do
      begin
        P.Style := LStyle;
        P.Variant := dvDefault;
        P.Bordered := True;
        LColors := TControlProbe(P).DefaultStyleColors(dstNormal);
        Check(LColors.Background = DaisyBaseColor(P.Theme, LBackground),
          'Neutral panel style did not use the selected background');
        Check(TAlphaColorRec(LColors.Border).A > 0, 'Panel style lost its border');
        P.Bordered := False;
        LColors := TControlProbe(P).DefaultStyleColors(dstNormal);
        Check(TAlphaColorRec(LColors.Border).A = 0, 'Panel style ignored Bordered=False');
      end;
      P.Style := dsSolid;
      P.Variant := dvPrimary;
      Check(TControlProbe(P).DefaultStyleColors(dstNormal).Background = P.Theme.Primary,
        'Panel background replaced the solid variant');
    end;
  finally
    P.Free;
  end;
end;

procedure TestScrollBoxStreaming;
var
  S, LCopy: TTestScrollBox;
  LHost: TForm;
  LStream: TMemoryStream;
  LText: TStringStream;
  LBackground: TDaisyBackground;
  LBordered: Boolean;
begin
  LHost := TForm.CreateNew(nil);
  S := TTestScrollBox.Create(nil);
  LStream := TMemoryStream.Create;
  LText := TStringStream.Create;
  try
    S.Parent := LHost;
    for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
      for LBordered := False to True do
      begin
        S.Background := LBackground;
        S.Bordered := LBordered;
        LStream.Size := 0;
        LStream.Position := 0;
        LStream.WriteComponent(S);
        LStream.Position := 0;
        LText.Size := 0;
        LText.Position := 0;
        ObjectBinaryToText(LStream, LText);
        Check((Pos('  Background = ', LText.DataString) <> 0) = (LBackground <> dbBase200),
          'ScrollBox background default streaming is incorrect');
        Check((Pos('  Bordered = ', LText.DataString) <> 0) = not LBordered,
          'ScrollBox border default streaming is incorrect');
        LCopy := TTestScrollBox.Create(nil);
        try
          LCopy.Parent := LHost;
          LStream.Position := 0;
          LStream.ReadComponent(LCopy);
          Check((LCopy.Background = LBackground) and (LCopy.Bordered = LBordered),
            'ScrollBox surface round-trip failed');
        finally
          LCopy.Free;
        end;
      end;
  finally
    LText.Free;
    LStream.Free;
    S.Free;
    LHost.Free;
  end;
end;

procedure TestFieldSetStyles;
var
  F: TTestFieldSet;
  LBackground: TDaisyBackground;
  LStyle: TDaisyStyle;
  LColors: TDaisyColors;
  LBase, LTint: TAlphaColor;
begin
  F := TTestFieldSet.Create(nil);
  try
    F.ThemeKind := dtLight;
    for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      F.Background := LBackground;
      LBase := DaisyBaseColor(F.Theme, LBackground);
      for LStyle in [dsSolid, dsOutline, dsDash, dsSoft, dsGhost] do
      begin
        F.Style := LStyle;
        F.Variant := dvDefault;
        F.Bordered := True;
        LColors := TControlProbe(F).DefaultStyleColors(dstNormal);
        Check(LColors.Background = LBase, 'FieldSet style ignored the background');
        Check(TAlphaColorRec(LColors.Border).A > 0, 'FieldSet style lost its border');
        Check(LColors.Dashed = (LStyle = dsDash), 'FieldSet dash style changed');
        F.Bordered := False;
        LColors := TControlProbe(F).DefaultStyleColors(dstNormal);
        Check((LColors.Background = LBase) and (TAlphaColorRec(LColors.Border).A = 0),
          'FieldSet border changed the background or remained visible');
        F.Variant := dvPrimary;
        LTint := DaisyVariantPalette(F.Theme, F.Variant).Fill;
        LColors := TControlProbe(F).DefaultStyleColors(dstNormal);
        if LStyle in [dsSolid, dsSoft] then
          Check(LColors.Background = DaisyMix(LBase, LTint, 0.1),
            'FieldSet variant lost its tint')
        else
          Check(LColors.Background = LBase, 'FieldSet variant ignored the background');
      end;
    end;
  finally
    F.Free;
  end;
end;

procedure TestListTile(AForm: TForm);
var
  L: TTestList;
begin
  L := TTestList.Create(AForm);
  try
    L.Parent := AForm;
    L.ThemeKind := dtLight;
    L.ShadowSize := 0;
    L.Items.Add.Icon.Emoji := 'X';
    L.Background := dbBase200;
    Check(ControlPixel(L, 36, 20) = ExpectedPixel(L.Theme.Base300),
      'List icon tile is not visible on Base-200');
  finally
    L.Free;
  end;
end;

// Form-control surfaces follow Background; a form styler's Background swaps the theme's bases,
// so a control keeps its role and takes the swapped colour.
procedure TestFieldBackground(AClass: TComponentClass);
const
  Perm: array[TDaisyBackground, TDaisyBackground] of TDaisyBackground = (
    (dbBase200, dbBase100, dbBase300),
    (dbBase100, dbBase200, dbBase300),
    (dbBase100, dbBase300, dbBase200));
var
  C, LCopy: TDaisyControl;
  LStream: TMemoryStream;
  LOrigin: TDaisyTheme;
  LStyler, LBackground: TDaisyBackground;
begin
  C := TDaisyControl(AClass.Create(nil));
  try
    Check(GetPropInfo(C.ClassInfo, 'Background') <> nil, C.ClassName + ': missing Background');
    Check(GetOrdProp(C, 'Background') = Ord(dbBase200), C.ClassName + ': wrong default background');
    C.ThemeKind := dtInherit;
    LOrigin := DaisyGetTheme(dtLight, dbBase200);
    try
      for LStyler := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        DaisyThemes.Apply(dtLight, LStyler);
        for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
        begin
          SetOrdProp(C, 'Background', Ord(LBackground));
          Check(TControlProbe(C).BaseSurface =
            DaisyBaseColor(LOrigin, Perm[LStyler, LBackground]),
            C.ClassName + ': form styler background rule broken');
        end;
      end;
    finally
      DaisyThemes.Apply(dtLight, dbBase200);
    end;
    SetOrdProp(C, 'Background', Ord(dbBase300));
    LStream := TMemoryStream.Create;
    LCopy := TDaisyControl(AClass.Create(nil));
    try
      LStream.WriteComponent(C);
      LStream.Position := 0;
      LStream.ReadComponent(LCopy);
      Check(GetOrdProp(LCopy, 'Background') = Ord(dbBase300), C.ClassName + ': background did not stream');
    finally
      LCopy.Free;
      LStream.Free;
    end;
  finally
    C.Free;
  end;
end;

procedure TestFieldPixel(AForm: TForm);
var
  T: TTestTextInput;
  LBackground: TDaisyBackground;
begin
  T := TTestTextInput.Create(AForm);
  try
    T.Parent := AForm;
    T.ThemeKind := dtLight;
    T.SetBounds(0, 0, 220, 48);
    for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      T.Background := LBackground;
      Check(ControlPixel(T, 200, Round(T.Height / 2)) = ExpectedPixel(DaisyBaseColor(T.Theme, LBackground)),
        'Text input did not paint the selected background');
    end;
  finally
    T.Free;
  end;
end;

var
  F: TForm;begin
  try
    Application.Initialize;
    F := TForm.CreateNew(nil);
    try
      F.ClientWidth := 300;
      F.ClientHeight := 200;
      F.Show;
      Application.ProcessMessages;
      Writeln('Dock'); TestDockAlias(F);
      Writeln('TabSheet'); TestPage(F);
      Writeln('PageControl'); TestPageStreaming;
      Writeln('Panel'); TestControl(F, TTestPanel);
      TestPanelStyles;
      Writeln('Card'); TestControl(F, TTestCard);
      Writeln('Chart'); TestControl(F, TTestChart);
      Writeln('Countdown'); TestControl(F, TTestCountdown);
      TestBoxedCountdown(F);
      Writeln('List'); TestControl(F, TTestList);
      TestListTile(F);
      Writeln('ScrollBox'); TestControl(F, TTestScrollBox, dbBase200);
      TestScrollBoxStreaming;
      Writeln('FieldSet'); TestControl(F, TTestFieldSet);
      TestFieldSetStyles;
      Writeln('Accordion'); TestBackgroundOnly(F, TTestAccordion);
      Writeln('Drawer'); TestBackgroundOnly(F, TTestDrawer);
      Writeln('Form controls');
      TestFieldBackground(TTestSelect);
      TestFieldBackground(TTestTextInput);
      TestFieldBackground(TTestTextArea);
      TestFieldBackground(TTestDatePicker);
      TestFieldBackground(TTestCheckBox);
      TestFieldBackground(TTestRadio);
      TestFieldBackground(TTestToggle);
      TestFieldBackground(TTestThemeController);
      TestFieldPixel(F);
    finally
      F.Free;
    end;
    Writeln('PASS: surface backgrounds, borders, aliases and streaming');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
