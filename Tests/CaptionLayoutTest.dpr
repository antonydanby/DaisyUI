program CaptionLayoutTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo,
{$IFDEF CAPTION_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics,
  Daisy.FMX.Control, Daisy.FMX.Button, Daisy.FMX.Badge, Daisy.FMX.Dropdown,
  Daisy.FMX.LoadingButton, Daisy.FMX.CheckBox, Daisy.FMX.Radio, Daisy.FMX.Toggle,
  Daisy.FMX.ThemeController,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics,
  Daisy.VCL.Control, Daisy.VCL.Button, Daisy.VCL.Badge, Daisy.VCL.Dropdown,
  Daisy.VCL.LoadingButton, Daisy.VCL.CheckBox, Daisy.VCL.Radio, Daisy.VCL.Toggle,
  Daisy.VCL.ThemeController,
{$ENDIF}
  Daisy.Theme;

type
  TCaptionAccess = class(TDaisyControl)
  public
    property WordWrap;
    property CaptionAlignment;
  end;
{$IFDEF CAPTION_FMX}
  TButton = TDaisyFmxButton;
{$ELSE}
  TButton = TDaisyButton;
{$ENDIF}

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
      TestButton(Form);
      TestOtherCaptions(Form);
    finally
      Form.Free;
    end;
    Writeln('PASS: caption wrapping, alignment, resizing, SVG, RTL and streaming');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
