program ContainerTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo,
{$IFDEF CONTAINERS_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.StdCtrls, FMX.Graphics,
  Daisy.FMX.Control, Daisy.FMX.Join, Daisy.FMX.ScrollBox, Daisy.FMX.Button,
  Daisy.FMX.FormStyler, Daisy.FMX.PageControl, Daisy.FMX.Card, Daisy.FMX.Panel,
  Daisy.FMX.TitleBarPanel,
{$ELSE}
  Winapi.Windows, Winapi.Messages, Vcl.Forms, Vcl.Controls, Vcl.StdCtrls, Vcl.Graphics,
  Daisy.VCL.Control, Daisy.VCL.Join, Daisy.VCL.ScrollBox, Daisy.VCL.Button,
  Daisy.VCL.FormStyler, Daisy.VCL.PageControl, Daisy.VCL.Card, Daisy.VCL.Panel,
{$ENDIF}
  Daisy.Theme, Daisy.Containers;

type
{$IFDEF CONTAINERS_FMX}
  TJoin = TDaisyFmxJoin;
  TScrollBox = TDaisyFmxScrollBox;
  TButton = TDaisyFmxButton;
  TFormStyler = TDaisyFmxFormStyler;
  TSheet = TDaisyFmxTabSheet;
  TCard = TDaisyFmxCard;
  TPanel = TDaisyFmxPanel;
{$ELSE}
  TJoin = TDaisyJoin;
  TScrollBox = TDaisyScrollBox;
  TButton = TDaisyButton;
  TFormStyler = TDaisyFormStyler;
  TSheet = TDaisyTabSheet;
  TCard = TDaisyCard;
  TPanel = TDaisyPanel;
{$ENDIF}
  TScrollAccess = class(TScrollBox);
  TDesignForm = class(TForm)
    procedure BeginDesign;
  end;
  TDesignButton = class(TButton)
    function NormalColors: TDaisyColors;
  end;
  TDesignCard = class(TCard)
    function NormalColors: TDaisyColors;
  end;
  TDesignPanel = class(TPanel)
    function NormalColors: TDaisyColors;
  end;
{$IFDEF CONTAINERS_FMX}
  TDesignTitleBar = class(TDaisyFmxTitleBarPanel)
    function NormalColors: TDaisyColors;
  end;
{$ENDIF}
  TNotifyCounter = class
    Count: Integer;
    procedure Notify(Sender: TObject);
  end;
  TEvents = class
    Changes, Clicks, Scrolls: Integer;
    procedure Change(Sender: TObject);
    procedure Click(Sender: TObject);
    procedure Scroll(Sender: TObject);
  end;

procedure TNotifyCounter.Notify(Sender: TObject);
begin
  Inc(Count);
end;

procedure TEvents.Change(Sender: TObject);
begin
  Inc(Changes);
end;

procedure TEvents.Click(Sender: TObject);
begin
  Inc(Clicks);
end;

procedure TEvents.Scroll(Sender: TObject);
begin
  Inc(Scrolls);
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then raise Exception.Create(AMessage);
end;

procedure TestThemeNames;
var
  Kind: TDaisyThemeKind;
  Rejected: Boolean;
begin
  for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
    Check(DaisyThemeFromCaption(LowerCase(DaisyThemeCaption(Kind))) = Kind,
      'Theme caption did not round-trip');
  Rejected := False;
  try
    DaisyThemeFromCaption('not a theme');
  except
    on E: EArgumentException do Rejected := True;
  end;
  Check(Rejected, 'Unknown theme caption was not rejected');
end;

procedure TDesignForm.BeginDesign;
begin
  SetDesigning(True);
end;

function TDesignButton.NormalColors: TDaisyColors;
begin
  Result := DefaultStyleColors(dstNormal);
end;

function TDesignCard.NormalColors: TDaisyColors;
begin
  Result := DefaultStyleColors(dstNormal);
end;

function TDesignPanel.NormalColors: TDaisyColors;
begin
  Result := DefaultStyleColors(dstNormal);
end;

{$IFDEF CONTAINERS_FMX}
function TDesignTitleBar.NormalColors: TDaisyColors;
begin
  Result := DefaultStyleColors(dstNormal);
end;
{$ENDIF}

function DesignControlPixel(C: TDaisyControl; X, Y: Integer): TAlphaColor;
var
  Bitmap: TBitmap;
{$IFDEF CONTAINERS_FMX}
  Data: TBitmapData;
{$ELSE}
  Color: TColor;
{$ENDIF}
begin
  Application.ProcessMessages;
{$IFDEF CONTAINERS_FMX}
  Bitmap := C.MakeScreenshot;
{$ELSE}
  Bitmap := TBitmap.Create;
  Bitmap.SetSize(C.Width, C.Height);
  C.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
  try
{$IFDEF CONTAINERS_FMX}
    Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot map design control screenshot');
    try
      Result := Data.GetPixel(X, Y);
    finally
      Bitmap.Unmap(Data);
    end;
{$ELSE}
    Color := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
    Result := $FF000000 or (Cardinal(GetRValue(Color)) shl 16) or
      (Cardinal(GetGValue(Color)) shl 8) or Cardinal(GetBValue(Color));
{$ENDIF}
  finally
    Bitmap.Free;
  end;
end;

procedure TestDesignThemePreview;
var
  F1, F2: TDesignForm;
  Styler1, Styler2: TFormStyler;
  Button: TDesignButton;
  Card: TDesignCard;
  Panel: TDesignPanel;
  Label1: TLabel;
  Stream: TMemoryStream;
  SavedTheme: TDaisyThemeKind;
  LTheme: TDaisyTheme;
{$IFDEF CONTAINERS_FMX}
  TitleBar: TDesignTitleBar;
{$ENDIF}
begin
  SavedTheme := DaisyThemes.Current;
  DaisyThemes.Current := dtCorporate;
  F1 := TDesignForm.CreateNew(nil);
  F2 := TDesignForm.CreateNew(nil);
  Stream := TMemoryStream.Create;
  try
    F1.BeginDesign;
    F2.BeginDesign;
    Styler1 := TFormStyler.Create(F1);
    Styler2 := TFormStyler.Create(F2);
    Button := TDesignButton.Create(F1);
    Button.Parent := F1;
    Card := TDesignCard.Create(F1);
    Card.Parent := F1;
    Panel := TDesignPanel.Create(F1);
    Panel.Parent := F1;
    Panel.Style := dsOutline;
    Label1 := TLabel.Create(F1);
    Label1.Parent := F1;
{$IFDEF CONTAINERS_FMX}
    TitleBar := TDesignTitleBar.Create(F1);
    TitleBar.Parent := F1;
{$ENDIF}
    Check(csDesigning in Styler1.ComponentState, 'Styler is not in design mode');
    Check(csDesigning in Button.ComponentState, 'Button is not in design mode');

    Styler2.Theme := dtPastel;
    Styler1.Theme := dtDark;
    LTheme := DaisyGetTheme(dtDark);
    Check(DaisyThemes.Current = dtCorporate, 'Designer changed the global theme');
    Check(Button.Theme.Base200 = LTheme.Base200, 'Inherited button did not preview the form theme');
    Check(Card.NormalColors.Background = LTheme.Base100,
      'Dark card did not use the selected design-theme background');
    Check(DesignControlPixel(Card, 40, 40) = Card.NormalColors.Background,
      'Dark card preview did not render the design theme');
{$IFDEF CONTAINERS_FMX}
    Check(F1.Fill.Color = LTheme.Base200, 'FMX form did not preview Base-200');
    Check(Label1.TextSettings.FontColor = LTheme.BaseContent, 'FMX label did not preview text colour');
    Check(F2.Fill.Color = DaisyGetTheme(dtPastel).Base200, 'Another FMX form changed theme');
    Check(TitleBar.NormalColors.Background = LTheme.Base200, 'FMX title bar did not preview the form theme');
    Styler1.ThemedTitleBar := False;
    Check(TitleBar.NormalColors.Background = $FFF3F3F3, 'FMX title bar ignored the designer opt-out');
    Styler1.ThemedTitleBar := True;
{$ELSE}
    Check(F1.Color = DaisyToColor(LTheme.Base200), 'VCL form did not preview Base-200');
    Check(Label1.Font.Color = DaisyToColor(LTheme.BaseContent), 'VCL label did not preview text colour');
    Check(F2.Color = DaisyToColor(DaisyGetTheme(dtPastel).Base200), 'Another VCL form changed theme');
{$ENDIF}
    Button.ThemeKind := dtLight;
    Check(Button.Theme.Base200 = DaisyGetTheme(dtLight).Base200, 'Explicit button theme was overridden');
    Button.ThemeKind := dtInherit;
    Styler1.Background := dbBase100;
{$IFDEF CONTAINERS_FMX}
    Check(F1.Fill.Color = LTheme.Base100, 'FMX Base-100 option did not update the preview');
{$ELSE}
    Check(F1.Color = DaisyToColor(LTheme.Base100), 'VCL Base-100 option did not update the preview');
{$ENDIF}
    Styler1.Background := dbBase300;
{$IFDEF CONTAINERS_FMX}
    Check(F1.Fill.Color = LTheme.Base300, 'FMX Base-300 option did not update the preview');
{$ELSE}
    Check(F1.Color = DaisyToColor(LTheme.Base300), 'VCL Base-300 option did not update the preview');
{$ENDIF}
    Check(TDaisyControl.TitleBarBackground(F1, DaisyGetTheme(dtDark, dbBase300)) = LTheme.Base300,
      'Title bar did not follow Base-300');
    Styler1.Background := dbBase200;
    Stream.WriteComponent(Styler1);
    Stream.Position := 0;
    Stream.ReadComponent(Styler2);
    Check(Styler2.Theme = dtDark, 'Design theme did not stream');
{$IFDEF CONTAINERS_FMX}
    Check(F2.Fill.Color = LTheme.Base200, 'Loaded FMX styler did not restore the preview');
{$ELSE}
    Check(F2.Color = DaisyToColor(LTheme.Base200), 'Loaded VCL styler did not restore the preview');
{$ENDIF}
    Styler1.Theme := dtWireframe;
    LTheme := DaisyGetTheme(dtWireframe);
    Check(DesignControlPixel(Card, 40, 40) = LTheme.Base100,
      'Card preview did not repaint with the new design theme');
    Check(Button.NormalColors.Border = DaisyMix(LTheme.Base100, LTheme.BaseContent, 0.2),
      'Design button did not use its theme-specific border');
    Check(Panel.NormalColors.Border = DaisyMix(LTheme.Base100, LTheme.BaseContent, 0.2),
      'Design panel did not use its theme-specific border');
    Check(DaisyThemes.Current = dtCorporate, 'Designer preview changed the global theme');
    Check(Styler2.Theme = dtDark, 'Another form''s theme property changed');
    Styler2.Theme := dtInherit;
    DaisyThemes.Current := dtPastel;
{$IFDEF CONTAINERS_FMX}
    Check(F2.Fill.Color = DaisyGetTheme(dtPastel).Base200, 'FMX inherited form did not follow global theme');
    Check(F1.Fill.Color = LTheme.Base200, 'FMX explicit design theme followed global theme');
{$ELSE}
    Check(F2.Color = DaisyToColor(DaisyGetTheme(dtPastel).Base200), 'VCL inherited form did not follow global theme');
    Check(F1.Color = DaisyToColor(LTheme.Base200), 'VCL explicit design theme followed global theme');
{$ENDIF}
    Styler1.StyleForm := False;
    Styler1.StyleStdControls := False;
    Styler1.Theme := dtDark;
{$IFDEF CONTAINERS_FMX}
    Check(F1.Fill.Color = LTheme.Base200, 'FMX StyleForm=False changed the form');
    Check(Label1.TextSettings.FontColor = LTheme.BaseContent, 'FMX StyleStdControls=False changed the label');
{$ELSE}
    Check(F1.Color = DaisyToColor(LTheme.Base200), 'VCL StyleForm=False changed the form');
    Check(Label1.Font.Color = DaisyToColor(LTheme.BaseContent), 'VCL StyleStdControls=False changed the label');
{$ENDIF}
    Check(Button.Theme.Base200 = DaisyGetTheme(dtDark).Base200, 'Daisy controls stopped previewing when form styling was disabled');
  finally
    Stream.Free;
    F2.Free;
    F1.Free;
    DaisyThemes.Current := SavedTheme;
  end;
end;

procedure TestBackgroundDefaults;
var
  Styler, StylerCopy: TFormStyler;
  Sheet, SheetCopy: TSheet;
  Stream: TMemoryStream;
  Text: TStringStream;
  Background: TDaisyBackground;
  SavedKind: TDaisyThemeKind;
  SavedBackground: TDaisyBackground;
begin
  SavedKind := DaisyThemes.Current;
  SavedBackground := DaisyThemes.Background;
  Styler := TFormStyler.Create(nil);
  StylerCopy := TFormStyler.Create(nil);
  Sheet := TSheet.Create(nil);
  SheetCopy := TSheet.Create(nil);
  Stream := TMemoryStream.Create;
  try
    Check(Styler.Background = dbBase200, 'New form styler must default to Base-200');
    Check(GetPropInfo(Styler.ClassInfo, 'Base200Background') = nil, 'Legacy form property remains published');
    Check(Sheet.Background = dbBase200, 'New tab must default to Base-200');
    Styler.Background := dbBase100;
    Sheet.Background := dbBase300;
    Stream.WriteComponent(Styler);
    Stream.Position := 0;
    Stream.ReadComponent(StylerCopy);
    Check(StylerCopy.Background = dbBase100, 'Form backdrop opt-out did not persist');
    for Background := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      Styler.Background := Background;
      Stream.Clear;
      Stream.WriteComponent(Styler);
      Stream.Position := 0;
      StylerCopy.Background := dbBase200;
      Stream.ReadComponent(StylerCopy);
      Check(StylerCopy.Background = Background, 'Form background did not round-trip');
    end;
    Text := TStringStream.Create('object Styler: ' + Styler.ClassName + sLineBreak +
      '  Base200Background = False' + sLineBreak + 'end' + sLineBreak);
    try
      Stream.Clear;
      ObjectTextToBinary(Text, Stream);
      Stream.Position := 0;
      Stream.ReadComponent(StylerCopy);
      Check(StylerCopy.Background = dbBase100, 'Legacy form background did not load');
    finally
      Text.Free;
    end;
    Stream.Clear;
    Stream.WriteComponent(Sheet);
    Stream.Position := 0;
    Stream.ReadComponent(SheetCopy);
    Check(SheetCopy.Background = dbBase300, 'Tab background did not persist');
  finally
    Stream.Free;
    SheetCopy.Free;
    Sheet.Free;
    StylerCopy.Free;
    Styler.Free;
    DaisyThemes.Apply(SavedKind, SavedBackground);
  end;
end;

procedure TestBackgroundSwap;
var
  LTheme, LSwapped: TDaisyTheme;
  LNotified: Integer;
  SavedKind: TDaisyThemeKind;
  SavedBackground: TDaisyBackground;
  Counter: TNotifyCounter;
begin
  SavedKind := DaisyThemes.Current;
  SavedBackground := DaisyThemes.Background;
  Counter := TNotifyCounter.Create;
  try
    LTheme := DaisyGetTheme(dtCorporate, dbBase200);
    LSwapped := DaisyGetTheme(dtCorporate, dbBase100);
    Check((LSwapped.Base100 = LTheme.Base200) and (LSwapped.Base200 = LTheme.Base100) and
      (LSwapped.Base300 = LTheme.Base300), 'Base-100 did not swap Base-100 and Base-200');
    LSwapped := DaisyGetTheme(dtCorporate, dbBase300);
    Check((LSwapped.Base100 = LTheme.Base100) and (LSwapped.Base200 = LTheme.Base300) and
      (LSwapped.Base300 = LTheme.Base200), 'Base-300 did not swap Base-200 and Base-300');
    Check((LSwapped.BorderColor = LTheme.BorderColor) and (LSwapped.Primary = LTheme.Primary),
      'Swap changed more than the base surfaces');
    LSwapped := DaisyGetTheme(dtCorporate, dbBase200);
    Check((LSwapped.Base100 = LTheme.Base100) and (LSwapped.Base200 = LTheme.Base200) and
      (LSwapped.Base300 = LTheme.Base300), 'Base-200 did not restore the original values');
    DaisyThemes.AddListener(Counter.Notify);
    try
      DaisyThemes.Apply(dtCorporate, dbBase100);
      DaisyThemes.Apply(dtCorporate, dbBase100);
      LNotified := Counter.Count;
      Check(LNotified = 1, 'Apply must notify once and only on a change');
      Check(DaisyGetTheme(dtInherit).Base200 = LTheme.Base100, 'Global background did not reach inherited themes');
      DaisyThemes.Apply(dtCorporate, dbBase200);
      Check(DaisyGetTheme(dtInherit).Base200 = LTheme.Base200, 'Base-200 did not restore the global theme');
    finally
      DaisyThemes.RemoveListener(Counter.Notify);
    end;
  finally
    Counter.Free;
    DaisyThemes.Apply(SavedKind, SavedBackground);
  end;
end;

function LeftOf(C: TControl): Integer;
begin
{$IFDEF CONTAINERS_FMX}
  Result := Round(C.Position.X);
{$ELSE}
  Result := C.Left;
{$ENDIF}
end;

function TopOf(C: TControl): Integer;
begin
{$IFDEF CONTAINERS_FMX}
  Result := Round(C.Position.Y);
{$ELSE}
  Result := C.Top;
{$ENDIF}
end;

procedure TestJoin(F: TForm; Events: TEvents);
var
  J: TJoin;
  B: array[0..2] of TButton;
  I: Integer;
  SavedWidth: Single;
begin
  J := TJoin.Create(F);
  try
    J.Parent := F;
    J.SetBounds(0, 0, 360, 140);
    for I := 0 to 2 do
    begin
      B[I] := TButton.Create(J);
      B[I].SetBounds(0, 0, 100, 40);
      B[I].CornerRadius := 16;
      B[I].Parent := J;
    end;
    J.LayoutItems;
    Check(LeftOf(B[1]) = 100 - DaisyGetTheme(dtLight).BorderWidth,
      'Horizontal join does not share its inner border');
    Check(B[0].JoinCorners = [dcTopLeft, dcBottomLeft], 'First join corners');
    Check(B[1].JoinCorners = [], 'Middle join corners');
    Check(B[2].JoinCorners = [dcTopRight, dcBottomRight], 'Last join corners');
    J.Direction := jdVertical;
    Check(TopOf(B[1]) = 40 - DaisyGetTheme(dtLight).BorderWidth, 'Vertical join bounds');
    Check(B[0].JoinCorners = [dcTopLeft, dcTopRight], 'Vertical first corners');
    Check(B[2].JoinCorners = [dcBottomLeft, dcBottomRight], 'Vertical last corners');
    J.Responsive := True;
    J.Breakpoint := 300;
    SavedWidth := B[0].Width;
    for I := 1 to 5 do
    begin
      J.Width := 280;
      Check(J.IsVertical, 'Responsive join did not become vertical');
      J.Width := 360;
      Check(not J.IsVertical, 'Responsive join did not become horizontal');
      Check(B[0].Width = SavedWidth, 'Responsive layout destroyed item dimensions');
    end;
    J.SingleSelect := True;
    J.OnChange := Events.Change;
    B[1].OnClick := Events.Click;
    B[1].Click;
    B[1].Click;
    Check((J.SelectedIndex = 1) and (Events.Changes = 1) and (Events.Clicks = 2),
      'Single selection must preserve OnClick and emit one change');
    B[1].Visible := False;
    Check(LeftOf(B[2]) = LeftOf(B[0]) + Round(B[0].Width) - 1, 'Hidden join item leaves a gap');
    J.ParentBiDiMode := False;
    J.BiDiMode := bdRightToLeft;
    Check(LeftOf(B[0]) > LeftOf(B[2]), 'RTL join order');
    B[2].Parent := F;
    Check(B[2].JoinCorners = DaisyAllCorners, 'Reparented member retained join corners');
    Check(B[2].CornerRadius = 16, 'Join overwrote user radius');
    B[2].Free;
    B[0].Free;
  finally
    J.Free;
  end;
end;

procedure TestScroll(F: TForm; Events: TEvents);
var
  S: TScrollBox;
  B: TButton;
  Stream, TextStream: TMemoryStream;
  Copy: TScrollBox;
  Text: AnsiString;
  Key: Word;
  OldPosition: Integer;
{$IFDEF CONTAINERS_FMX}
  Handled: Boolean;
  KeyChar: WideChar;
{$ENDIF}
begin
  S := TScrollBox.Create(F);
  Stream := TMemoryStream.Create;
  TextStream := TMemoryStream.Create;
  try
    S.Parent := F;
    S.SetBounds(0, 160, 240, 180);
    B := TButton.Create(S);
    B.Name := 'FarButton';
    B.SetBounds(500, 700, 100, 40);
    B.Parent := S;
    Check(B.Parent = S.Content, 'ScrollBox must redirect designer children to content');
    Check((S.ExtentWidth = 600) and (S.ExtentHeight = 740), 'Automatic content extents');
    S.OnScroll := Events.Scroll;
    S.ScrollTo(MaxInt, MaxInt);
    Check((S.HorzPosition = S.ExtentWidth - S.ViewWidth) and
      (S.VertPosition = S.ExtentHeight - S.ViewHeight), 'Scroll position did not clamp');
    Check(Events.Scrolls = 1, 'Clamping emitted duplicate scroll notifications');
    S.ScrollTo(MaxInt, MaxInt);
    Check(Events.Scrolls = 1, 'Unchanged clamped position emitted a scroll event');
    S.ScrollTo(0, 0);
    S.ScrollInView(B);
    Check((S.HorzPosition > 0) and (S.VertPosition > 0), 'ScrollInView failed');
    Check((LeftOf(B) = 500) and (TopOf(B) = 700), 'Scrolling changed child coordinates');
    S.ScrollTo(0, 0);
{$IFDEF CONTAINERS_FMX}
    Handled := False;
    TScrollAccess(S).MouseWheel([], -120, Handled);
    Check(Handled and (S.VertPosition = 40), 'Mouse wheel did not scroll vertically');
    Handled := False;
    TScrollAccess(S).MouseWheel([ssShift], -120, Handled);
{$ELSE}
    TScrollAccess(S).DoMouseWheel([], -120, Point(0, 0));
    Check(S.VertPosition = 40, 'Mouse wheel did not scroll vertically');
    TScrollAccess(S).DoMouseWheel([ssShift], -120, Point(0, 0));
{$ENDIF}
    Check(S.HorzPosition = 40, 'Shift-wheel did not scroll horizontally');
    S.ScrollTo(0, 0);
    TScrollAccess(S).MouseDown(TMouseButton.mbLeft, [], Round(S.Width) - 6, 8);
    Check(S.VertPosition < 3, 'Grabbing the thumb moved the viewport');
    TScrollAccess(S).MouseMove([ssLeft], Round(S.Width) - 6, S.ViewHeight - 3);
    TScrollAccess(S).MouseUp(TMouseButton.mbLeft, [], Round(S.Width) - 6, S.ViewHeight - 3);
    Check(S.VertPosition = S.ExtentHeight - S.ViewHeight, 'Vertical thumb could not reach end');
    S.ScrollTo(0, 0);
    TScrollAccess(S).MouseDown(TMouseButton.mbLeft, [], 8, Round(S.Height) - 6);
    TScrollAccess(S).MouseMove([ssLeft], S.ViewWidth - 3, Round(S.Height) - 6);
    TScrollAccess(S).MouseUp(TMouseButton.mbLeft, [], S.ViewWidth - 3, Round(S.Height) - 6);
    Check(S.HorzPosition = S.ExtentWidth - S.ViewWidth, 'Horizontal thumb could not reach end');
{$IFNDEF CONTAINERS_FMX}
    Check(S.Perform(WM_GETDLGCODE, 0, 0) and DLGC_WANTARROWS <> 0,
      'Dialog navigation intercepts ScrollBox arrow keys');
    S.ScrollTo(0, 0);
    B.SetFocus;
    Check(S.VertPosition > 0, 'VCL focus navigation did not reveal the child');
{$ENDIF}
    Key := vkEnd;
{$IFDEF CONTAINERS_FMX}
    KeyChar := #0;
    TScrollAccess(S).KeyDown(Key, KeyChar, []);
{$ELSE}
    TScrollAccess(S).KeyDown(Key, []);
{$ENDIF}
    Check((Key = 0) and (S.VertPosition = S.ExtentHeight - S.ViewHeight), 'Keyboard End');
    S.OnScroll := nil;
    Stream.WriteComponent(S);
    Stream.Position := 0;
    ObjectBinaryToText(Stream, TextStream);
    SetLength(Text, TextStream.Size);
    TextStream.Position := 0;
    TextStream.ReadBuffer(Text[1], Length(Text));
    Check(Pos('FarButton', string(Text)) > 0, 'Stream lost content children');
    Check(Pos('ScrollSurface', string(Text)) = 0, 'Stream exposed internal surfaces');
    Stream.Position := 0;
    Copy := TScrollBox.Create(F);
    try
      Copy.Parent := F;
      Stream.ReadComponent(Copy);
      Copy.UpdateScrollBars;
      Check((Copy.FindComponent('FarButton') is TButton) and
        (TButton(Copy.FindComponent('FarButton')).Parent = Copy.Content),
        'Streaming did not restore child parenting');
      Check((Copy.ExtentWidth = 600) and (Copy.VertPosition > 0), 'Streaming lost range/position');
    finally
      Copy.Free;
    end;
    B.Visible := False;
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Hidden content did not shrink range');
    B.Visible := True;
    S.ScrollTo(100, 200);
    B.Free;
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Removed content did not shrink range');
    S.ContentWidth := 800;
    S.ContentHeight := 900;
    S.ScrollTo(100, 200);
    S.SetBounds(0, 160, 1000, 1000);
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Resize did not clamp positions');
    S.ContentWidth := 0;
    S.ContentHeight := 0;
    B := TButton.Create(S);
    B.Parent := S;
{$IFDEF CONTAINERS_FMX}
    B.Align := TAlignLayout.Client;
{$ELSE}
    B.Align := alClient;
{$ENDIF}
    S.SetBounds(0, 160, 240, 180);
    S.UpdateScrollBars;
    Check((S.ExtentWidth = S.ViewWidth) and (S.ExtentHeight = S.ViewHeight),
      'Client-aligned content retained stale oversized extents after resize');
    S.ContentHeight := 800;
    S.ScrollTo(0, 100);
    OldPosition := S.VertPosition;
    S.ParentBiDiMode := False;
    S.BiDiMode := bdRightToLeft;
    S.UpdateScrollBars;
    S.ScrollBy(0, 40);
    Check(S.VertPosition = OldPosition + 40, 'RTL scrolling changed logical positions');
  finally
    TextStream.Free;
    Stream.Free;
    S.Free;
  end;
end;

var
  F: TForm;
  Events: TEvents;
begin
  try
    Application.Initialize;
    TestBackgroundDefaults;
    TestBackgroundSwap;
    TestThemeNames;
    TestDesignThemePreview;
    DaisyThemes.Current := dtLight;
    System.Classes.RegisterClass(TScrollBox);
    System.Classes.RegisterClass(TButton);
    F := TForm.CreateNew(nil);
    Events := TEvents.Create;
    try
      F.ClientWidth := 800;
      F.ClientHeight := 600;
      F.Show;
      Application.ProcessMessages;
      Writeln('Join');
      TestJoin(F, Events);
      Writeln('ScrollBox');
      TestScroll(F, Events);
    finally
      Events.Free;
      F.Free;
    end;
    Writeln('PASS Join and ScrollBox layout, interactions, range and streaming');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
