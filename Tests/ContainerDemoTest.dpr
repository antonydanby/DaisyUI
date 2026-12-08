program ContainerDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo, System.Math,
  Winapi.Windows,
{$IFDEF CONTAINERS_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, FMX.Platform.Win, Daisy.FMX.Control, Daisy.FMX.PageControl,
  MainFMX,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Vcl.Imaging.pngimage, Daisy.VCL.Control, Daisy.VCL.PageControl,
  MainVCL,
{$ENDIF}
  Daisy.Theme, Daisy.Containers;

type
{$IFDEF CONTAINERS_FMX}
  TTestPages = TDaisyFmxPageControl;
  TTestSheet = TDaisyFmxTabSheet;
  TBackdropControl = TControl;
{$ELSE}
  TTestPages = TDaisyPageControl;
  TTestSheet = TDaisyTabSheet;
  TBackdropControl = TWinControl;
{$ENDIF}

  TStateControl = class(TDaisyControl)
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
  end;

  TDesignPages = class(TTestPages)
  public
    procedure BeginDesign;
    procedure ClickFirstTab;
  end;

function TStateControl.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

  procedure TDesignPages.ClickFirstTab;
  begin
    MouseDown(TMouseButton.mbLeft, [], 8, 12);
  end;

procedure TDesignPages.BeginDesign;
begin
  SetDesigning(True);
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then raise Exception.Create(AMessage);
end;

procedure TestThemeSelector(F: TPaletteDemoForm);
var
  I: Integer;
  Kind: TDaisyThemeKind;
begin
  Check(F.selTheme.Items.Count = Ord(High(TDaisyThemeKind)), 'Theme selector count');
  for I := 0 to F.selTheme.Items.Count - 1 do
  begin
    if I > 0 then
      Check(CompareText(F.selTheme.Items[I - 1], F.selTheme.Items[I]) < 0,
        'Theme selector is not alphabetically ordered');
    F.selTheme.ItemIndex := I;
    Check(DaisyThemeCaption(DaisyThemes.Current) = F.selTheme.Items[I],
      'Theme selector applied the wrong theme: ' + F.selTheme.Items[I]);
  end;
  for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
  begin
    DaisyThemes.Current := Kind;
    Check(F.selTheme.ItemIndex = F.selTheme.Items.IndexOf(DaisyThemeCaption(Kind)),
      'Theme selector did not follow the global theme: ' + DaisyThemeCaption(Kind));
  end;
  DaisyThemes.Current := dtLight;
end;

procedure CheckPageOrder(Pages: TTestPages; const Names: array of string);
var
  I: Integer;
begin
  Check(Pages.PageCount = Length(Names), 'Unexpected page count');
  for I := 0 to High(Names) do
  begin
    Check(Pages.Pages[I].Name = Names[I], 'Wrong tab at position ' + IntToStr(I));
    Check((Pages.Pages[I].PageIndex = I) and (Pages.Pages[I].TabOrder = I),
      'PageIndex and TabOrder disagree');
    Check(TDaisyControl(Pages.Pages[I]).TabOrder = I, 'Native keyboard tab order disagrees');
  end;
end;

procedure TestTabOrder(F: TPaletteDemoForm; ADesigning: Boolean);
var
  Pages, Other: TDesignPages;
  Sheet, Active: TTestSheet;
  I: Integer;
begin
  Pages := TDesignPages.Create(F);
  Other := TDesignPages.Create(F);
  try
    Pages.Parent := F;
    Other.Parent := F;
    if ADesigning then
    begin
      Pages.BeginDesign;
      Other.BeginDesign;
    end;
    for I := 0 to 3 do
    begin
      Sheet := TTestSheet.Create(Pages);
      Sheet.Name := 'Sheet' + IntToStr(I);
      Sheet.Parent := Pages;
    end;
    Active := Pages.Pages[1];
    Pages.ActivePage := Active;
    Pages.Pages[2].TabVisible := False;
    SetOrdProp(Pages.Pages[3], 'TabOrder', 0);
    CheckPageOrder(Pages, ['Sheet3', 'Sheet0', 'Sheet1', 'Sheet2']);
    Check(Pages.ActivePage = Active, 'Reordering changed the active page');
    Pages.ClickFirstTab;
    Check(Pages.ActivePage.Name = 'Sheet3', 'First visible header did not move with TabOrder');
    Pages.ActivePage := Active;
    SetOrdProp(Pages.Pages[0], 'TabOrder', 3);
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet2', 'Sheet3']);
    Pages.Pages[2].PageIndex := 0;
    CheckPageOrder(Pages, ['Sheet2', 'Sheet0', 'Sheet1', 'Sheet3']);
    SetOrdProp(Pages.Pages[0], 'TabOrder', 100);
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet3', 'Sheet2']);
    SetOrdProp(Pages.Pages[3], 'TabOrder', -1);
    CheckPageOrder(Pages, ['Sheet2', 'Sheet0', 'Sheet1', 'Sheet3']);
    Sheet := Pages.Pages[1];
    Sheet.Parent := Other;
    CheckPageOrder(Pages, ['Sheet2', 'Sheet1', 'Sheet3']);
    CheckPageOrder(Other, ['Sheet0']);
    Sheet.Parent := Pages;
    CheckPageOrder(Pages, ['Sheet0', 'Sheet2', 'Sheet1', 'Sheet3']);
    if not ADesigning then
      Check(Pages.ActivePage = Active, 'Moving another page changed the active page');
    Pages.Pages[1].Free;
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet3']);
  finally
    Other.Free;
    Pages.Free;
  end;
end;

procedure TestSavedTabOrder(F: TPaletteDemoForm);
const
  Orders: array[0..3, 0..3] of Integer =
    ((3, 2, 1, 0), (1, 3, 0, 2), (2, 0, 3, 1), (0, 0, 2, 2));
  Expected: array[0..3, 0..3] of Integer =
    ((3, 2, 1, 0), (2, 0, 3, 1), (1, 3, 0, 2), (0, 1, 2, 3));
var
  Pages, Copy: TTestPages;
  Text: TStringStream;
  Stream: TMemoryStream;
  Source, Names: string;
  I, J: Integer;
begin
  System.Classes.RegisterClasses([TTestPages, TTestSheet]);
  for J := 0 to High(Orders) do
  begin
    Source := 'object SavedPages: ' + TTestPages.ClassName + sLineBreak +
      '  ActivePageIndex = 1' + sLineBreak;
    for I := 0 to 3 do
      Source := Source + '  object Sheet' + IntToStr(I) + ': ' +
        TTestSheet.ClassName + sLineBreak + '    TabOrder = ' +
        IntToStr(Orders[J, I]) + sLineBreak + '  end' + sLineBreak;
    Source := Source + 'end';
    Text := TStringStream.Create(Source);
    Stream := TMemoryStream.Create;
    Pages := TTestPages.Create(F);
    Copy := TTestPages.Create(F);
    try
      Pages.Parent := F;
      Copy.Parent := F;
      ObjectTextToBinary(Text, Stream);
      Stream.Position := 0;
      Stream.ReadComponent(Pages);
      Pages.Name := '';
      for I := 0 to 3 do
        Check(Pages.Pages[I].Name = 'Sheet' + IntToStr(Expected[J, I]),
          'Loading ignored saved TabOrder');
      Check(Pages.ActivePageIndex = 1, 'Loading changed the saved active index');
      Names := Pages.Pages[1].Name;
      Pages.Pages[3].TabOrder := 0;
      Pages.Pages[2].BringToFront;
      Stream.Clear;
      Stream.WriteComponent(Pages);
      Stream.Position := 0;
      Stream.ReadComponent(Copy);
      for I := 0 to 3 do
        Check(Copy.Pages[I].Name = Pages.Pages[I].Name, 'Round trip changed tab order');
      Check(Copy.ActivePage.Name = Names, 'Round trip changed the active page');
    finally
      Copy.Free;
      Pages.Free;
      Stream.Free;
      Text.Free;
    end;
  end;
end;

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 5 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(20);
  end;
end;

function PrintWindow(AWnd: HWND; DC: HDC; Flags: UINT): BOOL; stdcall;
  external 'user32.dll' name 'PrintWindow';

procedure TestDemoThemeBackdrops(F: TPaletteDemoForm);
var
  Sheet, OriginalPage: TTestSheet;
  OriginalTheme, Kind: TDaisyThemeKind;

  function PagePixel: TAlphaColor;
  var
    Bitmap: TBitmap;
    X, Y: Integer;
{$IFDEF CONTAINERS_FMX}
    Data: TBitmapData;
{$ELSE}
    Color: TColor;
{$ENDIF}
  begin
{$IFDEF CONTAINERS_FMX}
    Bitmap := F.pcMain.MakeScreenshot;
{$ELSE}
    Bitmap := TBitmap.Create;
    Bitmap.SetSize(F.pcMain.Width, F.pcMain.Height);
    F.pcMain.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
    try
      X := Bitmap.Width div 2;
      Y := Bitmap.Height div 2;
{$IFDEF CONTAINERS_FMX}
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot read demo backdrop');
      try
        Result := Data.GetPixel(X, Y);
      finally
        Bitmap.Unmap(Data);
      end;
{$ELSE}
      Color := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
      Result := $FF000000 or ((Color and $FF) shl 16) or
        (Color and $FF00) or ((Color shr 16) and $FF);
{$ENDIF}
    finally
      Bitmap.Free;
    end;
  end;

  function FormPixel: TAlphaColor;
  var
    Wnd: HWND;
    Bounds: TRect;
    WindowDC, DC: HDC;
    Capture: HBITMAP;
    Previous: HGDIOBJ;
    Sample: COLORREF;
  begin
{$IFDEF CONTAINERS_FMX}
    Wnd := FormToHWND(F);
{$ELSE}
    Wnd := F.Handle;
{$ENDIF}
    Check(GetClientRect(Wnd, Bounds), 'Cannot measure demo form');
    WindowDC := GetDC(Wnd);
    Check(WindowDC <> 0, 'Cannot access demo form');
    try
      DC := CreateCompatibleDC(WindowDC);
      Check(DC <> 0, 'Cannot create demo form capture context');
      try
        Capture := CreateCompatibleBitmap(WindowDC, Bounds.Width, Bounds.Height);
        Check(Capture <> 0, 'Cannot create demo form capture');
        try
          Previous := SelectObject(DC, Capture);
          try
            Check(PrintWindow(Wnd, DC, 3), 'Cannot capture demo form');
            Sample := GetPixel(DC, Bounds.Width - 16, 8);
            Check(Sample <> CLR_INVALID, 'Cannot read demo form backdrop');
            Result := $FF000000 or ((Sample and $FF) shl 16) or
              (Sample and $FF00) or ((Sample shr 16) and $FF);
          finally
            SelectObject(DC, Previous);
          end;
        finally
          DeleteObject(Capture);
        end;
      finally
        DeleteDC(DC);
      end;
    finally
      ReleaseDC(Wnd, WindowDC);
    end;
  end;

begin
  OriginalTheme := DaisyThemes.Current;
  OriginalPage := F.pcMain.ActivePage;
  Sheet := TTestSheet.Create(F);
  try
    Sheet.Parent := F.pcMain;
    F.pcMain.ActivePage := Sheet;
    for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
    begin
      F.Styler.ApplyTheme(Kind);
      Pump;
      Check(FormPixel = DaisyGetTheme(Kind).Base200,
        'Demo form did not render Base-200: ' + DaisyThemeCaption(Kind));
      Check(PagePixel = DaisyGetTheme(Kind).Base200,
        'Demo page did not render Base-200: ' + DaisyThemeCaption(Kind));
      F.pcMain.ActivePage := nil;
      Pump;
      Check(PagePixel = DaisyGetTheme(Kind).Base200,
        'Empty page control did not render Base-200: ' + DaisyThemeCaption(Kind));
      F.pcMain.ActivePage := Sheet;
    end;
  finally
    F.pcMain.ActivePage := OriginalPage;
    Sheet.Free;
    F.Styler.ApplyTheme(OriginalTheme);
    Pump;
  end;
end;

procedure TestPageOrderStreaming(F: TPaletteDemoForm);
var
  Pages, Copy: TTestPages;
  Sheet: TTestSheet;
  Stream: TMemoryStream;
  I: Integer;
begin
  System.Classes.RegisterClasses([TTestPages, TTestSheet]);
  Pages := TTestPages.Create(F);
  Copy := TTestPages.Create(F);
  Stream := TMemoryStream.Create;
  try
    Pages.Parent := F;
    Copy.Parent := F;
    for I := 0 to 2 do
    begin
      Sheet := TTestSheet.Create(Pages);
      Sheet.Name := 'Sheet' + IntToStr(I);
      Sheet.Parent := Pages;
    end;
    Pages.Pages[2].PageIndex := 0;
    Pages.ActivePage := Pages.Pages[1];
    Pages.Pages[2].BringToFront;
    Stream.WriteComponent(Pages);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check((Copy.PageCount = 3) and (Copy.Pages[0].Name = 'Sheet2') and
      (Copy.Pages[1].Name = 'Sheet0') and (Copy.Pages[2].Name = 'Sheet1'),
      'Saving the page control replaced tab order with window Z-order');
    Check(Copy.ActivePageIndex = 1, 'Saving changed the active tab');
  finally
    Stream.Free;
    Copy.Free;
    Pages.Free;
  end;
end;

procedure Capture(F: TPaletteDemoForm; const Name: string);
var
  Bitmap: TBitmap;
{$IFNDEF CONTAINERS_FMX}
  PNG: TPNGImage;
{$ENDIF}
begin
{$IFDEF CONTAINERS_FMX}
  Bitmap := F.pcMain.MakeScreenshot;
  try
    Bitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + Name + '.png');
  finally
    Bitmap.Free;
  end;
{$ELSE}
  Bitmap := TBitmap.Create;
  PNG := TPNGImage.Create;
  try
    Bitmap.SetSize(F.ClientWidth, F.ClientHeight);
    F.PaintTo(Bitmap.Canvas, 0, 0);
    PNG.Assign(Bitmap);
    PNG.SaveToFile(ExtractFilePath(ParamStr(0)) + Name + '.png');
  finally
    PNG.Free;
    Bitmap.Free;
  end;
{$ENDIF}
end;

