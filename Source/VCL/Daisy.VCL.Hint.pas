unit Daisy.VCL.Hint;

{
  The Daisy tooltip for the VCL (daisyUI "tooltip").

  A tooltip is not a control: every TDaisyControl shows one through its Hint / ShowHint
  properties. When the hint is due the control answers CM_HINTSHOW with TDaisyHintWindow
  as the hint window class and a TDaisyHintData describing the target.

  TDaisyHintWindow is a layered window with per-pixel alpha, so the rounded bubble and its
  arrow have smooth edges on any background. The bubble and arrow are drawn with GDI+;
  the text goes through DirectWrite / TDirect2DCanvas, so emoji are drawn in colour.
  A HintSVG (static or SMIL-animated, see Daisy.SVG.Animated) is drawn above the text and
  re-rendered on a timer while it animates.
}

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.GDIPAPI, Winapi.GDIPOBJ, Winapi.D2D1,
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, System.Win.ComObj,
  Vcl.Controls, Vcl.Graphics, Vcl.Forms, Vcl.Direct2D,
  Daisy.Theme, Daisy.SVG, Daisy.SVG.Animated, Daisy.Tooltips;

type
  // Describes one tooltip. A control owns it (the Application never frees hint data) and the
  // hint window copies what it needs, so nothing dangles once the hint is on screen.
  TDaisyHintData = class
  public
    SVG: string;
    ThemeKind: TDaisyThemeKind;
    Variant: TDaisyVariant;
    Placement: TDaisyHintPlacement;
    Align: TDaisyHintAlign;
    // The control (or the part of it) the tooltip points at, in screen coordinates
    Target: TRect;
    // DPI scale, 1 = 96 dpi
    Scale: Single;
    RTL: Boolean;
    RTLReading: Boolean;
    FontName: string;
    constructor Create;
    procedure Assign(ASource: TDaisyHintData);
  end;

  // A 32 bit top-down DIB section with its own memory DC
  TDaisyDIB = class
  strict private
    FDC: HDC;
    FBitmap: HBITMAP;
    FOldBitmap: HGDIOBJ;
    FBits: Pointer;
    FWidth: Integer;
    FHeight: Integer;
  public
    constructor Create(AWidth, AHeight: Integer);
    destructor Destroy; override;
    procedure Assign(ASource: TDaisyDIB);
    property DC: HDC read FDC;
    property Bits: Pointer read FBits;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

  TDaisyHintWindow = class(THintWindow)
  strict private
    FInfo: TDaisyHintData;
    FText: string;
    FAnim: TDaisyAnimatedSVG;
    FStatic: TDaisyDIB;
    FFrame: TDaisyDIB;
    FGeometry: TDaisyHintGeometry;
    FPalette: TDaisyPalette;
    FRadius: Single;
    FFontPx: Single;
    FPadX: Integer;
    FPadY: Integer;
    FSVGBox: TRectF;
    FTextRect: TRectF;
    FFading: Boolean;
    FStart: UInt64;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMShowWindow(var Message: TWMShowWindow); message WM_SHOWWINDOW;
    procedure WMTimer(var Message: TWMTimer); message WM_TIMER;
    procedure FreeSurfaces;
    function CreateLayout(const AText: string; AMaxWidth: Single): IDWriteTextLayout;
    function MeasureText(const AText: string; AMaxWidth: Single): TSizeF;
    function SVGSize: Integer;
    procedure Measure(const AText: string; out ABubble: TSize; out ATextSize: TSizeF);
    procedure Layout(const AText: string);
    procedure DrawBubble(AGraphics: TGPGraphics);
    procedure DrawText(ADIB: TDaisyDIB; AGraphics: TGPGraphics);
    procedure Compose;
    procedure Present(ASeconds: Double);
    procedure DrawAnimation(ADIB: TDaisyDIB; ASeconds: Double);
    procedure Display(const AHint: string; AOwner: HWND);
    procedure WMNCHitTest(var Message: TWMNCHitTest); message WM_NCHITTEST;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure NCPaint(DC: HDC); override;
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function CalcHintRect(MaxWidth: Integer; const AHint: string;
      AData: TCustomData): TRect; override;
    procedure ActivateHint(Rect: TRect; const AHint: string); override;
    procedure ActivateHintData(Rect: TRect; const AHint: string; AData: TCustomData); override;
    // Shows the tooltip until HidePinned (daisyUI's tooltip-open): it is owned by AOwner, so it
    // stays above that window but not above other applications, and it does not fade in
    procedure ShowPinned(AOwner: HWND; const AHint: string; AData: TDaisyHintData);
    procedure HidePinned;
  end;

