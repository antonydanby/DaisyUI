unit Daisy.FMX.Hint;

{
  The daisyUI tooltip for the FMX controls (mirrors Daisy.VCL.Hint).

  FMX draws hints as native Windows tooltips, which cannot be restyled, so a Daisy tooltip is
  a light control (TDaisyHintBubble) parented to the form and brought above its other
  controls. It draws the bubble with its arrow, the wrapped centred text and an optional
  static or animated SVG, and fades in. Daisy.FMX.Control describes what the tooltip points
  at (TDaisyHintData) for every Daisy control; the bubble stays inside the form.
}

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math,
  System.Math.Vectors, System.Diagnostics, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.TextLayout, Daisy.Theme, Daisy.SVG, Daisy.SVG.Animated, Daisy.Tooltips;

type
  // Describes one tooltip. A control owns it and the bubble copies what it needs, so nothing
  // dangles once the tooltip is on screen.
  TDaisyHintData = class
  public
    SVG: string;
    ThemeKind: TDaisyThemeKind;
    Variant: TDaisyVariant;
    Placement: TDaisyHintPlacement;
    Align: TDaisyHintAlign;
    // The control (or the part of it) the tooltip points at, in form coordinates
    Target: TRectF;
    RTL: Boolean;
    RTLReading: Boolean;
    constructor Create;
    procedure Assign(ASource: TDaisyHintData);
  end;

  TDaisyHintBubble = class(TControl)
  strict private
    FData: TDaisyHintData;
    FText: string;
    FAnim: TDaisyAnimatedSVG;
    FStaticLayers: TDaisySVGLayers;
    FPalette: TDaisyPalette;
    FRadius: Single;
    FGeometry: TDaisyHintGeometry;
    FOutline: TPathData;
    FSVGBox: TRectF;
    FTextRect: TRectF;
    FLayout: TTextLayout;
    FTimer: TTimer;
    FTarget: TControl;
    FPinned: Boolean;
    FShared: Boolean;
    FFading: Boolean;
    FWasActive: Boolean;
    FStart: Int64;
    procedure SetTarget(AControl: TControl);
    procedure Tick(Sender: TObject);
    procedure UpdateTimer;
    function Elapsed: Double;
    function Animated: Boolean;
    function TargetHovered: Boolean;
    procedure ConfigureText(AWidth, AHeight: Single);
    procedure Layout(const AText: string; AForm: TCommonCustomForm);
    procedure BuildOutline;
    procedure Display(AOwner: TControl; const AText: string; AData: TDaisyHintData;
      APinned: Boolean);
  protected
    procedure Paint; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    // Shows the tooltip of a control that is kept open (HintOpen); call again to move it
    procedure ShowPinned(AOwner: TControl; const AText: string; AData: TDaisyHintData);
    procedure Dismiss;
    function Showing: Boolean;
    // The one hover tooltip of the application: it follows the mouse, so only one is visible
    class procedure ShowHover(AOwner: TControl; const AText: string; AData: TDaisyHintData);
    // Hides the hover tooltip when it belongs to AOwner (nil: whoever it belongs to)
    class procedure HideHover(AOwner: TControl);
    class function HoverShowing(AOwner: TControl): Boolean;
    // True shortly after a hover tooltip went away: the next one then follows without a delay
    class function RecentlyHidden: Boolean;
  end;

// The form a control is on, or nil
function DaisyHintForm(AControl: TControl): TCommonCustomForm;

// Draws coloured SVG layers (24 x 24 box scaled into ABox); AColor is used for currentColor
procedure DaisyDrawSVGLayers(ACanvas: TCanvas; const ALayers: TDaisySVGLayers; const ABox: TRectF;
  AColor: TAlphaColor; AOpacity: Single);

implementation

{$IFDEF MSWINDOWS}
function SystemParametersInfoW(uiAction, uiParam: Cardinal; pvParam: Pointer; fWinIni: Cardinal): LongBool;
  stdcall; external 'user32.dll';
{$ENDIF}

const
  CTimerMs = 16;
  CWatchMs = 100;
  // A hint that follows another within this time appears at once instead of fading in
  CReshowMs = 250;
  CSVGGap = 4;
  SPI_GETTOOLTIPANIMATION = $1016;

var
  GHover: TDaisyHintBubble = nil;
  GLastHidden: Int64 = -1;

function NowMs: Int64;
begin
  Result := TStopwatch.GetTimeStamp * 1000 div TStopwatch.Frequency;