{$IFDEF CONTAINERS_DISPLAY}
procedure TestCardSurfaces(F: TPaletteDemoForm);
const
  Themes: array[0..1] of TDaisyThemeKind = (dtCorporate, dtDark);
  Base100: array[0..1] of TAlphaColor = ($FFFFFFFF, $FF1D232A);
  Base200: array[0..1] of TAlphaColor = ($FFE8E8E8, $FF191E24);
  DefaultCard: array[0..1] of TAlphaColor = ($FFFFFFFF, $FF32383F);
var
  OriginalTheme: TDaisyThemeKind;
  OriginalPage: TTestSheet;
  I: Integer;
  Pixel, CardPixel: TAlphaColor;

  function Luminance(AColor: TAlphaColor): Double;
    function Channel(AValue: Byte): Double;
    begin
      Result := AValue / 255;
      if Result <= 0.04045 then
        Result := Result / 12.92
      else
        Result := Power((Result + 0.055) / 1.055, 2.4);
    end;
  begin
    Result := 0.2126 * Channel((AColor shr 16) and $FF) +
      0.7152 * Channel((AColor shr 8) and $FF) +
      0.0722 * Channel(AColor and $FF);
  end;

  function SurfacePixel(C: TBackdropControl; AX, AY: Integer): TAlphaColor;
  var
    Bitmap: TBitmap;
    X, Y: Integer;
{$IFDEF CONTAINERS_FMX}
    Data: TBitmapData;
{$ELSE}
    Color: TColor;
{$ENDIF}
  begin
{$IFDEF CONTAINERS_FMX}
    Bitmap := C.MakeScreenshot;
{$ELSE}
    Bitmap := TBitmap.Create;
    Bitmap.SetSize(C.Width, C.Height);
    C.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
    try
      X := Trunc(AX * Bitmap.Width / C.Width);
      Y := Trunc(AY * Bitmap.Height / C.Height);
{$IFDEF CONTAINERS_FMX}
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot read Card surface pixels');
      try
        Result := Data.GetPixel(X, Y);
      finally
        Bitmap.Unmap(Data);
      end;
{$ELSE}
      Color := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
      Result := $FF000000 or ((Color and $FF) shl 16) or
        (Color and $FF00) or ((Color shr 16) and $FF);
{$ENDIF}
    finally
      Bitmap.Free;
    end;
  end;