// Draws coloured SVG layers (TDaisySVG.Layers, 24 x 24 units) into ABox; AColor is used for
// currentColor. Shared by TDaisyControl.DrawSVGLayers and the hint window.
procedure DaisyDrawSVGLayers(AGraphics: TGPGraphics; const ALayers: TDaisySVGLayers;
  const ABox: TRectF; AColor: TAlphaColor);

implementation

const
  CTimerID = 1;
  CTimerMs = 16;
  // A hint that follows another within this time appears at once instead of fading in
  CReshowMs = 250;
  CSVGGap = 4;

var
  GLastHidden: UInt64 = 0;

procedure DaisyDrawSVGLayers(AGraphics: TGPGraphics; const ALayers: TDaisySVGLayers;
  const ABox: TRectF; AColor: TAlphaColor);
var
  LLayer: TDaisySVGLayer;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPen: TGPPen;
  LPoints: array of TGPPointF;
  LScale: Single;
  I, J: Integer;

  procedure LoadPoints(const APolyline: TDaisyPolyline);
  var
    K: Integer;
  begin
    SetLength(LPoints, Length(APolyline));
    for K := 0 to High(APolyline) do
      LPoints[K] := MakePoint(ABox.Left + APolyline[K].X * LScale, ABox.Top + APolyline[K].Y * LScale);
  end;

begin
  if (Length(ALayers) = 0) or (ABox.Width <= 0) then
    Exit;
  LScale := ABox.Width / 24;
  for LLayer in ALayers do
  begin
    if LLayer.HasFill then
    begin
      if LLayer.EvenOdd then
        LPath := TGPGraphicsPath.Create(FillModeAlternate)
      else
        LPath := TGPGraphicsPath.Create(FillModeWinding);
      LBrush := TGPSolidBrush.Create(TDaisySVG.LayerColor(LLayer, True, AColor));
      try
        for I := 0 to High(LLayer.Paths) do
        begin
          if Length(LLayer.Paths[I]) < 3 then
            Continue;
          LoadPoints(LLayer.Paths[I]);
          LPath.StartFigure;
          LPath.AddPolygon(PGPPointF(@LPoints[0]), Length(LPoints));
        end;
        AGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
        LPath.Free;
      end;
    end;
    if LLayer.HasStroke then
    begin
      LPath := TGPGraphicsPath.Create;
      LPen := TGPPen.Create(TDaisySVG.LayerColor(LLayer, False, AColor), LLayer.StrokeWidth * LScale);
      try
        LPen.SetLineCap(LineCapRound, LineCapRound, DashCapRound);
        LPen.SetLineJoin(LineJoinRound);
        for J := 0 to High(LLayer.Paths) do
        begin
          if Length(LLayer.Paths[J]) < 2 then
            Continue;
          LoadPoints(LLayer.Paths[J]);
          LPath.StartFigure;
          LPath.AddLines(PGPPointF(@LPoints[0]), Length(LPoints));
        end;
        AGraphics.DrawPath(LPen, LPath);
      finally
        LPen.Free;
        LPath.Free;
      end;
    end;
  end;
end;

function D2DColor(AColor: TAlphaColor): TD2D1ColorF;
var
  LRec: TAlphaColorRec;
begin
  LRec := TAlphaColorRec(AColor);
  Result := D2D1ColorF(LRec.R / 255, LRec.G / 255, LRec.B / 255, LRec.A / 255);
end;

{ TDaisyHintData }

