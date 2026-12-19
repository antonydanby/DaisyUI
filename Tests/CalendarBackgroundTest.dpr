program CalendarBackgroundTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo,
  System.DateUtils, System.Math,
{$IFDEF CALENDAR_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.FMX.Calendar,
  Daisy.FMX.Button,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.VCL.Calendar, Daisy.VCL.Button,
{$ENDIF}
  Daisy.Theme, Daisy.Calendars;

type
{$IFDEF CALENDAR_FMX}
  TCalendarProbe = class(TDaisyFmxCalendar)
{$ELSE}
  TCalendarProbe = class(TDaisyCalendar)
{$ENDIF}
  public
    function ColorsFor(AState: TDaisyState): TDaisyColors;
    procedure HoverArrow(out X, Y: Integer);
    procedure HoverDate(ADate: TDateTime; out X, Y: Integer);
    function PixelAt(X, Y: Integer): Cardinal;
  end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

function TCalendarProbe.ColorsFor(AState: TDaisyState): TDaisyColors;
begin
  Result := DefaultStyleColors(AState);
end;

procedure TCalendarProbe.HoverArrow(out X, Y: Integer);
begin
{$IFDEF CALENDAR_FMX}
  X := Round(ContentRect.Left + 8);
  Y := Round(ContentRect.Top + 8);
{$ELSE}
  X := ContentRect.Left + ScaleValue(8);
  Y := ContentRect.Top + ScaleValue(8);
{$ENDIF}
  MouseMove([], X, Y);
end;

procedure TCalendarProbe.HoverDate(ADate: TDateTime; out X, Y: Integer);
var
{$IFDEF CALENDAR_FMX}
  LInner: TRectF;
  LHeader, LWeek: Single;
{$ELSE}
  LInner: TRect;
  LHeader, LWeek: Integer;
{$ENDIF}
  I: Integer;
  LX, LY, LW, LH: Single;
begin
  I := 0;
  while (I < DaisyCalendarCells) and
    not SameDate(DaisyCalendarCellDate(ViewMonth, FirstDayOfWeek, I), ADate) do
    Inc(I);
  Check(I < DaisyCalendarCells, 'Date not found in calendar');
  LInner := ContentRect;
{$IFDEF CALENDAR_FMX}
  LHeader := 36;
  LWeek := 28;
{$ELSE}
  LHeader := ScaleValue(36);
  LWeek := ScaleValue(28);
{$ENDIF}
  LW := LInner.Width / 7;
  LH := (LInner.Height - LHeader - LWeek) / 6;
  LX := LInner.Left + (I mod 7 + 0.5) * LW;
  LY := LInner.Top + LHeader + LWeek + (I div 7 + 0.5) * LH;
  MouseMove([], Round(LX), Round(LY));
  X := Round(LX - Min(LW, LH) / 4);
  Y := Round(LY - Min(LW, LH) / 4);
end;

function TCalendarProbe.PixelAt(X, Y: Integer): Cardinal;
var
  LBitmap: TBitmap;
{$IFDEF CALENDAR_FMX}
  LData: TBitmapData;
{$ENDIF}
begin
  Application.ProcessMessages;
{$IFDEF CALENDAR_FMX}
  LBitmap := MakeScreenshot;
{$ELSE}
  LBitmap := TBitmap.Create;
  LBitmap.SetSize(Width, Height);
  PaintTo(LBitmap.Canvas, 0, 0);
{$ENDIF}
  try
{$IFDEF CALENDAR_FMX}
    Check(LBitmap.Map(TMapAccess.Read, LData), 'Cannot map calendar screenshot');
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
{$IFDEF CALENDAR_FMX}
  Result := Cardinal(AColor) and $FFFFFF;
{$ELSE}
  Result := ((Cardinal(AColor) and $FF) shl 16) or (Cardinal(AColor) and $FF00) or
    ((Cardinal(AColor) shr 16) and $FF);
{$ENDIF}
end;

procedure TestBackground(AForm: TForm);
var
  LCalendar, LCopy: TCalendarProbe;
  LStream: TMemoryStream;
  LTheme: TDaisyTheme;
  LKind: TDaisyThemeKind;
  LBackground: TDaisyBackground;
  LHover: TAlphaColor;
  X, Y: Integer;
begin
  LCalendar := TCalendarProbe.Create(AForm);
  LCopy := TCalendarProbe.Create(nil);
  LStream := TMemoryStream.Create;
  try
    Check(LCalendar.Background = dbBase100, 'Calendar background must default to Base-100');
    Check(GetPropInfo(LCalendar.ClassInfo, 'Background') <> nil, 'Background must be published');
{$IFDEF CALENDAR_FMX}
    Check(GetPropInfo(TDaisyFmxButton.ClassInfo, 'Background') = nil, 'Button background must stay hidden');
{$ELSE}
    Check(GetPropInfo(TDaisyButton.ClassInfo, 'Background') = nil, 'Button background must stay hidden');
{$ENDIF}
    LCalendar.Parent := AForm;
    LCalendar.SelectedDate := EncodeDate(2025, 6, 1);
    LCalendar.Variant := dvPrimary;
    for LKind in [dtLight, dtDark] do
    begin
      LCalendar.ThemeKind := LKind;
      LTheme := LCalendar.Theme;
      for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        LCalendar.Background := LBackground;
        Check(LCalendar.ColorsFor(dstNormal).Background = DaisyBaseColor(LTheme, LBackground),
          'Calendar resolved the wrong background');
        Check(LCalendar.PixelAt(100, 8) = ExpectedPixel(DaisyBaseColor(LTheme, LBackground)),
          'Calendar did not paint the selected background');
        if LBackground = dbBase200 then
          LHover := LTheme.Base300
        else
          LHover := LTheme.Base200;
        LCalendar.HoverArrow(X, Y);
        Check(LCalendar.PixelAt(X, Y) = ExpectedPixel(LHover), 'Arrow hover is not visible');
        LCalendar.HoverDate(EncodeDate(2025, 6, 10), X, Y);
        Check(LCalendar.PixelAt(X, Y) = ExpectedPixel(LHover), 'Day hover is not visible');
        LCalendar.HoverDate(LCalendar.SelectedDate, X, Y);
        Check(LCalendar.PixelAt(X, Y) = ExpectedPixel(LTheme.Primary),
          'Changing background changed the selected date colour');
      end;
    end;
    LCalendar.Background := dbBase300;
    LStream.WriteComponent(LCalendar);
    LStream.Position := 0;
    LStream.ReadComponent(LCopy);
    Check(LCopy.Background = dbBase300, 'Calendar background must survive streaming');
  finally
    LStream.Free;
    LCopy.Free;
    LCalendar.Free;
  end;
end;

var
  LForm: TForm;
begin
  try
    Application.Initialize;
    LForm := TForm.CreateNew(nil);
    try
      LForm.ClientWidth := 400;
      LForm.ClientHeight := 380;
      LForm.Show;
      Application.ProcessMessages;
      TestBackground(LForm);
    finally
      LForm.Free;
    end;
    Writeln('PASS: calendar backgrounds, hover, selection and streaming');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