begin
  OriginalTheme := DaisyThemes.Current;
  OriginalPage := F.pcMain.ActivePage;
  try
    Check(F.tabCard.Base200Background, 'Card tab must use Base-200');
    F.pcMain.ActivePage := F.tabCard;
    for I := Low(Themes) to High(Themes) do
    begin
      F.Styler.ApplyTheme(Themes[I]);
      Pump;
      Pixel := SurfacePixel(F.pcMain, 1000, 350);
      Check(Pixel = Base200[I], 'Card tab canvas is not Base-200: ' + IntToHex(Pixel, 8));
      CardPixel := SurfacePixel(F.b1_cardDefault, 20, 160);
      Check(CardPixel = DefaultCard[I], 'Default card surface changed unexpectedly');
      if Themes[I] = dtDark then
        Check((Luminance(CardPixel) + 0.05) / (Luminance(Pixel) + 0.05) >= 1.4,
          'Dark default card has insufficient canvas contrast');
      Check(SurfacePixel(F.b1_cardBordered, 20, 160) = Base100[I], 'Bordered card is not Base-100');
      Check(SurfacePixel(F.b1_cardPrimary, 20, 160) = DaisyGetTheme(Themes[I]).Primary,
        'Primary card colour changed');
    end;
    F.b1_cardDefault.ThemeKind := dtCorporate;
    Pump;
    Check(SurfacePixel(F.b1_cardDefault, 20, 160) = DefaultCard[0],
      'Explicit Corporate card did not retain Base-100');
    F.b1_cardDefault.ThemeKind := dtDark;
    Pump;
    Check(SurfacePixel(F.b1_cardDefault, 20, 160) = DefaultCard[1],
      'Explicit Dark card did not use the lighter surface');
  finally
    F.b1_cardDefault.ThemeKind := dtInherit;
    F.pcMain.ActivePage := OriginalPage;
    F.Styler.ApplyTheme(OriginalTheme);
    Pump;
  end;
end;
{$ENDIF}

{$IFDEF CONTAINERS_FEEDBACK}
procedure TestFeedbackProgress(F: TPaletteDemoForm);
begin
  F.pcMain.ActivePage := F.tabProgress;
  F.b4_prgLive.Value := 25;
  F.b4_radLive.Value := 25;
  Pump;
  F.b4_btnProgAdd.Click;
  Pump;
  Check((F.b4_prgLive.Value = 35) and (F.b4_radLive.Value = 35),
    Format('Progress Add button did not update both indicators: linear=%g radial=%g action=%s enabled=%s',
      [F.b4_prgLive.Value, F.b4_radLive.Value, BoolToStr(F.b4_btnProgAdd.Action = F.b4_actProgAdd, True),
       BoolToStr(F.b4_btnProgAdd.Enabled, True)]));
  F.b4_btnProgReset.Click;
  Pump;
  Check((F.b4_prgLive.Value = 0) and (F.b4_radLive.Value = 0),
    'Progress Reset button did not reset both indicators');
  F.pcMain.ActivePage := F.tabRadialprogress;
  F.btnRadialAdd.Click;
  Pump;
  Check((F.b4_prgLive.Value = 10) and (F.b4_radLive.Value = 10),
    'Radial Add button did not update both indicators');
  F.btnRadialReset.Click;
  Pump;
  Check((F.b4_prgLive.Value = 0) and (F.b4_radLive.Value = 0),
    'Radial Reset button did not reset both indicators');
  F.b4_prgLive.Value := F.b4_prgLive.Max;
  F.btnRadialAdd.Click;
  Pump;
  Check((F.b4_prgLive.Value = F.b4_prgLive.Min) and
    (F.b4_radLive.Value = F.b4_prgLive.Min), 'Progress Add did not wrap at maximum');
end;
{$ENDIF}