constructor TDaisyHintData.Create;
begin
  inherited Create;
  Variant := dvDefault;
  Placement := dhpTop;
  Align := dhaCenter;
  Scale := 1;
  FontName := 'Segoe UI';
end;

procedure TDaisyHintData.Assign(ASource: TDaisyHintData);
begin
  SVG := ASource.SVG;
  ThemeKind := ASource.ThemeKind;
  Variant := ASource.Variant;
  Placement := ASource.Placement;
  Align := ASource.Align;
  Target := ASource.Target;
  Scale := ASource.Scale;
  RTL := ASource.RTL;
  RTLReading := ASource.RTLReading;
  FontName := ASource.FontName;
end;

{ TDaisyDIB }

constructor TDaisyDIB.Create(AWidth, AHeight: Integer);
var
  LInfo: TBitmapInfo;
begin
  inherited Create;
  FWidth := Max(1, AWidth);
  FHeight := Max(1, AHeight);
  ZeroMemory(@LInfo, SizeOf(LInfo));
  LInfo.bmiHeader.biSize := SizeOf(TBitmapInfoHeader);
  LInfo.bmiHeader.biWidth := FWidth;
  LInfo.bmiHeader.biHeight := -FHeight; // top-down
  LInfo.bmiHeader.biPlanes := 1;
  LInfo.bmiHeader.biBitCount := 32;
  LInfo.bmiHeader.biCompression := BI_RGB;
  FDC := CreateCompatibleDC(0);
  FBitmap := CreateDIBSection(FDC, LInfo, DIB_RGB_COLORS, FBits, 0, 0);
  if FBitmap = 0 then
  begin
    DeleteDC(FDC);
    RaiseLastOSError;
  end;
  FOldBitmap := SelectObject(FDC, FBitmap);
end;

destructor TDaisyDIB.Destroy;
begin
  if FDC <> 0 then
  begin
    SelectObject(FDC, FOldBitmap);
    DeleteDC(FDC);
  end;
  if FBitmap <> 0 then
    DeleteObject(FBitmap);
  inherited;
end;

procedure TDaisyDIB.Assign(ASource: TDaisyDIB);
begin
  Move(ASource.FBits^, FBits^, Min(FWidth * FHeight, ASource.FWidth * ASource.FHeight) * 4);
end;

{ TDaisyHintWindow }

constructor TDaisyHintWindow.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FInfo := TDaisyHintData.Create;
end;

destructor TDaisyHintWindow.Destroy;
begin
  FreeSurfaces;
  FInfo.Free;
  inherited;
end;

procedure TDaisyHintWindow.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := WS_POPUP;
  // No drop shadow: the daisyUI tooltip has none, and the bubble has its own alpha edge
  Params.WindowClass.Style := Params.WindowClass.Style and not (CS_SAVEBITS or CS_DROPSHADOW);
  Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW or WS_EX_LAYERED or WS_EX_NOACTIVATE;
end;

procedure TDaisyHintWindow.NCPaint(DC: HDC);
begin
  // The layered surface is drawn by UpdateLayeredWindow; there is no non-client area
end;

procedure TDaisyHintWindow.Paint;
begin
end;

procedure TDaisyHintWindow.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TDaisyHintWindow.WMNCHitTest(var Message: TWMNCHitTest);
begin
  Message.Result := HTTRANSPARENT;
end;

procedure TDaisyHintWindow.HidePinned;
begin
  if HandleAllocated and IsWindowVisible(Handle) then
  begin
    ShowWindow(Handle, SW_HIDE);
    Visible := False;
  end;
end;

procedure TDaisyHintWindow.WMShowWindow(var Message: TWMShowWindow);
begin
  inherited;
  if not Message.Show then
  begin
    GLastHidden := GetTickCount64;
    FreeSurfaces;
  end;
end;

procedure TDaisyHintWindow.WMTimer(var Message: TWMTimer);
var
  LSeconds: Double;