end;

function FadeEnabled: Boolean;
{$IFDEF MSWINDOWS}
var
  LFade: LongBool;
begin
  LFade := False;
  SystemParametersInfoW(SPI_GETTOOLTIPANIMATION, 0, @LFade, 0);
  Result := LFade;
end;
{$ELSE}
begin
  Result := True;
end;
{$ENDIF}

function DaisyHintForm(AControl: TControl): TCommonCustomForm;
begin
  Result := nil;
  if (AControl <> nil) and (AControl.Root <> nil) and (AControl.Root.GetObject is TCommonCustomForm) then
    Result := TCommonCustomForm(AControl.Root.GetObject);
end;

procedure DaisyDrawSVGLayers(ACanvas: TCanvas; const ALayers: TDaisySVGLayers; const ABox: TRectF;
  AColor: TAlphaColor; AOpacity: Single);
var
  LLayer: TDaisySVGLayer;
  LData: TPathData;
  LScale: Single;

  procedure BuildPath(AClose: Boolean);
  var
    K, L: Integer;
    LPoint: TPointF;
  begin
    LData.Clear;
    for K := 0 to High(LLayer.Paths) do
    begin
      if Length(LLayer.Paths[K]) < 2 then
        Continue;
      for L := 0 to High(LLayer.Paths[K]) do
      begin
        LPoint := PointF(ABox.Left + LLayer.Paths[K][L].X * LScale,
          ABox.Top + LLayer.Paths[K][L].Y * LScale);
        if L = 0 then
          LData.MoveTo(LPoint)
        else
          LData.LineTo(LPoint);
      end;
      if AClose then
        LData.ClosePath;
    end;
  end;

begin
  if (Length(ALayers) = 0) or (ABox.Width <= 0) then
    Exit;
  LScale := ABox.Width / 24;
  LData := TPathData.Create;
  try
    for LLayer in ALayers do
    begin
      if LLayer.HasFill then
      begin
        BuildPath(True);
        ACanvas.Fill.Kind := TBrushKind.Solid;
        ACanvas.Fill.Color := TDaisySVG.LayerColor(LLayer, True, AColor);
        ACanvas.FillPath(LData, AOpacity);
      end;
      if LLayer.HasStroke then
      begin
        BuildPath(False);
        ACanvas.Stroke.Kind := TBrushKind.Solid;
        ACanvas.Stroke.Color := TDaisySVG.LayerColor(LLayer, False, AColor);
        ACanvas.Stroke.Thickness := LLayer.StrokeWidth * LScale;
        ACanvas.Stroke.Cap := TStrokeCap.Round;
        ACanvas.Stroke.Join := TStrokeJoin.Round;
        ACanvas.Stroke.Dash := TStrokeDash.Solid;
        ACanvas.DrawPath(LData, AOpacity);
      end;
    end;
  finally
    LData.Free;
  end;
end;

{ TDaisyHintData }

constructor TDaisyHintData.Create;
begin
  inherited Create;
  ThemeKind := dtInherit;
  Variant := dvDefault;
  Placement := dhpTop;
  Align := dhaCenter;
end;

procedure TDaisyHintData.Assign(ASource: TDaisyHintData);
begin
  SVG := ASource.SVG;
  ThemeKind := ASource.ThemeKind;
  Variant := ASource.Variant;
  Placement := ASource.Placement;
  Align := ASource.Align;
  Target := ASource.Target;
  RTL := ASource.RTL;
  RTLReading := ASource.RTLReading;
end;

{ TDaisyHintBubble }

constructor TDaisyHintBubble.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Visible := False;
  HitTest := False;
  CanFocus := False;
  TabStop := False;
  Stored := False;
  FData := TDaisyHintData.Create;
  FOutline := TPathData.Create;
  FLayout := TTextLayoutManager.DefaultTextLayout.Create;
  FTimer := TTimer.Create(Self);
  FTimer.Enabled := False;
  FTimer.OnTimer := Tick;
end;

destructor TDaisyHintBubble.Destroy;
begin
  if GHover = Self then
    GHover := nil;
  SetTarget(nil);
  FTimer.Enabled := False;
  FAnim.Free;
  FLayout.Free;
  FOutline.Free;
  FData.Free;
  inherited;
end;

procedure TDaisyHintBubble.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent <> nil) and (AComponent = FTarget) then
  begin
    FTarget := nil;
    Dismiss;
  end;