{$IFNDEF CONTAINERS_PAGES}
{$IFNDEF CONTAINERS_DISPLAY}
procedure TestBackdrop(F: TPaletteDemoForm);
var
  OriginalTheme: TDaisyThemeKind;
  OriginalPage: TTestSheet;
  OriginalFormBackdrop, OriginalIndicatorBackdrop, OriginalStyleForm: Boolean;
  BorderInset: Single;

  function SurfacePixel(C: TBackdropControl; AX: Single = -1; AY: Single = -1;
    const ASnapshot: string = ''): TAlphaColor;
  var
    Bitmap: TBitmap;
    X, Y: Integer;
{$IFDEF CONTAINERS_FMX}
    Data: TBitmapData;
{$ELSE}
    Color: TColor;
{$ENDIF}
  begin
{$IFDEF CONTAINERS_FMX}
    Bitmap := C.MakeScreenshot;
{$ELSE}
    Bitmap := TBitmap.Create;
    Bitmap.SetSize(C.Width, C.Height);
    C.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
    try
      if ASnapshot <> '' then
        Bitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + ASnapshot + '.bmp');
      if AX < 0 then AX := C.Width - 16;
      if AY < 0 then AY := C.Height - 16;
      X := Trunc(AX * Bitmap.Width / C.Width);
      Y := Trunc(AY * Bitmap.Height / C.Height);
{$IFDEF CONTAINERS_FMX}
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot read backdrop pixels');
      try
        Result := Data.GetPixel(X, Y);
      finally
        Bitmap.Unmap(Data);
      end;
{$ELSE}
      Color := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
      Result := $FF000000 or ((Color and $FF) shl 16) or
        (Color and $FF00) or ((Color shr 16) and $FF);
{$ENDIF}
    finally
      Bitmap.Free;
    end;
  end;

  function FormBackdropPixel(ATitleBar: Boolean = False;
    AForm: TPaletteDemoForm = nil): TAlphaColor;
  var
    Wnd: HWND;
    Bounds: TRect;
    WindowDC, DC: HDC;
    Bitmap: HBITMAP;
    Previous: HGDIOBJ;
    Color: COLORREF;
    Flags: UINT;
    X, Y: Integer;
  begin
    if AForm = nil then AForm := F;
{$IFDEF CONTAINERS_FMX}
    Wnd := FormToHWND(AForm);
{$ELSE}
    Wnd := AForm.Handle;
{$ENDIF}
    Flags := 3;
    if ATitleBar then
    begin
      Check(GetWindowRect(Wnd, Bounds), 'Cannot measure native caption');
      Flags := 2;
    end
    else
      Check(GetClientRect(Wnd, Bounds), 'Cannot measure form backdrop');
    WindowDC := GetDC(Wnd);
    Check(WindowDC <> 0, 'Cannot access form backdrop');
    try
      DC := CreateCompatibleDC(WindowDC);
      Check(DC <> 0, 'Cannot create backdrop capture context');
      try
        Bitmap := CreateCompatibleBitmap(WindowDC, Bounds.Width, Bounds.Height);
        Check(Bitmap <> 0, 'Cannot create backdrop capture');
        try
          Previous := SelectObject(DC, Bitmap);
          try
            Check(PrintWindow(Wnd, DC, Flags), 'Cannot capture rendered form backdrop');
            X := Bounds.Width - 16;
            Y := 8;
            if ATitleBar then
            begin
              X := Bounds.Width div 2;
              Y := 15;
            end;
            Color := GetPixel(DC, X, Y);
            Check(Color <> CLR_INVALID, 'Cannot read form backdrop pixel');
            Result := $FF000000 or ((Color and $FF) shl 16) or
              (Color and $FF00) or ((Color shr 16) and $FF);
          finally
            SelectObject(DC, Previous);
          end;
        finally
          DeleteObject(Bitmap);
        end;
      finally
        DeleteDC(DC);
      end;
    finally
      ReleaseDC(Wnd, WindowDC);
    end;
  end;

  procedure CheckCaptionConsistency;
  var
    Fresh: TPaletteDemoForm;
    SystemCaption: TAlphaColor;
  begin
    if not TOSVersion.Check(10) or (TOSVersion.Build < 22000) then
    begin
      Writeln('SKIP native caption colour checks: Windows 11 required');
      Exit;
    end;
    Check(FormBackdropPixel(True) = $FFE8E8E8, 'Themed caption does not match the form canvas');
    F.chkTitleBar.Checked := False;
    Pump;
    SystemCaption := FormBackdropPixel(True);
    F.chkTitleBar.Checked := True;
    Pump;
    Check(FormBackdropPixel(True) = $FFE8E8E8, 'Title-bar toggle restored the wrong surface');
    F.chkTitleBar.Checked := False;
    Pump;
    Check(FormBackdropPixel(True) = SystemCaption, 'Title-bar opt-out did not round-trip');
    F.chkTitleBar.Checked := True;
    Fresh := TPaletteDemoForm.Create(nil);
    try
      Fresh.Styler.ApplyTheme(dtCorporate);
      Fresh.pcMain.ActivePage := Fresh.tabPanel;
      Pump;
      Fresh.Show;
      Pump;
      Check(FormBackdropPixel(True, Fresh) = $FFE8E8E8, 'Initial caption missed the selected form canvas');
      Fresh.pcMain.ActivePage := Fresh.tabIndicator;
      Pump;
      Check(FormBackdropPixel(True, Fresh) = $FFE8E8E8, 'Creating indicator windows reset the caption');
      Fresh.Styler.Base200Background := False;
      Pump;
      Check(FormBackdropPixel(True, Fresh) = $FFFFFFFF, 'Caption opt-out did not retain Base-100');
      Check(FormBackdropPixel(True) = $FFE8E8E8, 'One form changed another form caption surface');
      Fresh.Styler.ApplyTheme(dtDark);
      Pump;
      Check(FormBackdropPixel(True, Fresh) = $FF1D232A, 'Default Dark caption surface changed');
      Fresh.Styler.Base200Background := True;
      Pump;
      Check(FormBackdropPixel(True, Fresh) = $FF191E24, 'Dark caption did not follow the form canvas');
      Fresh.pcMain.ActivePage := Fresh.tabTitlebarpanel;
      Pump;
      Check(SurfacePixel(Fresh.b1_tbpMain, 800, 10) = $FF1D232A,
        'Standalone title-bar container did not retain Base-100');
{$IFDEF CONTAINERS_FMX}
      Fresh.BorderStyle := TFmxFormBorderStyle.None;
      Pump;
      Check(SurfacePixel(Fresh.b1_tbpMain, 800, 10) = $FF191E24,
        'Replacement title-bar chrome did not follow the form canvas');
{$ELSE}
      Fresh.CustomTitleBar.Control := Fresh.b1_tbpMain;
      Fresh.CustomTitleBar.Enabled := True;
      Fresh.b1_tbpMain.ApplyTheme;
      Pump;
      Check(SurfacePixel(Fresh.b1_tbpMain, 800, 10) = $FF191E24,
        'Attached title-bar chrome did not follow the form canvas');
{$ENDIF}
    finally
      Fresh.Free;
      F.chkTitleBar.Checked := True;
      F.Styler.ApplyTheme(dtCorporate);
    end;
  end;

  procedure CheckIndicatorSurfaces;
  var
    Content: TBackdropControl;
  begin
    F.pcMain.ActivePage := F.tabIndicator;
    Pump;
    for Content in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
      F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
      F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
    begin
      Check(SurfacePixel(Content) = $FFFFFFFF,
        Content.Name + ': indicator content does not match the Base-100 panel surface');
      Check(SurfacePixel(Content, Content.Width / 2, 0) = $FFD1D1D1,
        Content.Name + ': Corporate indicator content has no neutral boundary');
      Check(SurfacePixel(Content, Content.Width / 2, BorderInset) = $FFFFFFFF,
        Content.Name + ': indicator border is thicker than one pixel');
    end;
    F.pcMain.ActivePage := F.tabPanel;
  end;

  procedure CheckJoinBoundaries;
  var
    Kind: TDaisyThemeKind;
    Button: TBackdropControl;
    Border, Fill, FocusBorder: TAlphaColor;
    HoverFill, PressedFill: TAlphaColor;
    JoinInset: Single;
    ReferenceTheme: TDaisyTheme;
    Keys, TabKeys: TKeyboardState;
{$IFDEF CONTAINERS_FMX}
    DisabledBitmap: TBitmap;
{$ENDIF}
  begin
    F.pcMain.ActivePage := F.tabJoin;
    try
      for Kind in [dtLight, dtCorporate, dtDark, dtCupcake, dtDracula, dtPastel, dtWireframe, dtCmyk, dtWinter, dtNord, dtSilk, dtBumblebee, dtHalloween, dtGarden, dtForest, dtLofi] do
      begin
        F.Styler.ApplyTheme(Kind);
        Pump;
        JoinInset := BorderInset;
        if Kind in [dtPastel, dtSilk] then JoinInset := 2 * BorderInset;
        if Kind = dtLight then
        begin
          ReferenceTheme := DaisyGetTheme(dtLight);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF8F8F8) and
            (ReferenceTheme.Base300 = $FFEEEEEE),
            'Light base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF8F8F8) and (SurfacePixel(F.pcMain) = $FFF8F8F8),
            'Light form and page canvases must use Base-200');
          if TOSVersion.Check(10) and (TOSVersion.Build >= 22000) then
            Check(FormBackdropPixel(True) = $FFF8F8F8, 'Light caption must follow the form canvas');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          Check(SurfacePixel(F.b1_pnlBadge) = $FFFFFFFF, 'Light Indicator content must retain Base-100');
          Check((SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 0) = $FFEEEEEE) and
            (SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, BorderInset) = $FFFFFFFF),
            'Light Indicator content boundary must remain one pixel');
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD1D1D1;
          Fill := $FFF8F8F8;
          FocusBorder := $FF18181B;
        end
        else if Kind = dtCorporate then
        begin
          Border := $FFD1D1D1;
          Fill := $FFE8E8E8;
          FocusBorder := $FF181A2A;
        end
        else if Kind = dtDark then
        begin
          Border := $FF464E55;
          Fill := $FF191E24;
          FocusBorder := $FFECF9FF;
        end
        else if Kind = dtCupcake then
        begin
          ReferenceTheme := DaisyGetTheme(dtCupcake);
          Check((ReferenceTheme.Base100 = $FFFAF7F5) and
            (ReferenceTheme.Base200 = $FFEFEAE6) and (ReferenceTheme.Base300 = $FFE6E2DF),
            'Cupcake base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFEFEAE6) and (SurfacePixel(F.pcMain) = $FFEFEAE6),
            'Cupcake form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          Check(SurfacePixel(F.b1_pnlBadge) = $FFFAF7F5, 'Cupcake Indicator content must retain Base-100');
          Check((SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 0) = $FFE6E2DF) and
            (SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, BorderInset) = $FFFAF7F5),
            'Cupcake Indicator content boundary must remain one pixel');
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD0C9CE;
          Fill := $FFEFEAE6;
          FocusBorder := $FF291334;
        end
        else if Kind = dtDracula then
        begin
          ReferenceTheme := DaisyGetTheme(dtDracula);
          Check((ReferenceTheme.Base100 = $FF282A36) and
            (ReferenceTheme.Base200 = $FF232530) and (ReferenceTheme.Base300 = $FF1F202A) and
            (ReferenceTheme.BaseContent = $FFF8F8F3),
            'Dracula base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FF232530) and (SurfacePixel(F.pcMain) = $FF232530),
            'Dracula form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          Check(SurfacePixel(F.b1_pnlBadge) = $FF282A36, 'Dracula Indicator content must retain Base-100');
          Check((SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 0) = $FF52535C) and
            (SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, BorderInset) = $FF282A36),
            'Dracula Indicator content boundary must remain one pixel');
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FF52535C;
          Fill := $FF232530;
          FocusBorder := $FFF8F8F3;
        end
        else if Kind = dtPastel then
        begin
          ReferenceTheme := DaisyGetTheme(dtPastel);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF9FAFB) and
            (ReferenceTheme.Base300 = $FFE5E6E7) and (ReferenceTheme.BaseContent = $FF161616),
            'Pastel base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF9FAFB) and (SurfacePixel(F.pcMain) = $FFF9FAFB),
            'Pastel form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          Check(SurfacePixel(F.b1_pnlBadge) = $FFFFFFFF, 'Pastel Indicator content must retain Base-100');
          Check((SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 0) = $FFE5E6E7) and
            (SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 2 * BorderInset) = $FFFFFFFF),
            'Pastel Indicator content boundary or fill changed');
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := ReferenceTheme.BorderColor;
          Fill := $FFF9FAFB;
          FocusBorder := $FF161616;
        end
        else if Kind = dtWireframe then
        begin
          ReferenceTheme := DaisyGetTheme(dtWireframe);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF5F5F5) and
            (ReferenceTheme.Base300 = $FFEBEBEB) and (ReferenceTheme.BaseContent = $FF161616),
            'Wireframe base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF5F5F5) and (SurfacePixel(F.pcMain) = $FFF5F5F5),
            'Wireframe form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFFFFFFF, Button.Name + ': Wireframe Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFD0D0D0) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFFFFFFF),
              Button.Name + ': Wireframe Indicator must have a visible one-pixel boundary');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD0D0D0;
          Fill := $FFF5F5F5;
          FocusBorder := $FF161616;
        end
        else if Kind = dtCmyk then
        begin
          ReferenceTheme := DaisyGetTheme(dtCmyk);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFEEEEEE) and
            (ReferenceTheme.Base300 = $FFDEDEDE) and (ReferenceTheme.BaseContent = $FF161616),
            'CMYK base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFEEEEEE) and (SurfacePixel(F.pcMain) = $FFEEEEEE),
            'CMYK form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          Check(SurfacePixel(F.b1_pnlBadge) = $FFFFFFFF, 'CMYK Indicator content must retain Base-100');
          Check((SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, 0) = $FFDEDEDE) and
            (SurfacePixel(F.b1_pnlBadge, F.b1_pnlBadge.Width / 2, BorderInset) = $FFFFFFFF),
            'CMYK Indicator content boundary or fill changed');
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD0D0D0;
          Fill := $FFEEEEEE;
          FocusBorder := $FF161616;
        end
        else if Kind = dtWinter then
        begin
          ReferenceTheme := DaisyGetTheme(dtWinter);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF2F7FE) and
            (ReferenceTheme.Base300 = $FFE3E9F4) and (ReferenceTheme.BaseContent = $FF394E6A),
            'Winter base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF2F7FE) and (SurfacePixel(F.pcMain) = $FFF2F7FE),
            'Winter form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFFFFFFF, Button.Name + ': Winter Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFD7DCE1) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFFFFFFF),
              Button.Name + ': Winter Indicator must have a visible one-pixel boundary');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD7DCE1;
          Fill := $FFF2F7FE;
          FocusBorder := $FF394E6A;
        end
        else if Kind = dtNord then
        begin
          ReferenceTheme := DaisyGetTheme(dtNord);
          Check((ReferenceTheme.Base100 = $FFECEFF4) and (ReferenceTheme.Base200 = $FFE5E9F0) and
            (ReferenceTheme.Base300 = $FFD8DEE9) and (ReferenceTheme.BaseContent = $FF2E3440),
            'Nord base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFE5E9F0) and (SurfacePixel(F.pcMain) = $FFE5E9F0),
            'Nord form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFECEFF4, Button.Name + ': Nord Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFC6CAD0) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFECEFF4),
              Button.Name + ': Nord Indicator must have a visible one-pixel boundary');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFC6CAD0;
          Fill := $FFE5E9F0;
          FocusBorder := $FF2E3440;
        end
        else if Kind = dtSilk then
        begin
          ReferenceTheme := DaisyGetTheme(dtSilk);
          Check((ReferenceTheme.Base100 = $FFF7F5F3) and (ReferenceTheme.Base200 = $FFF3EDE9) and
            (ReferenceTheme.Base300 = $FFE2DDD9) and (ReferenceTheme.BaseContent = $FF4B4743),
            'Silk base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF3EDE9) and (SurfacePixel(F.pcMain) = $FFF3EDE9),
            'Silk form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFF7F5F3, Button.Name + ': Silk Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFD5D2D0) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFD5D2D0) and
              (SurfacePixel(Button, Button.Width / 2, 2 * BorderInset) = $FFF7F5F3),
              Button.Name + ': Silk Indicator must have a visible two-pixel boundary');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD5D2D0;
          Fill := $FFF3EDE9;
          FocusBorder := $FF4B4743;
        end
        else if Kind = dtBumblebee then
        begin
          ReferenceTheme := DaisyGetTheme(dtBumblebee);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF5F5F5) and
            (ReferenceTheme.Base300 = $FFE4E4E4) and (ReferenceTheme.BaseContent = $FF161616),
            'Bumblebee base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF5F5F5) and (SurfacePixel(F.pcMain) = $FFF5F5F5),
            'Bumblebee form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFFFFFFF, Button.Name + ': Bumblebee Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFD0D0D0) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFFFFFFF),
              Button.Name + ': Bumblebee Indicator must have a visible one-pixel boundary');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFD0D0D0;
          Fill := $FFF5F5F5;
          FocusBorder := $FF161616;
        end
        else if Kind = dtHalloween then
        begin
          ReferenceTheme := DaisyGetTheme(dtHalloween);
          Check((ReferenceTheme.Base100 = $FF1B1816) and (ReferenceTheme.Base200 = $FF0A0908) and
            (ReferenceTheme.Base300 = $FF000000) and (ReferenceTheme.BaseContent = $FFCDCDCD),
            'Halloween base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FF0A0908) and (SurfacePixel(F.pcMain) = $FF0A0908),
            'Halloween form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FF1B1816, Button.Name + ': Halloween Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FF3F3C3B) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FF1B1816),
              Button.Name + ': Halloween Indicator boundary or fill changed');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FF3F3C3B;
          Fill := $FF0A0908;
          FocusBorder := $FFCDCDCD;
        end
        else if Kind = dtGarden then
        begin
          ReferenceTheme := DaisyGetTheme(dtGarden);
          Check((ReferenceTheme.Base100 = $FFE9E7E7) and (ReferenceTheme.Base200 = $FFD3D2D2) and
            (ReferenceTheme.Base300 = $FFBEBDBD) and (ReferenceTheme.BaseContent = $FF100F0F),
            'Garden base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFD3D2D2) and (SurfacePixel(F.pcMain) = $FFD3D2D2),
            'Garden form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFE9E7E7, Button.Name + ': Garden Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFBEBDBD) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFE9E7E7),
              Button.Name + ': Garden Indicator boundary or fill changed');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFBEBDBD;
          Fill := $FFD3D2D2;
          FocusBorder := $FF100F0F;
        end
        else if Kind = dtForest then
        begin
          ReferenceTheme := DaisyGetTheme(dtForest);
          Check((ReferenceTheme.Base100 = $FF1B1716) and (ReferenceTheme.Base200 = $FF161212) and
            (ReferenceTheme.Base300 = $FF110D0D) and (ReferenceTheme.BaseContent = $FFCAC9C9),
            'Forest base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FF161212) and (SurfacePixel(F.pcMain) = $FF161212),
            'Forest form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FF1B1716, Button.Name + ': Forest Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FF3E3B3A) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FF1B1716),
              Button.Name + ': Forest Indicator boundary or fill changed');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FF3E3B3A;
          Fill := $FF161212;
          FocusBorder := $FFCAC9C9;
        end
        else
        begin
          ReferenceTheme := DaisyGetTheme(dtLofi);
          Check((ReferenceTheme.Base100 = $FFFFFFFF) and (ReferenceTheme.Base200 = $FFF5F5F5) and
            (ReferenceTheme.Base300 = $FFEBEBEB) and (ReferenceTheme.BaseContent = $FF000000),
            'Lofi base colours differ from the daisyUI 5.8.3 swatches');
          Check((FormBackdropPixel = $FFF5F5F5) and (SurfacePixel(F.pcMain) = $FFF5F5F5),
            'Lofi form and page canvases must use Base-200');
          F.pcMain.ActivePage := F.tabIndicator;
          Pump;
          for Button in TArray<TBackdropControl>.Create(F.b1_pnlBadge, F.b1_pnlStatus,
            F.b1_pnlButton, F.b1_pnlLarge, F.b1_pnlNew, F.b1_pnlP1, F.b1_pnlP2,
            F.b1_pnlP3, F.b1_pnlP4, F.b1_pnlP5, F.b1_pnlP6) do
          begin
            Check(SurfacePixel(Button) = $FFFFFFFF, Button.Name + ': Lofi Indicator must retain Base-100');
            Check((SurfacePixel(Button, Button.Width / 2, 0) = $FFCCCCCC) and
              (SurfacePixel(Button, Button.Width / 2, BorderInset) = $FFFFFFFF),
              Button.Name + ': Lofi Indicator boundary or fill changed');
          end;
          F.pcMain.ActivePage := F.tabJoin;
          Pump;
          Border := $FFCCCCCC;
          Fill := $FFF5F5F5;
          FocusBorder := $FF000000;
        end;
        for Button in TArray<TBackdropControl>.Create(F.btnJoinH1, F.btnJoinH2,
          F.btnJoinH3, F.btnJoinV1, F.btnJoinV2, F.btnJoinV3,
          F.btnJoinR1, F.btnJoinR2, F.btnJoinR3) do
        begin
          Check(SurfacePixel(Button, Button.Width / 2, 0) = Border,
            Button.Name + ': neutral Join boundary is not distinguishable from its canvas');
          if Kind in [dtPastel, dtSilk] then
            Check(SurfacePixel(Button, Button.Width / 2, BorderInset) = Border,
              Button.Name + ': boundary must retain its two-pixel width');
          Check(SurfacePixel(Button, Button.Width / 2, JoinInset) = Fill,
            DaisyThemeCaption(Kind) + ' ' + Button.Name + ': neutral boundary changed the fill or became thicker (' +
            IntToHex(SurfacePixel(Button, Button.Width / 2, JoinInset), 8) + ')');
        end;
{$IFDEF CONTAINERS_FMX}
        TStateControl(F.btnJoinV2).DoMouseEnter;
{$ELSE}
        F.btnJoinV2.Perform(CM_MOUSEENTER, 0, 0);
{$ENDIF}
        Pump;
        HoverFill := SurfacePixel(F.btnJoinV2, 16, F.btnJoinV2.Height / 2,
          'Join-' + DaisyThemeCaption(Kind) + '-hover');
        Check(SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, 0) = Border,
          'Hover changed the approved neutral Join boundary');
        F.btnJoinV2.SetFocus;
        TStateControl(F.btnJoinV2).MouseDown(TMouseButton.mbLeft, [], 16, 16);
        Pump;
        PressedFill := SurfacePixel(F.btnJoinV2, 16, F.btnJoinV2.Height / 2,
          'Join-' + DaisyThemeCaption(Kind) + '-pressed');
        TStateControl(F.btnJoinV2).MouseUp(TMouseButton.mbLeft, [], 16, 16);
        Pump;
        Check(SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, 0) = Border,
          DaisyThemeCaption(Kind) + ': mouse click left a keyboard-focus boundary');
        if Kind in [dtPastel, dtSilk] then
          Check(SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, BorderInset) = Border,
            DaisyThemeCaption(Kind) + ' mouse click changed the second boundary pixel');
{$IFDEF CONTAINERS_FMX}
        TStateControl(F.btnJoinV2).DoMouseLeave;
{$ELSE}
        F.btnJoinV2.Perform(CM_MOUSELEAVE, 0, 0);
{$ENDIF}
        F.selTheme.SetFocus;
        Pump;
        if Kind in [dtDark, dtDracula, dtHalloween, dtForest] then
        begin
          Check((TAlphaColorRec(HoverFill).R >= TAlphaColorRec(Fill).R + 16) and
            (TAlphaColorRec(HoverFill).G >= TAlphaColorRec(Fill).G + 16) and
            (TAlphaColorRec(HoverFill).B >= TAlphaColorRec(Fill).B + 16),
            'Dark-theme vertical Join hover does not visibly lighten the resting fill');
          Check((TAlphaColorRec(PressedFill).R >= TAlphaColorRec(HoverFill).R + 12) and
            (TAlphaColorRec(PressedFill).G >= TAlphaColorRec(HoverFill).G + 12) and
            (TAlphaColorRec(PressedFill).B >= TAlphaColorRec(HoverFill).B + 12),
            'Dark-theme vertical Join press is not distinct from hover');
        end
        else if Kind = dtCorporate then
          Check((HoverFill = $FFD8D8D8) and (PressedFill = $FFC8C8C8),
            'Join boundary correction changed Corporate interaction fills')
        else
          Check((TAlphaColorRec(HoverFill).R < TAlphaColorRec(Fill).R) and
            (TAlphaColorRec(PressedFill).R < TAlphaColorRec(HoverFill).R),
            'Light-theme Join hover and pressed fills must remain distinct');
        Check((SurfacePixel(F.btnJoinV2, 16, F.btnJoinV2.Height / 2,
          'Join-' + DaisyThemeCaption(Kind) + '-restored') = Fill) and
          (SurfacePixel(F.btnJoinV1, 16, F.btnJoinV1.Height / 2) = Fill) and
          (SurfacePixel(F.btnJoinV3, 16, F.btnJoinV3.Height / 2) = Fill),
          'Vertical Join hover leaked into resting or adjacent buttons');
        if Kind = dtCupcake then
        begin
          F.btnJoinV2.Enabled := False;
          try
            Pump;
            Check(SurfacePixel(F.btnJoinV2, 16, F.btnJoinV2.Height / 2) <> Fill,
              'Disabled Cupcake Join button must remain distinguishable from its enabled state');
{$IFDEF CONTAINERS_FMX}
            DisabledBitmap := F.pcMain.MakeScreenshot;
            try
              DisabledBitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + 'Join-Cupcake-disabled-page.bmp');
            finally
              DisabledBitmap.Free;
            end;
{$ENDIF}
          finally
            F.btnJoinV2.Enabled := True;
            Pump;
          end;
        end;
        Check(GetKeyboardState(Keys), 'Cannot save test thread keyboard state');
        TabKeys := Keys;
        TabKeys[VK_TAB] := TabKeys[VK_TAB] or $80;
        Check(SetKeyboardState(TabKeys), 'Cannot set test thread Tab state');
        try
          F.btnJoinH1.SetFocus;
        finally
          Check(SetKeyboardState(Keys), 'Cannot restore test thread keyboard state');
        end;
        Pump;
        Check(SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, 0) = FocusBorder,
          'Keyboard focus is not shown on the existing Join boundary');
        if Kind = dtPastel then
          Check(SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, BorderInset) = FocusBorder,
            'Pastel focused boundary must retain its two-pixel width');
        Check((SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, JoinInset) = Fill) and
          (SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, JoinInset + BorderInset) = Fill) and
          (SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, JoinInset + 2 * BorderInset) = Fill),
          'Focused neutral Join button acquired a second border');
        F.selTheme.SetFocus;
        Pump;
        Check(SurfacePixel(F.btnJoinH1, F.btnJoinH1.Width / 2, 0) = Border,
          'Leaving keyboard focus did not restore the normal boundary');
        if Kind = dtPastel then
        begin
          Check(GetKeyboardState(Keys), 'Cannot save test thread keyboard state');
          TabKeys := Keys;
          TabKeys[VK_TAB] := TabKeys[VK_TAB] or $80;
          Check(SetKeyboardState(TabKeys), 'Cannot set test thread Tab state');
          try
            F.btnJoinV2.SetFocus;
          finally
            Check(SetKeyboardState(Keys), 'Cannot restore test thread keyboard state');
          end;
          Pump;
          Check((SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, 0, 'Join-Pastel-vertical-focus') = FocusBorder) and
            (SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, BorderInset) = FocusBorder) and
            (SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, F.btnJoinV2.Height - BorderInset) = FocusBorder) and
            (SurfacePixel(F.btnJoinV2, F.btnJoinV2.Width / 2, F.btnJoinV2.Height - 2 * BorderInset) = FocusBorder),
            'Pastel vertical keyboard-focus boundary is not two pixels on both edges');
          F.selTheme.SetFocus;
          Pump;
        end;
      end;
      F.JoinResizeClick(F.btnJoinResize);
      Check(F.joinResponsive.IsVertical, 'Visible boundaries broke narrow Join layout');
      F.JoinResizeClick(F.btnJoinResize);
      Check(not F.joinResponsive.IsVertical, 'Visible boundaries broke wide Join layout');
      F.btnJoinChoice3.Click;
      Check(F.joinRadio.SelectedIndex = 2, 'Visible boundaries broke Join selection');
      F.edtJoinSearch.Text := 'Daisy';
      F.selJoinCategory.ItemIndex := 1;
      F.JoinSearchClick(F.btnJoinSearch);
{$IFDEF CONTAINERS_FMX}
      Check(Pos('Daisy in Books', F.lblJoinResult.Text) > 0, 'Join search event no longer works');
{$ELSE}
      Check(Pos('Daisy in Books', F.lblJoinResult.Caption) > 0, 'Join search event no longer works');
{$ENDIF}
    finally
      F.Styler.ApplyTheme(dtCorporate);
      F.pcMain.ActivePage := F.tabPanel;
    end;
  end;

  procedure CheckSilkColoredJoinStates;
  var
    Normal, Hover, Selected: TAlphaColor;
    PressedColors: TDaisyColors;
  begin
    F.Styler.ApplyTheme(dtSilk);
    F.pcMain.ActivePage := F.tabJoin;
    F.joinRadio.SelectedIndex := 0;
    Pump;
    Normal := SurfacePixel(F.btnJoinChoice2, 16, F.btnJoinChoice2.Height / 2);
    Selected := SurfacePixel(F.btnJoinChoice1, 16, F.btnJoinChoice1.Height / 2);
{$IFDEF CONTAINERS_FMX}
    TStateControl(F.btnJoinChoice2).DoMouseEnter;
{$ELSE}
    F.btnJoinChoice2.Perform(CM_MOUSEENTER, 0, 0);
{$ENDIF}
    Pump;
    Hover := SurfacePixel(F.btnJoinChoice2, 16, F.btnJoinChoice2.Height / 2);
    Check((TAlphaColorRec(Hover).R >= TAlphaColorRec(Normal).R + 16) and
      (TAlphaColorRec(Selected).R >= TAlphaColorRec(Hover).R + 16),
      'Silk primary Join hover and selected states must be visibly distinct');
{$IFDEF CONTAINERS_FMX}
    TStateControl(F.btnJoinChoice2).DoMouseLeave;
{$ELSE}
    F.btnJoinChoice2.Perform(CM_MOUSELEAVE, 0, 0);
{$ENDIF}
    F.btnJoinChoice3.Click;
    Pump;
    Check((F.joinRadio.SelectedIndex = 2) and
      (SurfacePixel(F.btnJoinChoice3, 16, F.btnJoinChoice3.Height / 2) = Selected) and
      (SurfacePixel(F.btnJoinChoice1, 16, F.btnJoinChoice1.Height / 2) = Normal),
      'Silk Join selected appearance must follow the chosen button');
    Check(TAlphaColorRec(TStateControl(F.btnJoinPill1).ColorsFor(dstHover).Background).R >= $1C + 16,
      'Silk secondary Join hover must be visible');
    PressedColors := TStateControl(F.btnJoinPill1).ColorsFor(dstPressed);
    Check((TAlphaColorRec(PressedColors.Background).R >= $1C + 32) and
      (PressedColors.Text = $FFFCA961),
      'Silk secondary pressed fill and text must remain distinct and legible');
  end;

  procedure CheckLofiColoredJoinStates;
  var
    Normal, Hover, Selected: TAlphaColor;
    Variant: TDaisyVariant;
    OriginalVariant: TDaisyVariant;
    NormalColors, HoverColors, PressedColors: TDaisyColors;
  begin
    F.Styler.ApplyTheme(dtLofi);
    F.pcMain.ActivePage := F.tabJoin;
    F.joinRadio.SelectedIndex := 0;
    Pump;
    Normal := SurfacePixel(F.btnJoinChoice2, 16, F.btnJoinChoice2.Height / 2);
    Selected := SurfacePixel(F.btnJoinChoice1, 16, F.btnJoinChoice1.Height / 2);
{$IFDEF CONTAINERS_FMX}
    TStateControl(F.btnJoinChoice2).DoMouseEnter;
{$ELSE}
    F.btnJoinChoice2.Perform(CM_MOUSEENTER, 0, 0);
{$ENDIF}
    Pump;
    Hover := SurfacePixel(F.btnJoinChoice2, 16, F.btnJoinChoice2.Height / 2);
    Check((TAlphaColorRec(Hover).R >= TAlphaColorRec(Normal).R + 16) and
      (TAlphaColorRec(Selected).R >= TAlphaColorRec(Hover).R + 16),
      'Lofi primary Join hover and selected states must be visibly distinct');
{$IFDEF CONTAINERS_FMX}
    TStateControl(F.btnJoinChoice2).DoMouseLeave;
{$ELSE}
    F.btnJoinChoice2.Perform(CM_MOUSELEAVE, 0, 0);
{$ENDIF}
    F.btnJoinChoice3.Click;
    Pump;
    Check((F.joinRadio.SelectedIndex = 2) and
      (SurfacePixel(F.btnJoinChoice3, 16, F.btnJoinChoice3.Height / 2) = Selected) and
      (SurfacePixel(F.btnJoinChoice1, 16, F.btnJoinChoice1.Height / 2) = Normal),
      'Lofi Join selected appearance must follow the chosen button');
    OriginalVariant := F.btnJoinPill1.Variant;
    try
      for Variant in [dvPrimary, dvSecondary, dvAccent, dvNeutral] do
      begin
        F.btnJoinPill1.Variant := Variant;
        NormalColors := TStateControl(F.btnJoinPill1).ColorsFor(dstNormal);
        HoverColors := TStateControl(F.btnJoinPill1).ColorsFor(dstHover);
        PressedColors := TStateControl(F.btnJoinPill1).ColorsFor(dstPressed);
        Check((TAlphaColorRec(HoverColors.Background).R >= TAlphaColorRec(NormalColors.Background).R + 16) and
          (TAlphaColorRec(PressedColors.Background).R >= TAlphaColorRec(HoverColors.Background).R + 16) and
          (HoverColors.Text = $FFFFFFFF) and (PressedColors.Text = $FFFFFFFF),
          'Lofi dark solid hover and pressed colours must be distinct and legible');
      end;
    finally
      F.btnJoinPill1.Variant := OriginalVariant;
    end;
  end;