begin
  if Message.TimerID <> CTimerID then
  begin
    inherited;
    Exit;
  end;
  LSeconds := (GetTickCount64 - FStart) / 1000;
  try
    Present(LSeconds);
  except
    KillTimer(Handle, CTimerID);
    Exit;
  end;
  if (not ((FAnim <> nil) and FAnim.Animated)) and ((not FFading) or (LSeconds >= CDaisyHintFadeSeconds)) then
    KillTimer(Handle, CTimerID);
end;

procedure TDaisyHintWindow.FreeSurfaces;
begin
  if HandleAllocated then
    KillTimer(Handle, CTimerID);
  FreeAndNil(FStatic);
  FreeAndNil(FFrame);
  FreeAndNil(FAnim);
end;

function TDaisyHintWindow.CreateLayout(const AText: string; AMaxWidth: Single): IDWriteTextLayout;
var
  LFormat: IDWriteTextFormat;
begin
  OleCheck(DWriteFactory.CreateTextFormat(PWideChar(FInfo.FontName), nil, DWRITE_FONT_WEIGHT_NORMAL,
    DWRITE_FONT_STYLE_NORMAL, DWRITE_FONT_STRETCH_NORMAL, FFontPx, 'en-us', LFormat));
  LFormat.SetTextAlignment(DWRITE_TEXT_ALIGNMENT_CENTER);
  if FInfo.RTLReading then
    LFormat.SetReadingDirection(DWRITE_READING_DIRECTION_RIGHT_TO_LEFT);
  OleCheck(DWriteFactory.CreateTextLayout(PWideChar(AText), Cardinal(Length(AText)), LFormat, AMaxWidth, 10000, Result));
end;

function TDaisyHintWindow.MeasureText(const AText: string; AMaxWidth: Single): TSizeF;
var
  LMetrics: TDWriteTextMetrics;
  LBitmap: TGPBitmap;
  LGraphics: TGPGraphics;
  LFont: TGPFont;
  LBox: TGPRectF;
begin
  if TDirect2DCanvas.Supported then
  begin
    OleCheck(CreateLayout(AText, AMaxWidth).GetMetrics(LMetrics));
    Result := TSizeF.Create(LMetrics.width, LMetrics.height);
    Exit;
  end;
  // No Direct2D: GDI+ measures it (without colour emoji)
  LBitmap := TGPBitmap.Create(1, 1);
  LGraphics := TGPGraphics.Create(LBitmap);
  LFont := TGPFont.Create(FInfo.FontName, FFontPx, FontStyleRegular, UnitPixel);
  try
    LGraphics.MeasureString(AText, -1, LFont, MakeRect(0, 0, AMaxWidth, 10000.0), nil, LBox);
    Result := TSizeF.Create(LBox.Width, LBox.Height);
  finally
    LFont.Free;
    LGraphics.Free;
    LBitmap.Free;
  end;
end;

function TDaisyHintWindow.SVGSize: Integer;
begin
  if FInfo.SVG = '' then
    Result := 0
  else
    Result := Integer(Round(CDaisyHintSVGSize * FInfo.Scale));
end;

procedure TDaisyHintWindow.Measure(const AText: string; out ABubble: TSize; out ATextSize: TSizeF);
var
  LMaxText: Single;
  LContentW, LContentH, LSVG: Integer;
begin
  FFontPx := CDaisyHintFontSize * FInfo.Scale;
  FPadX := Integer(Round(CDaisyHintPaddingX * FInfo.Scale));
  FPadY := Integer(Round(CDaisyHintPaddingY * FInfo.Scale));
  ATextSize := TSizeF.Create(0, 0);
  LMaxText := Max(10, Floor(CDaisyHintMaxWidth * FInfo.Scale) - 2 * FPadX);
  if AText <> '' then
    ATextSize := MeasureText(AText, LMaxText);
  LSVG := SVGSize;
  LContentW := Max(Ceil(ATextSize.cx), LSVG);
  LContentH := Ceil(ATextSize.cy);
  if LSVG > 0 then
  begin
    Inc(LContentH, LSVG);
    if AText <> '' then
      Inc(LContentH, Round(CSVGGap * FInfo.Scale));
  end;
  ABubble := TSize.Create(LContentW + 2 * FPadX, LContentH + 2 * FPadY);