end;

procedure TDaisyHintBubble.SetTarget(AControl: TControl);
begin
  if FTarget = AControl then
    Exit;
  if FTarget <> nil then
    FTarget.RemoveFreeNotification(Self);
  FTarget := AControl;
  if FTarget <> nil then
    FTarget.FreeNotification(Self);
end;

function TDaisyHintBubble.Showing: Boolean;
begin
  Result := Visible;
end;

function TDaisyHintBubble.Elapsed: Double;
begin
  Result := (TStopwatch.GetTimeStamp - FStart) / TStopwatch.Frequency;
end;

function TDaisyHintBubble.Animated: Boolean;
begin
  Result := (FAnim <> nil) and FAnim.Animated;
end;

procedure TDaisyHintBubble.UpdateTimer;
begin
  if not Visible then
    FTimer.Enabled := False
  else if FFading or Animated then
  begin
    FTimer.Interval := CTimerMs;
    FTimer.Enabled := True;
  end
  else if not FPinned then
  begin
    FTimer.Interval := CWatchMs;
    FTimer.Enabled := True;
  end
  else
    FTimer.Enabled := False;
end;

// A hover tooltip lives only while the mouse is over its control and the form is in use
function TDaisyHintBubble.TargetHovered: Boolean;
var
  LForm: TCommonCustomForm;
begin
  LForm := DaisyHintForm(FTarget);
  Result := (FTarget <> nil) and (LForm <> nil) and FTarget.ParentedVisible and
    FTarget.IsMouseOver and LForm.Visible and (LForm.WindowState <> TWindowState.wsMinimized);
  if Result then
    if LForm.Active then
      FWasActive := True
    else if FWasActive then
      Result := False;
end;

procedure TDaisyHintBubble.Tick(Sender: TObject);
var
  LSeconds: Double;
begin
  if not Visible then
  begin
    FTimer.Enabled := False;
    Exit;
  end;
  if (not FPinned) and (not TargetHovered) then
  begin
    Dismiss;
    Exit;
  end;
  if FFading then
  begin
    LSeconds := Elapsed;
    if LSeconds >= CDaisyHintFadeSeconds then
    begin
      FFading := False;
      Opacity := 1;
    end
    else
      Opacity := LSeconds / CDaisyHintFadeSeconds;
  end;
  if Animated then
    Repaint;
  UpdateTimer;
end;

procedure TDaisyHintBubble.ConfigureText(AWidth, AHeight: Single);
begin
  FLayout.BeginUpdate;
  try
    FLayout.Text := FText;
    FLayout.Font.Size := CDaisyHintFontSize;
    FLayout.Color := FPalette.Content;
    FLayout.MaxSize := PointF(AWidth, AHeight);
    FLayout.HorizontalAlign := TTextAlign.Center;
    FLayout.VerticalAlign := TTextAlign.Leading;
    FLayout.WordWrap := True;
    FLayout.Trimming := TTextTrimming.None;
    FLayout.RightToLeft := FData.RTLReading;
  finally
    FLayout.EndUpdate;
  end;
end;

procedure TDaisyHintBubble.Layout(const AText: string; AForm: TCommonCustomForm);
var
  LTheme: TDaisyTheme;
  LTextW, LTextH, LTop: Single;
  LContentW, LContentH, LSVG: Integer;
  LBubble: TSize;
  LTarget, LWork: TRect;
