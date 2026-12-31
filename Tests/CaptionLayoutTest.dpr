program CaptionLayoutTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo, System.Math, Winapi.Windows,
{$IFDEF CAPTION_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, FMX.ActnList,
  Daisy.FMX.Control, Daisy.FMX.Button, Daisy.FMX.Badge, Daisy.FMX.Dropdown,
  Daisy.FMX.LoadingButton, Daisy.FMX.Loading, Daisy.FMX.CheckBox, Daisy.FMX.Radio, Daisy.FMX.Toggle,
  Daisy.FMX.ThemeController, Daisy.FMX.Pagination, Daisy.FMX.Range, Daisy.FMX.Alert,
  Daisy.FMX.Join, Daisy.FMX.ScrollBox,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Vcl.ActnList, Winapi.Messages,
  Daisy.VCL.Control, Daisy.VCL.Button, Daisy.VCL.Badge, Daisy.VCL.Dropdown,
  Daisy.VCL.LoadingButton, Daisy.VCL.Loading, Daisy.VCL.CheckBox, Daisy.VCL.Radio, Daisy.VCL.Toggle,
  Daisy.VCL.ThemeController, Daisy.VCL.Pagination, Daisy.VCL.Range, Daisy.VCL.Alert,
{$ENDIF}
  Daisy.Theme, Daisy.Theme.Controller, Daisy.Items, Daisy.Animation, Daisy.Aura,
  Daisy.SVG, Daisy.SVG.Animated;

type
  TCaptionAccess = class(TDaisyControl)
  public
    property WordWrap;
    property CaptionAlignment;
  end;
{$IFDEF CAPTION_FMX}
  TButton = TDaisyFmxButton;
  TBadge = TDaisyFmxBadge;
  TPagination = TDaisyFmxPagination;
  TRadio = TDaisyFmxRadio;
  TRange = TDaisyFmxRange;
  TAlert = TDaisyFmxAlert;
  TDropdown = TDaisyFmxDropdownMenu;
  TDropdownPopup = TDaisyFmxMenuPopup;
  TLoadingButton = TDaisyFmxLoadingButton;
  TLoading = TDaisyFmxLoading;
{$ELSE}
  TButton = TDaisyButton;
  TBadge = TDaisyBadge;
  TPagination = TDaisyPagination;
  TRadio = TDaisyRadio;
  TRange = TDaisyRange;
  TAlert = TDaisyAlert;
  TDropdown = TDaisyDropdownMenu;
  TDropdownPopup = TDaisyDropdownPopup;
  TLoadingButton = TDaisyLoadingButton;
  TLoading = TDaisyLoading;
{$ENDIF}

  TButtonAccess = class(TButton)
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
    procedure SimulateHover;
  end;

{$IFDEF CAPTION_FMX}
  TButtonMouse = class(TButton)
  public
    procedure DoublePress;
  end;
{$ENDIF}

  TDropdownAccess = class(TDropdown)
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
  end;

  TLoadingButtonAccess = class(TLoadingButton)
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
    procedure SimulateHover;
  end;

  TAlertAccess = class(TAlert)
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
  end;

  TActionCounts = class
    ActionCalls, ClickCalls: Integer;
    procedure ActionExecuted(Sender: TObject);
    procedure ButtonClicked(Sender: TObject);
  end;

{$IFDEF CAPTION_FMX}
  TFormMouseAccess = class(TForm);

  TDropdownInput = class(TDaisyFmxDropdownMenu)
    procedure Escape;
  end;

  TDropdownCounts = class
    Selections, OpenCalls, CloseCalls: Integer;
    procedure ItemSelected(Sender: TObject; AItem: TDaisyItem);
    procedure MenuOpened(Sender: TObject);
    procedure MenuClosed(Sender: TObject);
  end;

procedure TDropdownInput.Escape;
var
  Key: Word;
  KeyChar: WideChar;
begin
  Key := vkEscape;
  KeyChar := #0;
  KeyDown(Key, KeyChar, []);
end;

procedure TDropdownCounts.ItemSelected(Sender: TObject; AItem: TDaisyItem);
begin
  Inc(Selections);
end;

procedure TDropdownCounts.MenuOpened(Sender: TObject);
begin
  Inc(OpenCalls);
end;

procedure TDropdownCounts.MenuClosed(Sender: TObject);
begin
  Inc(CloseCalls);
end;
{$ENDIF}

procedure TActionCounts.ActionExecuted(Sender: TObject);
begin
  Inc(ActionCalls);
end;

procedure TActionCounts.ButtonClicked(Sender: TObject);
begin
  Inc(ClickCalls);
end;

{$IFDEF CAPTION_FMX}
procedure TButtonMouse.DoublePress;
begin
  MouseDown(TMouseButton.mbLeft, [ssLeft, ssDouble], 5, 5);
  MouseUp(TMouseButton.mbLeft, [], 5, 5);
end;
{$ENDIF}

function TAlertAccess.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

function TButtonAccess.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

procedure TButtonAccess.SimulateHover;
begin
{$IFDEF CAPTION_FMX}
  DoMouseEnter;
{$ELSE}
  Perform(CM_MOUSEENTER, 0, 0);
{$ENDIF}
end;

function TDropdownAccess.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

function TLoadingButtonAccess.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

procedure TLoadingButtonAccess.SimulateHover;
begin
{$IFDEF CAPTION_FMX}
  DoMouseEnter;
{$ELSE}
  Perform(CM_MOUSEENTER, 0, 0);
{$ENDIF}
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 5 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(10);
  end;
end;

{$IFDEF CAPTION_FMX}
procedure TestDropdownDismissal(Form: TForm);
var
  Dropdown: TDropdownInput;
  Other: TButton;
  Counts: TActionCounts;
  Selected: TDropdownCounts;
  Placement: TDaisyPlacement;

  procedure ClickAt(X, Y: Single);
  begin
    TFormMouseAccess(Form).MouseMove([], X, Y);
    TFormMouseAccess(Form).MouseDown(TMouseButton.mbLeft, [ssLeft], X, Y);
    TFormMouseAccess(Form).MouseUp(TMouseButton.mbLeft, [], X, Y);
    Pump;
  end;

begin
  Dropdown := TDropdownInput.Create(Form);
  Other := TButton.Create(Form);
  Counts := TActionCounts.Create;
  Selected := TDropdownCounts.Create;
  try
    Dropdown.Parent := Form;
    Dropdown.SetBounds(50, 100, 120, 40);
    Dropdown.Items.Add.Caption := 'First';
    Dropdown.Items.Add.Caption := 'Second';
    Dropdown.OnItemClick := Selected.ItemSelected;
    Dropdown.OnOpen := Selected.MenuOpened;
    Dropdown.OnClose := Selected.MenuClosed;
    Other.Parent := Form;
    Other.SetBounds(300, 100, 120, 40);
    Other.OnClick := Counts.ButtonClicked;
    for Placement in [dpBottomStart, dpBottomEnd, dpTopStart, dpRight] do
    begin
      Dropdown.Placement := Placement;
      ClickAt(100, 120);
      Check(Dropdown.IsOpen, 'Dropdown did not open');
      ClickAt(100, 120);
      Check(not Dropdown.IsOpen, 'Clicking the dropdown again did not dismiss it');
    end;
    Check(Selected.Selections = 0, 'Dismissing dropdown selected an item');
    Dropdown.Placement := dpBottomStart;
    ClickAt(100, 120);
    Check(Dropdown.IsOpen, 'Dropdown did not reopen');
    ClickAt(500, 300);
    Check(not Dropdown.IsOpen, 'Clicking outside did not dismiss dropdown');
    ClickAt(100, 120);
    ClickAt(350, 120);
    Check(not Dropdown.IsOpen, 'Clicking another control did not dismiss dropdown');
    Check(Counts.ClickCalls = 0, 'Outside dismissal activated a control behind the popup');
    ClickAt(350, 120);
    Check(Counts.ClickCalls = 1, 'Control behind dropdown did not work after dismissal');
    ClickAt(100, 120);
    Dropdown.Escape;
    Check(not Dropdown.IsOpen, 'Escape did not dismiss dropdown');
    ClickAt(100, 120);
    Other.SetFocus;
    Pump;
    Check(not Dropdown.IsOpen, 'Focus leaving dropdown did not dismiss it');
    ClickAt(100, 120);
    Form.ClientWidth := 700;
    Form.ClientHeight := 500;
    Pump;
    ClickAt(680, 480);
    Check(not Dropdown.IsOpen, 'Outside dismissal did not cover the resized form');
    Form.ClientWidth := 640;
    Form.ClientHeight := 480;
    Pump;
    ClickAt(100, 120);
    ClickAt(100, 160);
    Check(not Dropdown.IsOpen, 'Choosing a dropdown item did not close it');
    Check(Selected.Selections = 1, 'Choosing a dropdown item did not fire once');
    Check((Selected.OpenCalls = 10) and (Selected.CloseCalls = 10),
      'Dropdown open or close events were lost or duplicated');
    ClickAt(100, 120);
    Check(Dropdown.IsOpen, 'Dropdown did not reopen before destruction');
    FreeAndNil(Dropdown);
    ClickAt(350, 120);
    Check(Counts.ClickCalls = 2, 'Destroying an open dropdown left its dismiss layer active');
  finally
    Form.ClientWidth := 640;
    Form.ClientHeight := 480;
    Selected.Free;
    Counts.Free;
    Other.Free;
    Dropdown.Free;
  end;
end;
{$ENDIF}

procedure SetCaption(C: TDaisyControl; const S: string);
begin
{$IFDEF CAPTION_FMX}
  SetStrProp(C, 'Text', S);
{$ELSE}
  SetStrProp(C, 'Caption', S);
{$ENDIF}
end;

function Pixels(C: TDaisyControl): TArray<Cardinal>;
var
  Bitmap: TBitmap;
  X, Y: Integer;
{$IFDEF CAPTION_FMX}
  Data: TBitmapData;
{$ENDIF}
begin
  Pump;
{$IFDEF CAPTION_FMX}
  Bitmap := C.MakeScreenshot;
{$ELSE}
  Bitmap := TBitmap.Create;
  Bitmap.SetSize(C.Width, C.Height);
  C.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
  try
    Check((Bitmap.Width = Round(C.Width)) and (Bitmap.Height = Round(C.Height)),
      'Unexpected screenshot scale');
    SetLength(Result, Bitmap.Width * Bitmap.Height);
{$IFDEF CAPTION_FMX}
    Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot map caption screenshot');
    try
{$ENDIF}
      for Y := 0 to Bitmap.Height - 1 do
        for X := 0 to Bitmap.Width - 1 do
{$IFDEF CAPTION_FMX}
          Result[Y * Bitmap.Width + X] := Data.GetPixel(X, Y);
    finally
      Bitmap.Unmap(Data);
    end;
{$ELSE}
          Result[Y * Bitmap.Width + X] := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
{$ENDIF}
  finally
    Bitmap.Free;
  end;
end;

function InkBounds(C: TDaisyControl; const S: string): TRect;
var
  Blank, Text: TArray<Cardinal>;
  X, Y, W: Integer;
begin
  SetCaption(C, '');
  Blank := Pixels(C);
  SetCaption(C, S);
  Text := Pixels(C);
  W := Round(C.Width);
  Result := Rect(W, Round(C.Height), 0, 0);
  for Y := 0 to Round(C.Height) - 1 do
    for X := 0 to W - 1 do
      if Blank[Y * W + X] <> Text[Y * W + X] then
      begin
        if X < Result.Left then Result.Left := X;
        if X >= Result.Right then Result.Right := X + 1;
        if Y < Result.Top then Result.Top := Y;
        if Y >= Result.Bottom then Result.Bottom := Y + 1;
      end;
  Check((Result.Width > 0) and (Result.Height > 0), 'Caption was not rendered');
end;

procedure TestButton(Form: TForm);
var
  B, Copy: TButton;
  LeftInk, CentreInk, RightInk, SingleInk, WrappedInk, ExplicitInk: TRect;
  Stream: TMemoryStream;
  Position: TDaisyBadgeIconPosition;
begin
  B := TButton.Create(Form);
  Copy := TButton.Create(nil);
  Stream := TMemoryStream.Create;
  try
    B.Parent := Form;
    B.SetBounds(20, 20, 180, 112);
    CentreInk := InkBounds(B, 'Align');
    B.CaptionAlignment := caLeftAligned;
    LeftInk := InkBounds(B, 'Align');
    B.CaptionAlignment := caRightAligned;
    RightInk := InkBounds(B, 'Align');
    Check((LeftInk.Left + 20 < CentreInk.Left) and
      (CentreInk.Left + 20 < RightInk.Left), 'Caption alignment did not move the drawn text');
    B.CaptionAlignment := caCentreAligned;
    SingleInk := InkBounds(B, 'Review and approve the selected customer order');
    B.WordWrap := True;
    WrappedInk := InkBounds(B, 'Review and approve the selected customer order');
    Check(WrappedInk.Height > SingleInk.Height * 2, 'WordWrap did not produce multiple lines');
    Check((WrappedInk.Left >= 10) and (WrappedInk.Right <= 170) and
      (WrappedInk.Top > 4) and (WrappedInk.Bottom < 108), 'Wrapped text escaped its content bounds');
    ExplicitInk := InkBounds(B, 'First line' + sLineBreak + 'Second line');
    Check(ExplicitInk.Height > SingleInk.Height * 1.5, 'Explicit line break was not rendered');
    ExplicitInk := InkBounds(B, 'Confirm ' + #$D83D#$DE00 +
      ' this important order before continuing');
    Check((ExplicitInk.Height > SingleInk.Height * 1.5) and
      (ExplicitInk.Top > 4) and (ExplicitInk.Bottom < 108),
      'Wrapped emoji caption was clipped or rendered on one line');
    B.Width := 500;
    Check(InkBounds(B, 'Review and approve the selected customer order').Height <
      WrappedInk.Height, 'Resizing did not recompute line wrapping');
    B.Width := 180;
    B.SizeKind := dzLG;
    Check(Round(B.Height) = 112, 'Changing wrapped button size discarded its multiline height');
    B.CaptionAlignment := caRightAligned;
    Stream.WriteComponent(B);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check(Round(Copy.Height) = 112, 'Streaming a non-default SizeKind discarded multiline height');
    Copy.Parent := Form;
    Copy.SetBounds(220, 20, 180, 112);
    RightInk := InkBounds(Copy, 'First line' + sLineBreak + 'Second line');
    Check((RightInk.Height > SingleInk.Height * 1.5) and
      (RightInk.Right > 150), 'Wrapped right-aligned caption did not survive streaming');
    B.BiDiMode := bdRightToLeft;
    Check(Round(B.Height) = 112, 'Changing RTL discarded the wrapped button height');
    B.WordWrap := False;
    B.CaptionAlignment := caLeftAligned;
    RightInk := InkBounds(B, 'Align');
    B.CaptionAlignment := caRightAligned;
    LeftInk := InkBounds(B, 'Align');
    Check(LeftInk.Left + 40 < RightInk.Left, 'RTL did not mirror caption alignment');
    B.BiDiMode := bdLeftToRight;
    B.SizeKind := dzMD;
    B.SVG.Text := '<svg viewBox="0 0 24 24"><path d="M10 3h4v7h7v4h-7v7h-4v-7H3v-4h7z"/></svg>';
    B.WordWrap := True;
    B.Height := 112;
    for Position := Low(TDaisyBadgeIconPosition) to High(TDaisyBadgeIconPosition) do
    begin
      B.IconPosition := Position;
      WrappedInk := InkBounds(B, 'An icon beside a wrapped button caption');
      Check(WrappedInk.Height > SingleInk.Height * 2, 'SVG button caption did not wrap');
    end;
  finally
    Stream.Free;
    Copy.Free;
    B.Free;
  end;
end;

procedure TestAuraButtonRtl(Form: TForm);
var
  B: TButton;
  Plain, WithAura: Integer;
begin
  B := TButton.Create(Form);
  try
    B.Parent := Form;
    B.SizeKind := dzLG;
    B.SizeKind := dzMD;
    Plain := Round(B.Height);
    B.Aura := akDefault;
    B.SizeKind := dzLG;
    B.SizeKind := dzMD;
    WithAura := Round(B.Height);
    Check(WithAura > Plain, 'An aura did not add to the button height');
    B.BiDiMode := bdRightToLeft;
    Check(Round(B.Height) = WithAura, 'Changing RTL collapsed the height of a button with an aura');
    B.BiDiMode := bdLeftToRight;
    Check(Round(B.Height) = WithAura, 'Leaving RTL changed the height of a button with an aura');
    B.SizeKind := dzMD;
    Check(Round(B.Height) = WithAura, 'Setting the size dropped the aura from the button height');
  finally
    B.Free;
  end;
end;

{$IFDEF CAPTION_FMX}
// FMX finds the parent's content observer by GUID, so the Daisy copy of the interface must be found
procedure TestContentObserver(Form: TForm);
var
  J: TDaisyFmxJoin;
  S: TDaisyFmxScrollBox;
  O: IContentObserver;
begin
  J := TDaisyFmxJoin.Create(Form);
  S := TDaisyFmxScrollBox.Create(Form);
  try
    Check(Supports(J, IContentObserver, O), 'A join is not seen as a content observer by FMX');
    O := nil;
    Check(Supports(S.Content, IContentObserver, O), 'A scroll box surface is not seen as a content observer by FMX');
    O := nil;
  finally
    S.Free;
    J.Free;
  end;
end;
{$ENDIF}

procedure TestFormFlip(Form: TForm);
var
  B, C, D: TButton;
begin
  B := TButton.Create(Form);
  C := TButton.Create(Form);
  D := TButton.Create(Form);
  try
    B.Parent := Form;
    C.Parent := Form;
    D.Parent := Form;
{$IFDEF CAPTION_FMX}
    B.Position.X := 10;
    B.Width := 50;
    C.Align := TAlignLayout.Left;
    D.Align := TAlignLayout.MostLeft;
{$ELSE}
    B.SetBounds(10, 10, 50, 30);
    C.Align := alLeft;
{$ENDIF}
    TDaisyControl.ApplyBiDiMode(Form, bdRightToLeft);
{$IFDEF CAPTION_FMX}
    Check(Abs(B.Position.X - (Form.ClientWidth - 60)) < 0.5, 'Applying RTL did not mirror a control');
    Check(C.Align = TAlignLayout.Right, 'Applying RTL did not mirror an aligned control');
    Check(D.Align = TAlignLayout.MostRight, 'Applying RTL did not mirror a MostLeft control');
{$ELSE}
    Check(B.Left = Form.ClientWidth - 60, 'Applying RTL did not mirror a control');
    Check(C.Align = alRight, 'Applying RTL did not mirror an aligned control');
{$ENDIF}
    TDaisyControl.ApplyBiDiMode(Form, bdLeftToRight);
{$IFDEF CAPTION_FMX}
    Check(Abs(B.Position.X - 10) < 0.5, 'Leaving RTL did not restore a control');
    Check(C.Align = TAlignLayout.Left, 'Leaving RTL did not restore an aligned control');
    Check(D.Align = TAlignLayout.MostLeft, 'Leaving RTL did not restore a MostLeft control');
{$ELSE}
    Check(B.Left = 10, 'Leaving RTL did not restore a control');
    Check(C.Align = alLeft, 'Leaving RTL did not restore an aligned control');
{$ENDIF}
  finally
    D.Free;
    C.Free;
    B.Free;
  end;
end;

procedure TestUserDefinedSize(Form: TForm);
var
  B: TButton;
  L: TLoading;
begin
  B := TButton.Create(Form);
  L := TLoading.Create(Form);
  try
    B.Parent := Form;
    L.Parent := Form;
    B.SizeKind := dzUserDefined;
    B.SetBounds(20, 20, 300, 100);
    B.BiDiMode := bdRightToLeft;
    B.Aura := akDefault;
    B.SizeKind := dzUserDefined;
    Check((Round(B.Width) = 300) and (Round(B.Height) = 100), 'A user defined button snapped back to a size');
    InkBounds(B, 'Metrics still work');
    B.SizeKind := dzLG;
    Check(Round(B.Height) < 100, 'A named size no longer snaps a button back');

    L.SizeKind := dzUserDefined;
    L.SetBounds(20, 140, 120, 120);
    L.AutoFit := False;
    L.AutoFit := True;
    Check((Round(L.Width) = 120) and (Round(L.Height) = 120), 'A user defined loading control snapped back to a size');
    L.SizeKind := dzXL;
    Check(Round(L.Width) < 120, 'A named size no longer snaps a loading control back');
  finally
    L.Free;
    B.Free;
  end;
end;

procedure TestAnimatedSvgSymbols;
const
  CSun = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512"><defs>' +
    '<linearGradient id="g1" x1="0" x2="1" y1="0" y2="1"><stop offset="0" stop-color="#fbbf24"/></linearGradient>' +
    '<symbol id="s1" viewBox="0 0 384 384"><circle cx="192" cy="192" r="84" fill="url(#g1)"/>' +
    '<path fill="none" stroke="#fbbf24" stroke-width="24" d="M192 61.7V12m0 360v-49.7">' +
    '<animateTransform additive="sum" attributeName="transform" dur="6s" repeatCount="indefinite" ' +
    'type="rotate" values="0 192 192; 45 192 192"/></path></symbol></defs>' +
    '<use width="384" height="384" href="#s1" transform="translate(64 64)"/></svg>';
  CDrop = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512"><defs>' +
    '<linearGradient id="a" x1="0" x2="1" y1="0" y2="1"><stop offset="0" stop-color="#0b65ed"/></linearGradient>' +
    '<linearGradient id="b" href="#a"/><linearGradient id="c" href="#b"/></defs>' +
    '<path fill="url(#c)" d="M200 376a8 8 0 0 1-8-8v-12a8 8 0 0 1 16 0v12a8 8 0 0 1-8 8Z"/></svg>';
  CWind = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 512 512"><defs><symbol id="w" viewBox="0 0 348 240">' +
    '<path fill="none" stroke="#d4d7dd" stroke-dasharray="40" stroke-width="24" d="M12 92H296">' +
    '<animate attributeName="stroke-dashoffset" dur="6s" repeatCount="indefinite" values="0; 2960"/>' +
    '</path></symbol></defs><use width="348" height="240" href="#w" transform="translate(83 136)"/></svg>';
var
  LSvg: TDaisyAnimatedSVG;
  LStart, LLater: TDaisySVGLayers;
begin
  LSvg := TDaisyAnimatedSVG.Create(CSun);
  try
    LStart := LSvg.LayersAt(0);
    LLater := LSvg.LayersAt(1.5);
    Check(Length(LStart) = 2, 'A <use> of a <symbol> did not draw its shapes: ' + IntToStr(Length(LStart)));
    Check(LSvg.Animated, 'An animation inside a <symbol> did not start');
    Check(LStart[0].FillColor = TAlphaColor($FFFBBF24), 'A gradient fill did not use its first stop');
    Check(not SameValue(LStart[1].Paths[0][0].X, LLater[1].Paths[0][0].X, 0.001),
      'The rotation inside a <symbol> did not move the rays');
    Check((LStart[0].Paths[0][0].X > 8) and (LStart[0].Paths[0][0].X < 20),
      'A <use> was not placed with its transform and the symbol viewBox');
  finally
    LSvg.Free;
  end;

  LSvg := TDaisyAnimatedSVG.Create(CDrop);
  try
    LStart := LSvg.LayersAt(0);
    Check((Length(LStart) = 1) and LStart[0].HasFill and (LStart[0].FillColor = TAlphaColor($FF0B65ED)),
      'A gradient that points at another gradient did not find the stops');
  finally
    LSvg.Free;
  end;

  LSvg := TDaisyAnimatedSVG.Create(CWind);
  try
    LStart := LSvg.LayersAt(0);
    LLater := LSvg.LayersAt(0.5);
    Check((Length(LStart) = 1) and (Length(LStart[0].Paths) > 1), 'A dashed stroke was drawn solid');
    Check((Length(LLater) = 1) and not SameValue(LStart[0].Paths[0][High(LStart[0].Paths[0])].X,
      LLater[0].Paths[0][High(LLater[0].Paths[0])].X, 0.001),
      'An animated stroke-dashoffset did not move the dashes');
  finally
    LSvg.Free;
  end;
end;

procedure TestFastClicks(Form: TForm);
var
  B: TButton;
  Counts: TActionCounts;
  I: Integer;
begin
  B := TButton.Create(Form);
  Counts := TActionCounts.Create;
  try
    B.Parent := Form;
    B.SetBounds(20, 20, 120, 40);
    B.OnClick := Counts.ButtonClicked;
    for I := 1 to 3 do
    begin
{$IFDEF CAPTION_FMX}
      TButtonMouse(B).DoublePress;
{$ELSE}
      B.Perform(WM_LBUTTONDBLCLK, MK_LBUTTON, MakeLong(5, 5));
      B.Perform(WM_LBUTTONUP, 0, MakeLong(5, 5));
{$ENDIF}
    end;
    Check(Counts.ClickCalls = 3, 'A fast second click on a button did not raise OnClick');
  finally
    Counts.Free;
    B.Free;
  end;
end;

procedure TestButtonAction(Form: TForm);
var
  Button: TButton;
  Action: TAction;
  Counts: TActionCounts;
begin
  Button := TButton.Create(Form);
  Action := TAction.Create(Form);
  Counts := TActionCounts.Create;
  try
    Button.Parent := Form;
    Action.OnExecute := Counts.ActionExecuted;
    Button.Action := Action;
    Button.Click;
    Check((Counts.ActionCalls = 1) and (Counts.ClickCalls = 0),
      'Action-linked button did not execute its action exactly once');
    Button.OnClick := Counts.ButtonClicked;
    Button.Click;
    Check((Counts.ActionCalls = 1) and (Counts.ClickCalls = 1),
      'Explicit OnClick did not override the linked action');
    Action.Enabled := False;
    Pump;
    Check(not Button.Enabled, 'Action enabled state did not reach the button');
  finally
    Button.Free;
    Action.Free;
    Counts.Free;
  end;
end;

procedure TestOtherCaptions(Form: TForm);
const
  Classes: array[0..7] of TComponentClass = (
{$IFDEF CAPTION_FMX}
    TDaisyFmxBadgeButton, TDaisyFmxDropdownMenu, TDaisyFmxLoadingButton, TDaisyFmxAnimationButton,
    TDaisyFmxCheckBox, TDaisyFmxRadio, TDaisyFmxToggle, TDaisyFmxThemeController);
{$ELSE}
    TDaisyBadgeButton, TDaisyDropdownMenu, TDaisyLoadingButton, TDaisyAnimationButton,
    TDaisyCheckBox, TDaisyRadio, TDaisyToggle, TDaisyThemeController);
{$ENDIF}
var
  Kind: TComponentClass;
  C: TDaisyControl;
  SingleInk, WrappedInk: TRect;