end;

procedure TDaisyHintWindow.Layout(const AText: string);
var
  LTheme: TDaisyTheme;
  LBubble: TSize;
  LTextSize: TSizeF;
  LWork: TRect;
  LContentW, LTop: Single;
  LSVG: Integer;
begin
  FText := Trim(AText);
  LTheme := DaisyGetTheme(FInfo.ThemeKind);
  FPalette := DaisyHintPalette(LTheme, FInfo.Variant);
  FRadius := LTheme.RadiusField * FInfo.Scale;
  Measure(FText, LBubble, LTextSize);
  LWork := Screen.MonitorFromRect(FInfo.Target).WorkareaRect;
  FGeometry := DaisyHintLayout(FInfo.Target, LBubble, FInfo.Placement, FInfo.Align, FRadius,
    FInfo.Scale, LWork, FInfo.RTL);

  // Content boxes, relative to the window
  LSVG := SVGSize;
  LContentW := LBubble.cx - 2 * FPadX;
  LTop := FGeometry.Bubble.Top + FPadY;
  FSVGBox := TRectF.Empty;
  FTextRect := TRectF.Empty;
  if LSVG > 0 then
  begin
    FSVGBox := TRectF.Create(FGeometry.Bubble.Left + FPadX + (LContentW - LSVG) / 2, LTop,
      FGeometry.Bubble.Left + FPadX + (LContentW + LSVG) / 2, LTop + LSVG);
    LTop := LTop + LSVG;
    if FText <> '' then
      LTop := LTop + Round(CSVGGap * FInfo.Scale);
  end;
  if FText <> '' then
    FTextRect := TRectF.Create(FGeometry.Bubble.Left + FPadX, LTop,
      FGeometry.Bubble.Left + FPadX + LContentW, LTop + Ceil(LTextSize.cy));
end;

procedure TDaisyHintWindow.DrawBubble(AGraphics: TGPGraphics);
var
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LRect: TRectF;
  LRadius, LDiameter: Single;
  LArrow: array[0..2] of TGPPointF;
begin
  LRect := FGeometry.Bubble;
  LRadius := Min(FRadius, Min(LRect.Width, LRect.Height) / 2);
  LBrush := TGPSolidBrush.Create(FPalette.Fill);
  LPath := TGPGraphicsPath.Create;
  try
    if LRadius <= 0.5 then
      LPath.AddRectangle(MakeRect(LRect.Left, LRect.Top, LRect.Width, LRect.Height))
    else
    begin
      LDiameter := LRadius * 2;
      LPath.AddArc(LRect.Left, LRect.Top, LDiameter, LDiameter, 180, 90);
      LPath.AddArc(LRect.Right - LDiameter, LRect.Top, LDiameter, LDiameter, 270, 90);
      LPath.AddArc(LRect.Right - LDiameter, LRect.Bottom - LDiameter, LDiameter, LDiameter, 0, 90);
      LPath.AddArc(LRect.Left, LRect.Bottom - LDiameter, LDiameter, LDiameter, 90, 90);
      LPath.CloseFigure;
    end;
    AGraphics.FillPath(LBrush, LPath);
    LArrow[0] := MakePoint(FGeometry.ArrowBase1.X, FGeometry.ArrowBase1.Y);
    LArrow[1] := MakePoint(FGeometry.ArrowTip.X, FGeometry.ArrowTip.Y);
    LArrow[2] := MakePoint(FGeometry.ArrowBase2.X, FGeometry.ArrowBase2.Y);
    AGraphics.FillPolygon(LBrush, PGPPointF(@LArrow[0]), 3);
  finally
    LPath.Free;
    LBrush.Free;
  end;
end;

procedure TDaisyHintWindow.DrawText(ADIB: TDaisyDIB; AGraphics: TGPGraphics);
var
  LD2D: TDirect2DCanvas;
  LBrush: ID2D1SolidColorBrush;
  LLayout: IDWriteTextLayout;
  LFont: TGPFont;
  LFormat: TGPStringFormat;
  LTextBrush: TGPSolidBrush;