begin
  BorderInset := 1;
{$IFNDEF CONTAINERS_FMX}
  BorderInset := MulDiv(1, F.PixelsPerInch, 96);
{$ENDIF}
  OriginalTheme := DaisyThemes.Current;
  OriginalPage := F.pcMain.ActivePage;
  OriginalFormBackdrop := F.Styler.Base200Background;
  OriginalIndicatorBackdrop := F.tabIndicator.Base200Background;
  OriginalStyleForm := F.Styler.StyleForm;
  try
    F.Styler.ApplyTheme(dtCorporate);
    F.pcMain.ActivePage := F.tabPanel;
    Pump;
    Check(F.tabPanel.Base200Background, 'Panel backdrop opt-in was not persisted');
    // Corporate daisyUI 5.8.3 reference, not values obtained from the theme implementation.
    Check(FormBackdropPixel = $FFE8E8E8, 'Corporate form canvas must use Base-200');
    Check(SurfacePixel(F.pcMain) = $FFE8E8E8, 'Corporate gallery must use Base-200');
    Check(SurfacePixel(F.b5_pnlPlain) = $FFFFFFFF, 'Backdrop changed the Base-100 panel');
    Check(SurfacePixel(F.b5_pnlPrimary) = $FF0082CE, 'Backdrop changed the primary variant');
    CheckJoinBoundaries;
    CheckSilkColoredJoinStates;
    CheckLofiColoredJoinStates;
    F.Styler.ApplyTheme(dtCorporate);
    F.pcMain.ActivePage := F.tabPanel;
    Pump;
    CheckCaptionConsistency;
    CheckIndicatorSurfaces;
    try
      F.Styler.StyleForm := False;
      F.Styler.Base200Background := False;
      Pump;
      Check(FormBackdropPixel = $FFE8E8E8, 'Backdrop option ignored StyleForm=False');
      F.Styler.StyleForm := True;
      Pump;
      Check(FormBackdropPixel = $FFFFFFFF, 'Form opt-out did not retain the Base-100 default');
      if TOSVersion.Check(10) and (TOSVersion.Build >= 22000) then
        Check(FormBackdropPixel(True) = $FFFFFFFF, 'Caption did not follow the form opt-out');
      Check(SurfacePixel(F.pcMain) = $FFE8E8E8, 'Form opt-out replaced the page backdrop');
      F.Styler.Base200Background := True;
      F.tabPanel.Base200Background := False;
      Pump;
      Check(SurfacePixel(F.pcMain) = $FFFFFFFF, 'Opt-out did not retain the Base-100 default');
      F.tabPanel.Base200Background := True;
      Pump;
      Check(SurfacePixel(F.pcMain) = $FFE8E8E8, 'Restoring the backdrop did not repaint');
      F.tabIndicator.Base200Background := False;
      F.pcMain.ActivePage := F.tabIndicator;
      Pump;
      Check(SurfacePixel(F.pcMain) = $FFFFFFFF, 'Backdrop leaked to a different page');
    finally
      F.tabPanel.Base200Background := True;
      F.tabIndicator.Base200Background := OriginalIndicatorBackdrop;
    end;
  finally
    F.pcMain.ActivePage := OriginalPage;
    F.Styler.Base200Background := OriginalFormBackdrop;
    F.Styler.StyleForm := OriginalStyleForm;
    F.Styler.ApplyTheme(OriginalTheme);
  end;