begin
  for Kind in Classes do
  begin
    C := TDaisyControl(Kind.Create(Form));
    try
      C.Parent := Form;
      if IsPublishedProp(C, 'AutoFit') then
        SetOrdProp(C, 'AutoFit', 0);
      C.SetBounds(20, 160, 240, 120);
      SingleInk := InkBounds(C, 'Review this important change before continuing');
      TCaptionAccess(C).WordWrap := True;
      WrappedInk := InkBounds(C, 'Review this important change before continuing');
      Check(WrappedInk.Height > SingleInk.Height * 1.5,
        C.ClassName + ' did not wrap its caption');
      if IsPublishedProp(C, 'Loading') then
      begin
        SetOrdProp(C, 'Loading', 1);
        TCaptionAccess(C).WordWrap := False;
        SingleInk := InkBounds(C, 'Review this important change before continuing');
        TCaptionAccess(C).WordWrap := True;
        WrappedInk := InkBounds(C, 'Review this important change before continuing');
        Check(WrappedInk.Height > SingleInk.Height * 1.5,
          C.ClassName + ' did not wrap while busy');
        SetOrdProp(C, 'IndicatorPosition', 1);
        WrappedInk := InkBounds(C, 'Review this important change before continuing');
        Check(WrappedInk.Height > SingleInk.Height * 1.5,
          C.ClassName + ' did not wrap with a right-hand indicator');
      end;
    finally
      C.Free;
    end;
  end;