begin
  if FText = '' then
    Exit;
  if not TDirect2DCanvas.Supported then
  begin
    // GDI+ draws the text (monochrome emoji) while its graphics is still alive
    LFont := TGPFont.Create(FInfo.FontName, FFontPx, FontStyleRegular, UnitPixel);
    LFormat := TGPStringFormat.Create;
    LTextBrush := TGPSolidBrush.Create(FPalette.Content);
    try
      LFormat.SetAlignment(StringAlignmentCenter);
      AGraphics.SetTextRenderingHint(TextRenderingHintAntiAlias);
      AGraphics.DrawString(FText, -1, LFont,
        MakeRect(FTextRect.Left, FTextRect.Top, FTextRect.Width + 1, FTextRect.Height + 1), LFormat, LTextBrush);
    finally
      LTextBrush.Free;
      LFormat.Free;
      LFont.Free;
    end;
    Exit;
  end;
  LLayout := CreateLayout(FText, FTextRect.Width);
  LD2D := TDirect2DCanvas.Create(ADIB.DC, Rect(0, 0, ADIB.Width, ADIB.Height));
  try
    LD2D.RenderTarget.SetDpi(96, 96); // one unit = one pixel, whatever the system DPI
    OleCheck(LD2D.RenderTarget.CreateSolidColorBrush(D2DColor(FPalette.Content), nil, LBrush));
    LD2D.BeginDraw;
    try
      LD2D.RenderTarget.DrawTextLayout(D2D1PointF(FTextRect.Left, FTextRect.Top), LLayout, LBrush,
        LD2D.DrawTextOption);
    finally
      LD2D.EndDraw;
    end;
  finally
    LD2D.Free;
  end;
end;

procedure TDaisyHintWindow.Compose;
var
  LBitmap: TGPBitmap;
  LGraphics: TGPGraphics;
  LW, LH: Integer;
begin
  LW := FGeometry.Window.Width;
  LH := FGeometry.Window.Height;
  FreeAndNil(FStatic);
  FStatic := TDaisyDIB.Create(LW, LH);
  // GDI+ draws straight into the DIB as premultiplied ARGB, which is what the layered window wants
  LBitmap := TGPBitmap.Create(LW, LH, LW * 4, PixelFormat32bppPARGB, PByte(FStatic.Bits));
  LGraphics := TGPGraphics.Create(LBitmap);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHalf);
    DrawBubble(LGraphics);
    if (FAnim <> nil) and (not FAnim.Animated) then
      DaisyDrawSVGLayers(LGraphics, FAnim.LayersAt(0), FSVGBox, FPalette.Content);
    if not TDirect2DCanvas.Supported then
      DrawText(FStatic, LGraphics);
  finally
    LGraphics.Free; // flush before Direct2D draws on the same bits
    LBitmap.Free;
  end;
  if TDirect2DCanvas.Supported then
    DrawText(FStatic, nil);
end;

procedure TDaisyHintWindow.DrawAnimation(ADIB: TDaisyDIB; ASeconds: Double);
var
  LBitmap: TGPBitmap;
  LGraphics: TGPGraphics;
begin
  LBitmap := TGPBitmap.Create(ADIB.Width, ADIB.Height, ADIB.Width * 4, PixelFormat32bppPARGB, PByte(ADIB.Bits));
  LGraphics := TGPGraphics.Create(LBitmap);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHalf);
    DaisyDrawSVGLayers(LGraphics, FAnim.LayersAt(ASeconds), FSVGBox, FPalette.Content);
  finally
    LGraphics.Free;
    LBitmap.Free;
  end;
end;

procedure TDaisyHintWindow.Present(ASeconds: Double);
var
  LSource: TDaisyDIB;
  LBlend: TBlendFunction;
  LSrc, LDst: TPoint;
  LSize: TSize;