begin
  FText := Trim(AText);
  LTheme := DaisyGetTheme(FData.ThemeKind);
  FPalette := DaisyHintPalette(LTheme, FData.Variant);
  FRadius := LTheme.RadiusField;
  LTextW := 0;
  LTextH := 0;
  if FText <> '' then
  begin
    ConfigureText(CDaisyHintMaxWidth - 2 * CDaisyHintPaddingX, 10000);
    LTextW := FLayout.TextWidth;
    LTextH := FLayout.TextHeight;
  end;
  if FAnim <> nil then
    LSVG := CDaisyHintSVGSize
  else
    LSVG := 0;
  LContentW := Max(Ceil(LTextW), LSVG);
  LContentH := Ceil(LTextH);
  if LSVG > 0 then
  begin
    Inc(LContentH, LSVG);
    if FText <> '' then
      Inc(LContentH, CSVGGap);
  end;
  LBubble := TSize.Create(LContentW + 2 * CDaisyHintPaddingX, LContentH + 2 * CDaisyHintPaddingY);
  LTarget := Rect(Floor(FData.Target.Left), Floor(FData.Target.Top), Ceil(FData.Target.Right),
    Ceil(FData.Target.Bottom));
  LWork := Rect(0, 0, AForm.ClientWidth, AForm.ClientHeight);
  FGeometry := DaisyHintLayout(LTarget, LBubble, FData.Placement, FData.Align, FRadius, 1, LWork,
    FData.RTL);

  FSVGBox := TRectF.Empty;
  FTextRect := TRectF.Empty;
  LTop := FGeometry.Bubble.Top + CDaisyHintPaddingY;
  if LSVG > 0 then
  begin
    FSVGBox := RectF(FGeometry.Bubble.Left + CDaisyHintPaddingX + (LContentW - LSVG) / 2, LTop,
      FGeometry.Bubble.Left + CDaisyHintPaddingX + (LContentW + LSVG) / 2, LTop + LSVG);
    LTop := LTop + LSVG;
    if FText <> '' then
      LTop := LTop + CSVGGap;
  end;
  if FText <> '' then
  begin
    // Whole pixels keep the text crisp
    FTextRect := RectF(Round(FGeometry.Bubble.Left + CDaisyHintPaddingX), Round(LTop),
      Round(FGeometry.Bubble.Left + CDaisyHintPaddingX) + LContentW, Round(LTop) + Ceil(LTextH));
    ConfigureText(FTextRect.Width, FTextRect.Height + 2);
    FLayout.TopLeft := FTextRect.TopLeft;
  end;
  BuildOutline;
end;

// One closed outline: the rounded bubble with the arrow set into the edge it points from
procedure TDaisyHintBubble.BuildOutline;
const
  CKappa = 0.5522847498;
var
  R: TRectF;
  LRadius, LK: Single;
  LPlacement: TDaisyHintPlacement;
  LTip, LBase1, LBase2: TPointF;

  procedure Arrow(const AFirst, ASecond: TPointF);
  begin
    FOutline.LineTo(AFirst);
    FOutline.LineTo(LTip);
    FOutline.LineTo(ASecond);
  end;

begin
  R := FGeometry.Bubble;
  LPlacement := FGeometry.Placement;
  LTip := FGeometry.ArrowTip;
  LBase1 := FGeometry.ArrowBase1;
  LBase2 := FGeometry.ArrowBase2;
  LRadius := Max(0, Min(FRadius, Min(R.Width, R.Height) / 2));
  LK := LRadius * (1 - CKappa);
  FOutline.Clear;
  FOutline.MoveTo(PointF(R.Left + LRadius, R.Top));
  if LPlacement = dhpBottom then
    Arrow(PointF(LBase1.X, R.Top), PointF(LBase2.X, R.Top));
  FOutline.LineTo(PointF(R.Right - LRadius, R.Top));
  FOutline.CurveTo(PointF(R.Right - LK, R.Top), PointF(R.Right, R.Top + LK),
    PointF(R.Right, R.Top + LRadius));
  if LPlacement = dhpLeft then
    Arrow(PointF(R.Right, LBase1.Y), PointF(R.Right, LBase2.Y));
  FOutline.LineTo(PointF(R.Right, R.Bottom - LRadius));
  FOutline.CurveTo(PointF(R.Right, R.Bottom - LK), PointF(R.Right - LK, R.Bottom),
    PointF(R.Right - LRadius, R.Bottom));
  if LPlacement = dhpTop then
    Arrow(PointF(LBase2.X, R.Bottom), PointF(LBase1.X, R.Bottom));
  FOutline.LineTo(PointF(R.Left + LRadius, R.Bottom));
  FOutline.CurveTo(PointF(R.Left + LK, R.Bottom), PointF(R.Left, R.Bottom - LK),
    PointF(R.Left, R.Bottom - LRadius));
  if LPlacement = dhpRight then
    Arrow(PointF(R.Left, LBase2.Y), PointF(R.Left, LBase1.Y));
  FOutline.LineTo(PointF(R.Left, R.Top + LRadius));
  FOutline.CurveTo(PointF(R.Left, R.Top + LK), PointF(R.Left + LK, R.Top),
    PointF(R.Left + LRadius, R.Top));
  FOutline.ClosePath;
end;

procedure TDaisyHintBubble.Paint;
var
  LLayers: TDaisySVGLayers;