end;

procedure TestButtonFocusBorder(Form: TForm);
var
  Button, Other: TButton;
  Before, After: TArray<Cardinal>;
  Keys, TabKeys: TKeyboardState;
  W: Integer;
begin
  Button := TButton.Create(Form);
  Other := TButton.Create(Form);
  try
    Button.Parent := Form;
    Other.Parent := Form;
    Button.SetBounds(20, 80, 120, 40);
    Other.SetBounds(160, 80, 120, 40);
    Button.ThemeKind := dtCorporate;
    Button.Variant := dvPrimary;
    Other.SetFocus;
    Before := Pixels(Button);
    Check(GetKeyboardState(Keys), 'Cannot save keyboard state');
    TabKeys := Keys;
    TabKeys[VK_TAB] := TabKeys[VK_TAB] or $80;
    Check(SetKeyboardState(TabKeys), 'Cannot set keyboard state');
    try
      Button.SetFocus;
    finally
      Check(SetKeyboardState(Keys), 'Cannot restore keyboard state');
    end;
    After := Pixels(Button);
    W := Round(Button.Width);
    Check(Before[3 * W + W div 2] = After[3 * W + W div 2],
      'Button focus added a second inset border');
    Check(Before[W div 2] <> After[W div 2],
      'Button keyboard focus is not visible on its border');
  finally
    Other.Free;
    Button.Free;
  end;