begin
  if FStatic = nil then
    Exit;
  LSource := FStatic;
  if (FAnim <> nil) and FAnim.Animated then
  begin
    if FFrame = nil then
      FFrame := TDaisyDIB.Create(FStatic.Width, FStatic.Height);
    FFrame.Assign(FStatic);
    DrawAnimation(FFrame, ASeconds);
    LSource := FFrame;
  end;
  LBlend.BlendOp := AC_SRC_OVER;
  LBlend.BlendFlags := 0;
  LBlend.AlphaFormat := AC_SRC_ALPHA;
  if FFading then
    LBlend.SourceConstantAlpha := Byte(Round(255 * Min(1.0, ASeconds / CDaisyHintFadeSeconds)))
  else
    LBlend.SourceConstantAlpha := 255;
  LSrc := Point(0, 0);
  LDst := FGeometry.Window.TopLeft;
  LSize := TSize.Create(FStatic.Width, FStatic.Height);
  UpdateLayeredWindow(Handle, 0, @LDst, @LSize, LSource.DC, @LSrc, 0, @LBlend, ULW_ALPHA);
end;

function TDaisyHintWindow.CalcHintRect(MaxWidth: Integer; const AHint: string;
  AData: TCustomData): TRect;
var
  LBubble: TSize;
  LTextSize: TSizeF;
begin
  if AData <> nil then
    FInfo.Assign(TDaisyHintData(AData));
  Measure(Trim(AHint), LBubble, LTextSize);
  Result := Rect(0, 0, LBubble.cx, LBubble.cy);
end;

procedure TDaisyHintWindow.ActivateHint(Rect: TRect; const AHint: string);
begin
  ActivateHintData(Rect, AHint, nil);
end;

procedure TDaisyHintWindow.ActivateHintData(Rect: TRect; const AHint: string; AData: TCustomData);
begin
  if AData <> nil then
    FInfo.Assign(TDaisyHintData(AData))
  else
  begin
    // Plain hint without a Daisy control: sit just below the point the Application chose
    FInfo.Target := System.Types.Rect(Rect.Left, Rect.Top - 1, Rect.Left + 1, Rect.Top);
    FInfo.Placement := dhpBottom;
  end;
  Display(AHint, 0);
end;

procedure TDaisyHintWindow.ShowPinned(AOwner: HWND; const AHint: string; AData: TDaisyHintData);
begin
  FInfo.Assign(AData);
  Display(AHint, AOwner);
end;

procedure TDaisyHintWindow.Display(const AHint: string; AOwner: HWND);
var
  LFade: BOOL;
  LAnimated, LPinned: Boolean;
begin
  LPinned := AOwner <> 0;
  FreeSurfaces;
  if FInfo.SVG <> '' then
    FAnim := TDaisyAnimatedSVG.Create(FInfo.SVG);
  Layout(Trim(AHint));
  Compose;

  LFade := False;
  if not LPinned then
    SystemParametersInfo(SPI_GETTOOLTIPANIMATION, 0, @LFade, 0);
  FFading := LFade and (GetTickCount64 - GLastHidden > CReshowMs);
  LAnimated := (FAnim <> nil) and FAnim.Animated;

  if LPinned then
  begin
    // An owned popup stays above its form but not above other applications
    HandleNeeded;
    SetWindowLongPtr(Handle, GWLP_HWNDPARENT, LONG_PTR(AOwner));
  end
  else
    ParentWindow := Application.Handle;
  UpdateBoundsRect(FGeometry.Window);
  FStart := GetTickCount64;
  Present(0);
  SetWindowPos(Handle, HWND_TOP, FGeometry.Window.Left, FGeometry.Window.Top,
    FGeometry.Window.Width, FGeometry.Window.Height, SWP_NOACTIVATE or SWP_NOOWNERZORDER);
  if not LPinned then
    SetWindowPos(Handle, HWND_TOPMOST, 0, 0, 0, 0,
      SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE or SWP_NOOWNERZORDER);
  ShowWindow(Handle, SW_SHOWNOACTIVATE);
  if FFading or LAnimated then
    SetTimer(Handle, CTimerID, CTimerMs, nil);
end;

end.