end;
{$ENDIF}
{$ENDIF}

var
  F: TPaletteDemoForm;
  I: Integer;
begin
  try
    Application.Initialize;
    F := TPaletteDemoForm.Create(nil);
    try
      TestThemeSelector(F);
      if ParamStr(1) <> '--theme-selector-only' then
      begin
      for I := 0 to F.ComponentCount - 1 do
        if F.Components[I] is TTestSheet then
          with TTestSheet(F.Components[I]) do
          begin
            Check((PageIndex = TabOrder) and (TDaisyControl(F.Components[I]).TabOrder = TabOrder),
              'Saved demo tab order disagrees with visible or keyboard order: ' + Name);
            Check(Base200Background, 'Demo tab does not use Base-200: ' + Name);
          end;
      Check(F.Styler.Base200Background, 'Demo form does not use Base-200');
{$IFNDEF CONTAINERS_PAGES}
      for I := 1 to F.pcMain.PageCount - 1 do
{$IFDEF CONTAINERS_FMX}
        Check(CompareText(F.pcMain.Pages[I - 1].Text, F.pcMain.Pages[I].Text) < 0,
{$ELSE}
        Check(CompareText(F.pcMain.Pages[I - 1].Caption, F.pcMain.Pages[I].Caption) < 0,
{$ENDIF}
          'Demo component tabs are not in alphabetical order');
{$IFDEF CONTAINERS_DISPLAY}
      Check((F.tabScrollBox.PageIndex = F.tabList.PageIndex + 1) and
        (F.tabStat.PageIndex = F.tabScrollBox.PageIndex + 1), 'ScrollBox tab placement');
      F.pcMain.ActivePage := F.tabScrollBox;
{$ELSE}
      Check((F.tabJoin.PageIndex = F.tabIndicator.PageIndex + 1) and
        (F.tabPanel.PageIndex = F.tabJoin.PageIndex + 1), 'Join tab placement');
      F.pcMain.ActivePage := F.tabJoin;
{$ENDIF}
{$ENDIF}
      F.Show;
      Pump;
      TestDemoThemeBackdrops(F);
{$IFDEF CONTAINERS_FEEDBACK}
      TestFeedbackProgress(F);
{$ENDIF}
{$IFNDEF CONTAINERS_PAGES}
{$IFNDEF CONTAINERS_DISPLAY}
      TestBackdrop(F);
{$ENDIF}
{$ENDIF}
{$IFNDEF CONTAINERS_BACKDROP}
      TestPageOrderStreaming(F);
      TestTabOrder(F, False);
      TestTabOrder(F, True);
      TestSavedTabOrder(F);
{$IFNDEF CONTAINERS_PAGES}
{$IFDEF CONTAINERS_DISPLAY}
      TestCardSurfaces(F);
      Check(F.edtScrollLast.Parent = F.scrollVertical.Content, 'Persisted vertical content parent');
      Check(F.pnlScrollCanvas.Parent = F.scrollBoth.Content, 'Persisted canvas parent');
      F.ScrollEndClick(F.btnScrollEnd);
      Check((F.scrollVertical.VertPosition > 0) and (F.scrollBoth.HorzPosition > 0) and
        (F.scrollBoth.VertPosition > 0), 'Demo End action did not scroll both examples');
      F.ScrollTopClick(F.btnScrollTop);
      Check((F.scrollVertical.VertPosition = 0) and (F.scrollBoth.HorzPosition = 0),
        'Demo reset did not reset positions');
      F.ScrollRevealClick(F.btnScrollReveal);
      Check(F.scrollVertical.VertPosition > 0, 'Demo Reveal did not reveal the final field');
      F.ScrollContentClick(F.btnScrollInside);
{$IFDEF CONTAINERS_FMX}
      Check(Pos('Click me', F.lblScrollPosition.Text) > 0, 'Demo child action');
{$ELSE}
      Check(Pos('Click me', F.lblScrollPosition.Caption) > 0, 'Demo child action');
{$ENDIF}
      F.ScrollTopClick(F.btnScrollTop);
      Pump;
      Capture(F, 'ScrollBox-Light');
      F.ScrollEndClick(F.btnScrollEnd);
      Pump;
      Capture(F, 'ScrollBox-End');
{$ELSE}
      Check(F.btnJoinH1.Parent = F.joinHorizontal, 'Join buttons are not persisted in the form');
      Check(F.btnJoinH2.JoinCorners = [], 'Middle button is still rounded');
      Check(F.edtJoinSearch.JoinCorners = [dcTopLeft, dcBottomLeft], 'Mixed input corner joining');
      Check(F.btnJoinSearch.JoinCorners = [dcTopRight, dcBottomRight], 'Nested button corner joining');
      for I := 1 to 5 do
      begin
        F.JoinResizeClick(F.btnJoinResize);
        Check(F.joinResponsive.IsVertical, 'Demo narrow responsive layout');
        F.JoinResizeClick(F.btnJoinResize);
        Check(not F.joinResponsive.IsVertical, 'Demo wide responsive layout');
      end;
      F.btnJoinChoice3.Click;
      Check(F.joinRadio.SelectedIndex = 2, 'Demo radio-style selection');
      F.edtJoinSearch.Text := 'Daisy';
      F.selJoinCategory.ItemIndex := 1;
      F.JoinSearchClick(F.btnJoinSearch);
{$IFDEF CONTAINERS_FMX}
      Check(Pos('Daisy in Books', F.lblJoinResult.Text) > 0, 'Demo mixed search');
{$ELSE}
      Check(Pos('Daisy in Books', F.lblJoinResult.Caption) > 0, 'Demo mixed search');
{$ENDIF}
      Pump;
      Capture(F, 'Join-Light');
{$ENDIF}
      F.Styler.ApplyTheme(dtDark);
      F.chkRTL.Checked := True;
      F.RTLChange(F.chkRTL);
      Pump;
{$IFDEF CONTAINERS_DISPLAY}
      F.ScrollTopClick(F.btnScrollTop);
      Capture(F, 'ScrollBox-Dark-RTL');
{$ELSE}
      F.joinHorizontal.LayoutItems;
      F.JoinResizeClick(F.btnJoinResize);
      Capture(F, 'Join-Dark-RTL');
{$ENDIF}
{$ENDIF}
{$ENDIF}
      end;
    finally
      F.Free;
    end;
    Writeln('PASS persisted container demo');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