end;

function PixelLuminance(Pixel: Cardinal): Double;
  function Channel(Value: Byte): Double;
  begin
    Result := Value / 255;
    if Result <= 0.04045 then
      Result := Result / 12.92
    else
      Result := Power((Result + 0.055) / 1.055, 2.4);
  end;
begin
{$IFDEF CAPTION_FMX}
  Result := 0.2126 * Channel((Pixel shr 16) and $FF) +
    0.7152 * Channel((Pixel shr 8) and $FF) + 0.0722 * Channel(Pixel and $FF);
{$ELSE}
  Result := 0.2126 * Channel(Pixel and $FF) + 0.7152 * Channel((Pixel shr 8) and $FF) +
    0.0722 * Channel((Pixel shr 16) and $FF);
{$ENDIF}
end;

function AlphaLuminance(Color: TAlphaColor): Double;
begin
{$IFDEF CAPTION_FMX}
  Result := PixelLuminance(Color);
{$ELSE}
  Result := PixelLuminance(((Color shr 16) and $FF) or (Color and $FF00) or
    ((Color and $FF) shl 16));
{$ENDIF}
end;

procedure TestPastelDropdownHighlight(Form: TForm);
var
  Dropdown: TDropdown;
  Popup: TDropdownPopup;
  Before, After, Next: TArray<Cardinal>;
  W: Integer;