begin
  if FOutline.IsEmpty then
    Exit;
  Canvas.Fill.Kind := TBrushKind.Solid;
  Canvas.Fill.Color := FPalette.Fill;
  Canvas.FillPath(FOutline, AbsoluteOpacity);
  if FAnim <> nil then
  begin
    if Animated then
      LLayers := FAnim.LayersAt(Elapsed)
    else
      LLayers := FStaticLayers;
    DaisyDrawSVGLayers(Canvas, LLayers, FSVGBox, FPalette.Content, AbsoluteOpacity);
  end;
  if FText <> '' then
  begin
    FLayout.Opacity := AbsoluteOpacity;
    FLayout.RenderLayout(Canvas);
  end;
end;

procedure TDaisyHintBubble.Display(AOwner: TControl; const AText: string; AData: TDaisyHintData;
  APinned: Boolean);
var
  LForm: TCommonCustomForm;
  LWasVisible: Boolean;
begin
  LForm := DaisyHintForm(AOwner);
  if (LForm = nil) or (csDestroying in LForm.ComponentState) then
    Exit;
  LWasVisible := Visible;
  FTimer.Enabled := False;
  FreeAndNil(FAnim);
  FStaticLayers := nil;
  SetTarget(AOwner);
  FPinned := APinned;
  FData.Assign(AData);
  if FData.SVG <> '' then
  begin
    FAnim := TDaisyAnimatedSVG.Create(FData.SVG);
    if not FAnim.Animated then
      FStaticLayers := FAnim.LayersAt(0);
  end;
  if Parent <> LForm then
    LForm.AddObject(Self);
  Layout(AText, LForm);
  SetBounds(FGeometry.Window.Left, FGeometry.Window.Top, FGeometry.Window.Width,
    FGeometry.Window.Height);
  FFading := (not APinned) and (not LWasVisible) and FadeEnabled and
    not ((GLastHidden >= 0) and (NowMs - GLastHidden <= CReshowMs));
  FStart := TStopwatch.GetTimeStamp;
  FWasActive := LForm.Active;
  if FFading then
    Opacity := 0
  else
    Opacity := 1;
  Visible := True;
  BringToFront;
  Repaint;
  UpdateTimer;
end;

procedure TDaisyHintBubble.ShowPinned(AOwner: TControl; const AText: string; AData: TDaisyHintData);
begin
  Display(AOwner, AText, AData, True);
end;

procedure TDaisyHintBubble.Dismiss;
begin
  FTimer.Enabled := False;
  FFading := False;
  if Visible then
  begin
    Visible := False;
    if not FPinned then
      GLastHidden := NowMs;
  end;
  FreeAndNil(FAnim);
  FStaticLayers := nil;
  SetTarget(nil);
  if GHover = Self then
    GHover := nil;
end;

class procedure TDaisyHintBubble.ShowHover(AOwner: TControl; const AText: string;
  AData: TDaisyHintData);
var
  LForm: TCommonCustomForm;
  LBubble: TDaisyHintBubble;
  I: Integer;
begin
  LForm := DaisyHintForm(AOwner);
  if LForm = nil then
    Exit;
  LBubble := nil;
  for I := 0 to LForm.ComponentCount - 1 do
    if (LForm.Components[I] is TDaisyHintBubble) and TDaisyHintBubble(LForm.Components[I]).FShared then
    begin
      LBubble := TDaisyHintBubble(LForm.Components[I]);
      Break;
    end;
  if LBubble = nil then
  begin
    LBubble := TDaisyHintBubble.Create(LForm);
    LBubble.FShared := True;
  end;
  if (GHover <> nil) and (GHover <> LBubble) then
    GHover.Dismiss;
  GHover := LBubble;
  LBubble.Display(AOwner, AText, AData, False);
end;

class procedure TDaisyHintBubble.HideHover(AOwner: TControl);
begin
  if (GHover <> nil) and ((AOwner = nil) or (GHover.FTarget = AOwner)) then
    GHover.Dismiss;
end;

class function TDaisyHintBubble.HoverShowing(AOwner: TControl): Boolean;
begin
  Result := (GHover <> nil) and GHover.Visible and (GHover.FTarget = AOwner);
end;

class function TDaisyHintBubble.RecentlyHidden: Boolean;
begin
  Result := (GLastHidden >= 0) and (NowMs - GLastHidden <= CReshowMs);
end;

end.