begin
  Dropdown := TDropdown.Create(Form);
  Popup := TDropdownPopup.Create(Form);
  try
    Dropdown.Items.Add.Caption := '';
    Dropdown.Items.Add.Caption := '';
    Popup.Parent := Form;
    Popup.ThemeKind := dtPastel;
    Popup.Popup(Dropdown.Items, 10, 10, 220);
    Before := Pixels(Popup);
    Popup.MoveHot(1);
    After := Pixels(Popup);
    W := Round(Popup.Width);
    Check(PixelLuminance(Before[12 * W + 8]) - PixelLuminance(After[12 * W + 8]) > 0.04,
      'Pastel dropdown highlight has an over-rounded, pointed end');
    Check(PixelLuminance(Before[12 * W + W - 9]) -
      PixelLuminance(After[12 * W + W - 9]) > 0.04,
      'Pastel dropdown highlight has an over-rounded right end');
    Check(Before[12 * W + W div 2] <> After[12 * W + W div 2],
      'Pastel dropdown highlight is not visible');
    Popup.MoveHot(1);
    Next := Pixels(Popup);
    Check(Next[12 * W + 8] = Before[12 * W + 8],
      'Previous dropdown highlight was not cleared');
    Check(Next[(12 + DaisyFieldHeight(dzSM)) * W + 8] <>
      Before[(12 + DaisyFieldHeight(dzSM)) * W + 8],
      'Dropdown highlight did not move to the next item');
  finally
    Popup.Close;
    Popup.Free;
    Dropdown.Free;
  end;
end;

procedure TestPastelButtonColors(Form: TForm);
var
  Button: TButtonAccess;
  Dropdown: TDropdownAccess;
  LoadingButton: TLoadingButtonAccess;
  Theme: TDaisyTheme;
  Colors, Original: TDaisyColors;
  Palette: TDaisyPalette;
  Variant: TDaisyVariant;
  ButtonStyle: TDaisyStyle;
  State: TDaisyState;
  OriginalTheme: TDaisyThemeKind;
  Back: TAlphaColor;
  TextL, BackL, BorderL, PreviousFill: Double;
  Image: TArray<Cardinal>;

  procedure CheckReadable(const AColors: TDaisyColors; ABackdrop: TAlphaColor);
  begin
    Back := DaisyMix(ABackdrop, AColors.Background or $FF000000,
      TAlphaColorRec(AColors.Background).A / 255);
    TextL := AlphaLuminance(AColors.Text);
    BackL := AlphaLuminance(Back);
    Check((Max(TextL, BackL) + 0.05) / (Min(TextL, BackL) + 0.05) >= 4.5,
      'Pastel button caption contrast is too low');
  end;

  procedure CheckEqual(const AActual, AExpected: TDaisyColors);
  begin
    Check((AActual.Text = AExpected.Text) and
      (AActual.Background = AExpected.Background) and
      (AActual.Border = AExpected.Border) and
      (AActual.Dashed = AExpected.Dashed), 'Unexpected button colour change');
  end;
begin
  Theme := DaisyGetTheme(dtPastel);
  Button := TButtonAccess.Create(Form);
  Dropdown := TDropdownAccess.Create(Form);
  LoadingButton := TLoadingButtonAccess.Create(Form);
  try
    Button.Parent := Form;
    Button.ThemeKind := dtPastel;
    for Variant := dvNeutral to High(TDaisyVariant) do
      for ButtonStyle in [dsSolid, dsSoft, dsOutline, dsDash, dsGhost] do
      begin
        PreviousFill := 2;
        for State in [dstNormal, dstHover, dstPressed, dstDisabled] do
        begin
          Button.Variant := Variant;
          Button.Style := ButtonStyle;
          Colors := Button.ColorsFor(State);
          Original := DaisyResolveColors(Theme, Variant, ButtonStyle, State);
          if (State <> dstDisabled) and
            (ButtonStyle in [dsGhost, dsOutline, dsDash]) then
          begin
            if (Variant <> dvPrimary) or (ButtonStyle <> dsGhost) or
              not (State in [dstHover, dstPressed]) then
              Check(Colors.Background = Original.Background, 'Unexpected button fill change');
            Check(Colors.Dashed = Original.Dashed, 'Button dash style changed');
            if (Variant = dvPrimary) and (ButtonStyle = dsGhost) then
              case State of
                dstHover:
                  Check(DaisyMix(Theme.Base200, Colors.Background or $FF000000,
                    TAlphaColorRec(Colors.Background).A / 255) = $FFF8F3FD,
                    'Pastel primary ghost hover does not match the requested colour');
                dstPressed:
                  Check(AlphaLuminance(DaisyMix(Theme.Base200, Colors.Background or $FF000000,
                    TAlphaColorRec(Colors.Background).A / 255)) < AlphaLuminance($FFF8F3FD),
                    'Pastel primary ghost pressed state is not distinct from hover');
              end;
            if (ButtonStyle = dsGhost) or (State <> dstNormal) then
              Check(Colors.Border = Original.Border, 'Unexpected button border change')
            else
            begin
              BorderL := AlphaLuminance(Colors.Border);
              BackL := AlphaLuminance(Theme.Base200);
              Check((Max(BorderL, BackL) + 0.05) / (Min(BorderL, BackL) + 0.05) >= 1.4,
                'Pastel outline boundary is not visible on Base-200');
            end;
            CheckReadable(Colors, Theme.Base100);
            CheckReadable(Colors, Theme.Base200);
          end
          else if (State <> dstDisabled) and (ButtonStyle = dsSoft) and
            (Variant in [dvPrimary, dvAccent, dvError]) then
          begin
            Palette := DaisyVariantPalette(Theme, Variant);
            CheckReadable(Colors, Theme.Base100);
            CheckReadable(Colors, Theme.Base200);
            if (Variant = dvPrimary) and (State = dstPressed) then
              Check(AlphaLuminance(Colors.Background) > AlphaLuminance(Palette.Fill),
                'Pastel primary soft pressed fill is too dark')
            else
              Check(AlphaLuminance(Colors.Background) >
                AlphaLuminance(DaisyMix(Theme.Base100, Palette.Fill, 0.65)),
                'Pastel soft fill is too dark');
            if Variant = dvPrimary then
              case State of
                dstNormal: Check(Colors.Background = $FFF8F3FD,
                  'Pastel primary soft normal fill differs from the requested colour');
                dstHover: Check(Colors.Background = $FFF1E6FD,
                  'Pastel primary soft hover fill differs from the requested colour');
              end;
            if Variant = dvError then
              case State of
                dstNormal: Check(Colors.Background = $FFFEF2F2,
                  'Pastel error soft normal fill differs from the requested colour');
                dstHover: Check(Colors.Background = $FFFDE0E0,
                  'Pastel error soft hover fill differs from the requested colour');
              end;
            Check(AlphaLuminance(Colors.Background) < PreviousFill,
              'Pastel soft interaction states are indistinguishable');
            PreviousFill := AlphaLuminance(Colors.Background);
            BorderL := AlphaLuminance(Colors.Border);
            BackL := AlphaLuminance(Theme.Base200);
            Check((Max(BorderL, BackL) + 0.05) / (Min(BorderL, BackL) + 0.05) >= 1.4,
              'Pastel soft boundary is not visible on Base-200');
          end
          else
            CheckEqual(Colors, Original);
        end;
      end;
    Dropdown.Parent := Form;
    Dropdown.ThemeKind := dtPastel;
    Dropdown.Variant := dvAccent;
    Dropdown.Style := dsSoft;
    Button.Variant := dvAccent;
    Button.Style := dsSoft;
    LoadingButton.Parent := Form;
    LoadingButton.ThemeKind := dtPastel;
    LoadingButton.Variant := dvError;
    LoadingButton.Style := dsSoft;
    LoadingButton.Loading := True;
    for State in [dstNormal, dstHover, dstPressed, dstDisabled] do
    begin
      Button.Variant := dvAccent;
      CheckEqual(Dropdown.ColorsFor(State), Button.ColorsFor(State));
      Button.Variant := dvError;
      CheckEqual(LoadingButton.ColorsFor(State), Button.ColorsFor(State));
    end;
    LoadingButton.SetBounds(20, 130, 160, 40);
    SetCaption(LoadingButton, '');
    Image := Pixels(LoadingButton);
{$IFDEF CAPTION_FMX}
    Check(Image[10 * 160 + 120] = $FFFEF2F2, 'Pastel Saving rendered the wrong normal colour');
{$ELSE}
    Check(Image[10 * 160 + 120] = ColorToRGB(DaisyToColor($FFFEF2F2)),
      'Pastel Saving rendered the wrong normal colour');
{$ENDIF}
    LoadingButton.SimulateHover;
    Image := Pixels(LoadingButton);
{$IFDEF CAPTION_FMX}
    Check(Image[10 * 160 + 120] = $FFFDE0E0, 'Pastel Saving rendered the wrong hover colour');
{$ELSE}
    Check(Image[10 * 160 + 120] = ColorToRGB(DaisyToColor($FFFDE0E0)),
      'Pastel Saving rendered the wrong hover colour');
{$ENDIF}
    OriginalTheme := DaisyThemes.Current;
    try
      Button.Variant := dvPrimary;
      Button.Style := dsGhost;
      Colors := Button.ColorsFor(dstNormal);
      DaisyThemes.Current := dtPastel;
      Button.ThemeKind := dtInherit;
      CheckEqual(Button.ColorsFor(dstNormal), Colors);
    finally
      DaisyThemes.Current := OriginalTheme;
    end;
    Button.ThemeKind := dtPastel;
    Button.Style := dsSoft;
    Button.SetBounds(20, 80, 120, 40);
    SetCaption(Button, '');
    Button.SimulateHover;
    Image := Pixels(Button);
{$IFDEF CAPTION_FMX}
    Check(Image[10 * 120 + 60] = $FFF1E6FD, 'Pastel soft hover rendered the wrong colour');
{$ELSE}
    Check(Image[10 * 120 + 60] = ColorToRGB(DaisyToColor($FFF1E6FD)),
      'Pastel soft hover rendered the wrong colour');
{$ENDIF}
    Button.ThemeKind := dtCorporate;
    for ButtonStyle in [dsSoft, dsGhost] do
      for State in [dstNormal, dstHover, dstPressed, dstDisabled] do
      begin
        Button.Style := ButtonStyle;
        CheckEqual(Button.ColorsFor(State),
          DaisyResolveColors(DaisyGetTheme(dtCorporate), Button.Variant, ButtonStyle, State));
      end;
  finally
    LoadingButton.Free;
    Dropdown.Free;
    Button.Free;
  end;
end;

procedure TestPastelLoadingContrast(Form: TForm);
var
  Loading: TLoading;
  Theme, Other: TDaisyTheme;
  Variant: TDaisyVariant;
  ThemeKind: TDaisyThemeKind;
  Tint: TAlphaColor;
  TintL, BaseL: Double;
  Image: TArray<Cardinal>;
begin
  Theme := DaisyGetTheme(dtPastel);
  for Variant := Low(TDaisyVariant) to High(TDaisyVariant) do
  begin
    Tint := DaisyLoadingTint(Theme, Variant);
    TintL := AlphaLuminance(Tint);
    BaseL := AlphaLuminance(Theme.Base200);
    Check((Max(TintL, BaseL) + 0.05) / (Min(TintL, BaseL) + 0.05) >= 3,
      'Pastel loading indicator contrast is too low');
    BaseL := AlphaLuminance(Theme.Base100);
    Check((Max(TintL, BaseL) + 0.05) / (Min(TintL, BaseL) + 0.05) >= 3,
      'Pastel loading indicator contrast on Base-100 is too low');
    if Variant = dvDefault then
      Check(Tint = Theme.BaseContent, 'Pastel default loading colour changed')
    else if Variant = dvNeutral then
      Check(Tint = Theme.Neutral, 'Readable Pastel neutral loading colour changed');
  end;
  for ThemeKind := Succ(dtInherit) to High(TDaisyThemeKind) do
    if ThemeKind <> dtPastel then
    begin
      Other := DaisyGetTheme(ThemeKind);
      Check(DaisyLoadingTint(Other, dvDefault) = Other.BaseContent,
        'Other theme default loading colour changed');
      for Variant := dvNeutral to High(TDaisyVariant) do
        Check(DaisyLoadingTint(Other, Variant) = DaisyVariantPalette(Other, Variant).Fill,
          'Other theme loading colour changed');
    end;
  Loading := TLoading.Create(Form);
  try
    Loading.Parent := Form;
    Loading.ThemeKind := dtPastel;
    Loading.Variant := dvPrimary;
    Loading.SizeKind := dzXL;
    Loading.Kind := dlBars;
    Loading.Active := False;
    Image := Pixels(Loading);
    Check(Abs(PixelLuminance(Image[20 * 40 + 8]) -
      AlphaLuminance(DaisyLoadingTint(Theme, dvPrimary))) < 0.02,
      'Pastel loading indicator did not render its adapted tint');
  finally
    Loading.Free;
  end;
end;

procedure TestAlertContrast(Form: TForm);
var
  Alert: TAlertAccess;
  Theme: TDaisyTheme;
  Colors, Original: TDaisyColors;
  Kind: TDaisyThemeKind;
  Variant: TDaisyVariant;
  AlertStyle: TDaisyStyle;
  State: TDaisyState;
  Back, Back200: TAlphaColor;
  ForeL, BackL, Back200L, InkL: Double;
  Image: TArray<Cardinal>;
  X, Y, W: Integer;
begin
  Alert := TAlertAccess.Create(Form);
  try
    Alert.Parent := Form;
    for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
    begin
      Theme := DaisyGetTheme(Kind);
      Alert.ThemeKind := Kind;
      for Variant := Low(TDaisyVariant) to High(TDaisyVariant) do
      begin
        Alert.Variant := Variant;
        for AlertStyle in [dsSoft, dsOutline, dsDash, dsGhost] do
        begin
          Alert.Style := AlertStyle;
          for State in [dstNormal, dstHover, dstPressed] do
          begin
            Original := DaisyResolveColors(Theme, Variant, AlertStyle, State);
            Colors := Alert.ColorsFor(State);
            if TAlphaColorRec(Original.Background).A < 255 then
              Original.Background := DaisyMix(Theme.Base100, Original.Background or $FF000000,
                TAlphaColorRec(Original.Background).A / 255);
            Check((Colors.Background = Original.Background) and
              (Colors.Border = Original.Border) and (Colors.Dashed = Original.Dashed),
              'Alert surface or border is incorrect');
            Back := DaisyMix(Theme.Base100, Colors.Background or $FF000000,
              TAlphaColorRec(Colors.Background).A / 255);
            Back200 := DaisyMix(Theme.Base200, Colors.Background or $FF000000,
              TAlphaColorRec(Colors.Background).A / 255);
            ForeL := AlphaLuminance(Colors.Text);
            BackL := AlphaLuminance(Back);
            Back200L := AlphaLuminance(Back200);
            Check((Max(ForeL, BackL) + 0.05) / (Min(ForeL, BackL) + 0.05) >= 4.5,
              'Alert text contrast on Base-100 is too low: ' + DaisyThemeCaption(Kind));
            Check((Max(ForeL, Back200L) + 0.05) / (Min(ForeL, Back200L) + 0.05) >= 4.5,
              'Alert text contrast on Base-200 is too low: ' + DaisyThemeCaption(Kind));
            ForeL := AlphaLuminance(Original.Text);
            if ((Max(ForeL, BackL) + 0.05) / (Min(ForeL, BackL) + 0.05) >= 4.5) and
              ((Max(ForeL, Back200L) + 0.05) / (Min(ForeL, Back200L) + 0.05) >= 4.5) then
              Check(Colors.Text = Original.Text, 'Readable alert text changed');
          end;
          Original := DaisyResolveColors(Theme, Variant, AlertStyle, dstDisabled);
          Colors := Alert.ColorsFor(dstDisabled);
          Back := DaisyMix(Theme.Base100, Original.Background or $FF000000,
            TAlphaColorRec(Original.Background).A / 255);
          Check((Colors.Text = Original.Text) and (Colors.Background = Back) and
            (Colors.Border = Original.Border), 'Disabled alert surface or colours changed');
        end;
        Alert.Style := dsSolid;
        Original := DaisyResolveColors(Theme, Variant, dsSolid, dstNormal);
        Colors := Alert.ColorsFor(dstNormal);
        if Variant = dvDefault then
          Check((Colors.Text = Theme.BaseContent) and (Colors.Background = Theme.Base100),
            'Default solid alert must use the selected base surface')
        else
          Check((Colors.Text = Original.Text) and (Colors.Background = Original.Background) and
            (Colors.Border = Original.Border), 'Coloured solid alert colours changed');
      end;
    end;
    Alert.ThemeKind := dtCorporate;
    Alert.Variant := dvWarning;
    Alert.Style := dsSoft;
    Alert.IconKind := diNone;
    Alert.SetBounds(20, 80, 360, 48);
    SetCaption(Alert, 'Warning');
    Image := Pixels(Alert);
    W := Round(Alert.Width);
    BackL := PixelLuminance(Image[5 * W + 200]);
    InkL := BackL;
    for Y := 10 to 38 do
      for X := 10 to 120 do
        InkL := Min(InkL, PixelLuminance(Image[Y * W + X]));
    Check((BackL + 0.05) / (InkL + 0.05) >= 4.2,
      'Rendered Corporate warning text has insufficient contrast');
  finally
    Alert.Free;
  end;
end;

procedure TestAlertBackground(Form: TForm);
var
  Alert, Copy: TAlertAccess;
  Stream: TMemoryStream;
  Theme: TDaisyTheme;
  Colors: TDaisyColors;
  Kind: TDaisyThemeKind;
  Surface: TDaisyBackground;
  AlertStyle: TDaisyStyle;
  Base: TAlphaColor;
  Ink, Back: Double;
  Image: TArray<Cardinal>;
begin
  Alert := TAlertAccess.Create(Form);
  Copy := TAlertAccess.Create(nil);
  Stream := TMemoryStream.Create;
  try
    Check(Alert.Background = dbBase100, 'Alert background must default to Base-100');
    Check(GetPropInfo(Alert.ClassInfo, 'Background') <> nil, 'Alert background must be published');
    Check(GetPropInfo(TButton.ClassInfo, 'Background') = nil, 'Button background must stay hidden');
    Alert.Parent := Form;
    Alert.SetBounds(20, 80, 360, 48);
    for Kind in [dtLight, dtDark] do
    begin
      Alert.ThemeKind := Kind;
      Theme := Alert.Theme;
      for Surface := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        Alert.Background := Surface;
        Base := DaisyBaseColor(Theme, Surface);
        Alert.Variant := dvDefault;
        Alert.Style := dsSolid;
        Colors := Alert.ColorsFor(dstNormal);
        Check(Colors.Background = Base, 'Default solid alert background is incorrect');
        Image := Pixels(Alert);
        Check(Abs(PixelLuminance(Image[5 * Round(Alert.Width) + 200]) - AlphaLuminance(Base)) < 0.02,
          'Selected alert background was not painted');
        Alert.Variant := dvInfo;
        for AlertStyle in [dsOutline, dsDash, dsGhost] do
        begin
          Alert.Style := AlertStyle;
          Colors := Alert.ColorsFor(dstNormal);
          Check(Colors.Background = Base, 'Transparent alert did not use the selected surface');
          Ink := AlphaLuminance(Colors.Text);
          Back := AlphaLuminance(Colors.Background);
          Check((Max(Ink, Back) + 0.05) / (Min(Ink, Back) + 0.05) >= 4.5,
            'Alert text contrast is too low on the selected surface');
        end;
        Alert.Style := dsSoft;
        Colors := Alert.ColorsFor(dstNormal);
        Check(Colors.Background = DaisyMix(Base, Theme.Info, 0.08),
          'Soft alert did not tint the selected surface');
        Ink := AlphaLuminance(Colors.Text);
        Back := AlphaLuminance(Colors.Background);
        Check((Max(Ink, Back) + 0.05) / (Min(Ink, Back) + 0.05) >= 4.5,
          'Soft alert text contrast is too low on the selected surface');
        Alert.Style := dsSolid;
        Colors := Alert.ColorsFor(dstNormal);
        Check(Colors.Background = Theme.Info, 'Solid variant colour changed');
      end;
    end;
    Alert.Background := dbBase300;
    Stream.WriteComponent(Alert);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check(Copy.Background = dbBase300, 'Alert background must survive streaming');
  finally
    Stream.Free;
    Copy.Free;
    Alert.Free;
  end;
end;

procedure TestDarkBadgeBorder(Form: TForm);
var
  Badge: TBadge;
  Image: TArray<Cardinal>;
  Border, Background: Double;
  W: Integer;
  Kind: TDaisyThemeKind;
  Theme: TDaisyTheme;
  Colors: TDaisyColors;
begin
  for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
  begin
    Theme := DaisyGetTheme(Kind);
    Colors := DaisyBadgeColors(Theme, dvDefault, dsSolid);
    Check((Colors.Background = Theme.Base100) and (Colors.Text = Theme.BaseContent),
      'Default badge fill or text changed');
    if Kind <> dtDark then
      Check(Colors.Border = Theme.Base200, 'Another theme''s default badge border changed');
    Colors := DaisyBadgeColors(Theme, dvPrimary, dsSolid);
    Check((Colors.Background = Theme.Primary) and (Colors.Border = Theme.Primary),
      'Primary badge colours changed');
    Colors := DaisyBadgeColors(Theme, dvDefault, dsGhost);
    Check((Colors.Background = Theme.Base200) and (Colors.Border = Theme.Base200),
      'Ghost badge colours changed');
  end;
  Badge := TBadge.Create(Form);
  try
    Badge.Parent := Form;
    Badge.AutoWidth := False;
    Badge.SetBounds(20, 80, 80, 24);
    Badge.ThemeKind := dtDark;
    SetCaption(Badge, '');
    Image := Pixels(Badge);
    W := Round(Badge.Width);
    Border := PixelLuminance(Image[W div 2]);
    Background := PixelLuminance(Image[3 * W + W div 2]);
    Check((Border + 0.05) / (Background + 0.05) >= 1.5,
      'Dark default badge border has insufficient contrast');
  finally
    Badge.Free;
  end;
end;

procedure TestNeutralRadioContrast(Form: TForm);
var
  Radio: TRadio;
  ThemeKind: TDaisyThemeKind;
  Before, After: TArray<Cardinal>;
  Index: Integer;
  Background, Dot: Double;
begin
  Radio := TRadio.Create(Form);
  try
    Radio.Parent := Form;
    Radio.SetBounds(20, 80, 40, 40);
    Radio.Variant := dvNeutral;
    for ThemeKind := Succ(dtInherit) to High(TDaisyThemeKind) do
    begin
      Radio.ThemeKind := ThemeKind;
      Radio.Checked := False;
      Before := Pixels(Radio);
      Radio.Checked := True;
      After := Pixels(Radio);
      Index := (Round(Radio.Height) div 2) * Round(Radio.Width) + Round(Radio.Width) div 2;
      Background := PixelLuminance(Before[Index]);
      Dot := PixelLuminance(After[Index]);
      Check((Max(Background, Dot) + 0.05) / (Min(Background, Dot) + 0.05) >= 3,
        'Neutral radio selection has insufficient contrast in ' + DaisyThemeCaption(ThemeKind));
    end;
  finally
    Radio.Free;
  end;
end;

procedure TestNeutralRangeContrast(Form: TForm);
var
  Range: TRange;
  ThemeKind: TDaisyThemeKind;
  Image: TArray<Cardinal>;
  W, H, X: Integer;
  Background, Ring: Double;
begin
  Range := TRange.Create(Form);
  try
    Range.Parent := Form;
    Range.SetBounds(20, 80, 200, 32);
    Range.Variant := dvNeutral;
    Range.Value := 50;
    for ThemeKind := Succ(dtInherit) to High(TDaisyThemeKind) do
    begin
      Range.ThemeKind := ThemeKind;
      Image := Pixels(Range);
      W := Round(Range.Width);
      H := Round(Range.Height);
      X := W div 2;
      Background := PixelLuminance(Image[(H div 2) * W + X]);
      Ring := PixelLuminance(Image[6 * W + X]);
      Check(Abs(PixelLuminance(Image[(H div 2) * W + W div 4]) - Ring) < 0.01,
        'Range fill and thumb use different colours in ' + DaisyThemeCaption(ThemeKind));
      Check((Max(Background, Ring) + 0.05) / (Min(Background, Ring) + 0.05) >= 3,
        'Neutral range thumb has insufficient contrast in ' + DaisyThemeCaption(ThemeKind));
    end;
  finally
    Range.Free;
  end;
end;

procedure TestPaginationFocusBorder(Form: TForm);
var
  Pages: TPagination;
  Other: TButton;
  Before, After: TArray<Cardinal>;
  Keys, TabKeys: TKeyboardState;
  W, H, X: Integer;
begin
  Pages := TPagination.Create(Form);
  Other := TButton.Create(Form);
  try
    Pages.Parent := Form;
    Other.Parent := Form;
    Pages.SetBounds(20, 80, 200, 40);
    Other.SetBounds(240, 80, 120, 40);
    Pages.ThemeKind := dtCorporate;
    Pages.ShowPrevNext := False;
    Pages.PageCount := 3;
    Pages.CurrentPage := 2;
    Other.SetFocus;
    Before := Pixels(Pages);
    Check(GetKeyboardState(Keys), 'Cannot save keyboard state');
    TabKeys := Keys;
    TabKeys[VK_TAB] := TabKeys[VK_TAB] or $80;
    Check(SetKeyboardState(TabKeys), 'Cannot set keyboard state');
    try
      Pages.SetFocus;
    finally
      Check(SetKeyboardState(Keys), 'Cannot restore keyboard state');
    end;
    After := Pixels(Pages);
    W := Round(Pages.Width);
    H := Round(Pages.Height);
    X := DaisyFieldHeight(Pages.SizeKind) - 2;
    Check(Before[(H div 2) * W + X] = After[(H div 2) * W + X],
      'Pagination focus added a border over the adjacent cell');
    Check(Before[DaisyFieldHeight(Pages.SizeKind) + DaisyFieldHeight(Pages.SizeKind) div 2] <>
      After[DaisyFieldHeight(Pages.SizeKind) + DaisyFieldHeight(Pages.SizeKind) div 2],
      'Pagination keyboard focus is not visible on the active cell boundary');
  finally
    Other.Free;
    Pages.Free;
  end;
end;

procedure TestOptionFocus(Form: TForm);
const
  Classes: array[0..4] of TComponentClass = (
{$IFDEF CAPTION_FMX}
    TDaisyFmxToggle, TDaisyFmxThemeController, TDaisyFmxCheckBox, TDaisyFmxRadio, TDaisyFmxThemeController);
{$ELSE}
    TDaisyToggle, TDaisyThemeController, TDaisyCheckBox, TDaisyRadio, TDaisyThemeController);
{$ENDIF}
var
  Kind: TComponentClass;
  ThemeKind: TDaisyThemeKind;
  C: TDaisyControl;
  Other: TButton;
  Before, After: TArray<Cardinal>;
  Keys, TabKeys: TKeyboardState;
  W, Top, X, CheckedValue, ClassIndex, Side: Integer;
  OriginalTheme: TDaisyThemeKind;
begin
  OriginalTheme := DaisyThemes.Current;
  Other := TButton.Create(Form);
  try
    Other.Parent := Form;
    Other.SetBounds(100, 20, 100, 40);
    for ClassIndex := Low(Classes) to High(Classes) do
      for ThemeKind in [dtCorporate, dtDark] do
        for CheckedValue := 0 to 1 do
      begin
        Kind := Classes[ClassIndex];
        C := TDaisyControl(Kind.Create(Form));
        try
          if ClassIndex = 4 then
            SetOrdProp(C, 'Kind', Ord(tkCheckBox));
          C.ThemeKind := ThemeKind;
          SetOrdProp(C, 'Checked', CheckedValue);
          C.Parent := Form;
          C.SetBounds(20, 80, 52, 30);
          Other.SetFocus;
          Sleep(250);
          Before := Pixels(C);
          Check(GetKeyboardState(Keys), 'Cannot save keyboard state');
          TabKeys := Keys;
          TabKeys[VK_TAB] := TabKeys[VK_TAB] or $80;
          Check(SetKeyboardState(TabKeys), 'Cannot set keyboard state');
          try
            C.SetFocus;
          finally
            Check(SetKeyboardState(Keys), 'Cannot restore keyboard state');
          end;
          After := Pixels(C);
          W := Round(C.Width);
          Side := 24;
          X := 22;
          if ClassIndex in [2, 3] then
            X := 15
          else if ClassIndex = 4 then
          begin
            Side := 22;
            X := 14;
          end;
          Top := (Round(C.Height) - Side) div 2;
          Check(Before[(Top - 2) * W + X] = After[(Top - 2) * W + X],
            C.ClassName + ': focus added a second border');
          Check(Before[Top * W + X] <> After[Top * W + X],
            C.ClassName + ': keyboard focus is not visible on the existing border');
        finally
          C.Free;
        end;
      end;
  finally
    Other.Free;
    DaisyThemes.Current := OriginalTheme;
  end;
end;

var
  Form: TForm;
begin
  try
    Application.Initialize;
    Form := TForm.CreateNew(nil);
    try
      Form.ClientWidth := 640;
      Form.ClientHeight := 480;
      Form.Show;
      Pump;
{$IFNDEF ALERT_ONLY}
      TestButton(Form);
      TestAuraButtonRtl(Form);
      TestFormFlip(Form);
{$IFDEF CAPTION_FMX}
      TestContentObserver(Form);
{$ENDIF}
      TestUserDefinedSize(Form);
      TestFastClicks(Form);
      TestAnimatedSvgSymbols;
      TestPastelButtonColors(Form);
      TestPastelLoadingContrast(Form);
      TestPastelDropdownHighlight(Form);
{$IFDEF CAPTION_FMX}
      TestDropdownDismissal(Form);
{$ENDIF}
      TestButtonAction(Form);
      TestOtherCaptions(Form);
      TestOptionFocus(Form);
      TestDarkBadgeBorder(Form);
{$ENDIF}
      TestAlertContrast(Form);
      TestAlertBackground(Form);
{$IFNDEF ALERT_ONLY}
      TestNeutralRadioContrast(Form);
      TestNeutralRangeContrast(Form);
      TestButtonFocusBorder(Form);
      TestPaginationFocusBorder(Form);
{$ENDIF}
    finally
      Form.Free;
    end;
{$IFDEF ALERT_ONLY}
    Writeln('PASS: alert backgrounds and contrast');
{$ELSE}
    Writeln('PASS: caption wrapping, alignment, resizing, SVG, RTL and streaming');
{$ENDIF}
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
