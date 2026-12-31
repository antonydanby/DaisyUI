unit Daisy.FMX.ScrollBox;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math,
  FMX.Types, FMX.Controls,
  Daisy.Theme, Daisy.Containers, Daisy.FMX.Control;

type
  TDaisyFmxScrollBox = class;

  TDaisyFmxScrollSurface = class(TDaisyControl, IDaisyContentObserver)
  private
    FScrollBox: TDaisyFmxScrollBox;
    procedure Changed(const AChild: TFmxObject);
  protected
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DoRealign; override;
    procedure DoAddObject(const AObject: TFmxObject); override;
    procedure DoRemoveObject(const AObject: TFmxObject); override;
    procedure MouseWheel(Shift: TShiftState; WheelDelta: Integer; var Handled: Boolean); override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TDaisyFmxScrollBox = class(TDaisyControl)
  strict private
    FViewport, FContent: TDaisyFmxScrollSurface;
    FContentWidth, FContentHeight: Integer;
    FHorzPosition, FVertPosition: Integer;
    FExtentWidth, FExtentHeight: Integer;
    FViewWidth, FViewHeight: Integer;
    FHorizontal, FVertical: Boolean;
    FUpdating: Boolean;
    FDrag: Integer;
    FGrab: Single;
    FOnScroll: TNotifyEvent;
    procedure SetContentWidth(Value: Integer);
    procedure SetContentHeight(Value: Integer);
    procedure SetHorzPosition(Value: Integer);
    procedure SetVertPosition(Value: Integer);
    function BarRect(AVertical: Boolean; AThumb: Boolean): TRectF;
    procedure MoveThumb(X, Y: Single);
  protected
    procedure DoAddObject(const AObject: TFmxObject); override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRectF); override;
    procedure Resize; override;
    procedure SizeChanged; override;
    procedure Loaded; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Single); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Single); override;
    procedure MouseWheel(Shift: TShiftState; WheelDelta: Integer; var Handled: Boolean); override;
    procedure KeyDown(var Key: Word; var KeyChar: WideChar; Shift: TShiftState); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure UpdateScrollBars;
    procedure ScrollBy(ADeltaX, ADeltaY: Integer);
    procedure ScrollTo(AX, AY: Integer);
    procedure ScrollInView(AControl: TControl);
    property Content: TDaisyFmxScrollSurface read FContent;
    property ViewWidth: Integer read FViewWidth;
    property ViewHeight: Integer read FViewHeight;
    property ExtentWidth: Integer read FExtentWidth;
    property ExtentHeight: Integer read FExtentHeight;
  published
    property Background default dbBase200;
    property Bordered;
    property ContentWidth: Integer read FContentWidth write SetContentWidth default 0;
    property ContentHeight: Integer read FContentHeight write SetContentHeight default 0;
    property HorzPosition: Integer read FHorzPosition write SetHorzPosition default 0;
    property VertPosition: Integer read FVertPosition write SetVertPosition default 0;
    property OnScroll: TNotifyEvent read FOnScroll write FOnScroll;
  end;

implementation

constructor TDaisyFmxScrollSurface.Create(AOwner: TComponent);
begin
  inherited;
  TabStop := False;
end;

function TDaisyFmxScrollSurface.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Text := Theme.BaseContent;
end;

procedure TDaisyFmxScrollSurface.Changed(const AChild: TFmxObject);
begin
  if FScrollBox <> nil then FScrollBox.UpdateScrollBars;
end;

procedure TDaisyFmxScrollSurface.DoAddObject(const AObject: TFmxObject);
begin
  inherited;
  if FScrollBox <> nil then FScrollBox.UpdateScrollBars;
end;

procedure TDaisyFmxScrollSurface.DoRemoveObject(const AObject: TFmxObject);
begin
  inherited;
  if FScrollBox <> nil then FScrollBox.UpdateScrollBars;
end;

procedure TDaisyFmxScrollSurface.DoRealign;
begin
  inherited;
  if FScrollBox <> nil then FScrollBox.UpdateScrollBars;
end;

procedure TDaisyFmxScrollSurface.MouseWheel(Shift: TShiftState; WheelDelta: Integer;
  var Handled: Boolean);
begin
  if FScrollBox <> nil then FScrollBox.MouseWheel(Shift, WheelDelta, Handled);
  if not Handled then inherited;
end;

constructor TDaisyFmxScrollBox.Create(AOwner: TComponent);
begin
  inherited;
  Background := dbBase200;
  TabStop := True;
  CanFocus := True;
  FViewport := TDaisyFmxScrollSurface.Create(Self);
  FViewport.Parent := Self;
  FViewport.ClipChildren := True;
  FContent := TDaisyFmxScrollSurface.Create(Self);
  FContent.Parent := FViewport;
  FContent.FScrollBox := Self;
  SetBounds(Position.X, Position.Y, 320, 220);
end;

destructor TDaisyFmxScrollBox.Destroy;
begin
  FUpdating := True;
  if FContent <> nil then FContent.FScrollBox := nil;
  inherited;
end;

procedure TDaisyFmxScrollBox.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
  FContent.GetChildren(Proc, Root);
end;

procedure TDaisyFmxScrollBox.DoAddObject(const AObject: TFmxObject);
begin
  inherited;
  if (FContent <> nil) and (AObject is TControl) and (AObject <> FViewport) then
    AObject.Parent := FContent;
  UpdateScrollBars;
end;

function TDaisyFmxScrollBox.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyFmxScrollBox.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyFmxScrollBox.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Background := DaisyBaseColor(Theme, Background);
  if Bordered then
    Result.Border := DaisyWithAlpha(Theme.BaseContent, 0.2);
  Result.Text := Theme.BaseContent;
end;

procedure TDaisyFmxScrollBox.UpdateScrollBars;
var
  I, W, H, Bar, OldX, OldY: Integer;
  C: TControl;
begin
  if FUpdating or (FContent = nil) or (csLoading in ComponentState) or
    (csDestroying in ComponentState) then Exit;
  FUpdating := True;
  try
    OldX := FHorzPosition;
    OldY := FVertPosition;
    W := FContentWidth;
    H := FContentHeight;
    for I := 0 to FContent.ControlsCount - 1 do
    begin
      C := FContent.Controls[I];
      if C.Visible then
      begin
        if not (C.Align in [TAlignLayout.Client, TAlignLayout.Contents,
          TAlignLayout.Top, TAlignLayout.Bottom]) then
          W := Max(W, Ceil(C.Position.X + C.Width + C.Margins.Right));
        if not (C.Align in [TAlignLayout.Client, TAlignLayout.Contents,
          TAlignLayout.Left, TAlignLayout.Right]) then
          H := Max(H, Ceil(C.Position.Y + C.Height + C.Margins.Bottom));
      end;
    end;
    Bar := 12;
    FViewWidth := Max(0, Round(Width) - 2);
    FViewHeight := Max(0, Round(Height) - 2);
    FHorizontal := W > FViewWidth;
    FVertical := H > FViewHeight;
    if FVertical then Dec(FViewWidth, Bar);
    if FHorizontal then Dec(FViewHeight, Bar);
    if not FHorizontal and (W > FViewWidth) then
    begin
      FHorizontal := True;
      Dec(FViewHeight, Bar);
    end;
    if not FVertical and (H > FViewHeight) then
    begin
      FVertical := True;
      Dec(FViewWidth, Bar);
    end;
    FViewWidth := Max(0, FViewWidth);
    FViewHeight := Max(0, FViewHeight);
    FExtentWidth := Max(W, FViewWidth);
    FExtentHeight := Max(H, FViewHeight);
    FHorzPosition := EnsureRange(FHorzPosition, 0, FExtentWidth - FViewWidth);
    FVertPosition := EnsureRange(FVertPosition, 0, FExtentHeight - FViewHeight);
    if IsRTL and FVertical then
      FViewport.SetBounds(1 + Bar, 1, FViewWidth, FViewHeight)
    else
      FViewport.SetBounds(1, 1, FViewWidth, FViewHeight);
    FContent.SetBounds(-FHorzPosition, -FVertPosition, FExtentWidth, FExtentHeight);
    Repaint;
  finally
    FUpdating := False;
  end;
  if ((OldX <> FHorzPosition) or (OldY <> FVertPosition)) and Assigned(FOnScroll) then
    FOnScroll(Self);
end;

function TDaisyFmxScrollBox.BarRect(AVertical, AThumb: Boolean): TRectF;
var
  Span: TPointF;
begin
  if AVertical then
  begin
    Result := RectF(Round(Width) - 12, 1, Round(Width) - 1, 1 + FViewHeight);
    Result.Inflate(-2, -2);
    if AThumb then
    begin
      Span := DaisyScrollThumb(Result.Top, Result.Height, FViewHeight, FExtentHeight,
        FVertPosition, 20);
      Result.Top := Span.X;
      Result.Bottom := Span.Y;
    end;
  end
  else
  begin
    Result := RectF(1, Round(Height) - 12, 1 + FViewWidth, Round(Height) - 1);
    Result.Inflate(-2, -2);
    if AThumb then
    begin
      Span := DaisyScrollThumb(Result.Left, Result.Width, FViewWidth, FExtentWidth,
        FHorzPosition, 20);
      Result.Left := Span.X;
      Result.Right := Span.Y;
    end;
  end;
end;

procedure TDaisyFmxScrollBox.DrawContent(const AColors: TDaisyColors; const ARect: TRectF);
var
  Vertical: Boolean;
begin
  for Vertical := False to True do
    if (Vertical and FVertical) or (not Vertical and FHorizontal) then
    begin
      FillRound(BarRect(Vertical, False), 4, DaisyWithAlpha(Theme.BaseContent, 0.06));
      FillRound(BarRect(Vertical, True), 4, DaisyWithAlpha(Theme.BaseContent, 0.35));
    end;
end;

procedure TDaisyFmxScrollBox.ScrollTo(AX, AY: Integer);
var
  OldX, OldY: Integer;
begin
  UpdateScrollBars;
  OldX := FHorzPosition;
  OldY := FVertPosition;
  FHorzPosition := EnsureRange(AX, 0, FExtentWidth - FViewWidth);
  FVertPosition := EnsureRange(AY, 0, FExtentHeight - FViewHeight);
  UpdateScrollBars;
  if ((OldX <> FHorzPosition) or (OldY <> FVertPosition)) and Assigned(FOnScroll) then
    FOnScroll(Self);
end;

procedure TDaisyFmxScrollBox.ScrollBy(ADeltaX, ADeltaY: Integer);
begin
  ScrollTo(FHorzPosition + ADeltaX, FVertPosition + ADeltaY);
end;

procedure TDaisyFmxScrollBox.ScrollInView(AControl: TControl);
var
  P: TPointF;
  C: TFmxObject;
  X, Y: Integer;
begin
  if AControl = nil then Exit;
  C := AControl;
  while (C <> nil) and (C <> FContent) do C := C.Parent;
  if C <> FContent then Exit;
  P := FContent.AbsoluteToLocal(AControl.LocalToAbsolute(PointF(0, 0)));
  X := FHorzPosition;
  Y := FVertPosition;
  if P.X + AControl.Width > X + FViewWidth then X := Ceil(P.X + AControl.Width - FViewWidth);
  if P.Y + AControl.Height > Y + FViewHeight then Y := Ceil(P.Y + AControl.Height - FViewHeight);
  if P.X < X then X := Floor(P.X);
  if P.Y < Y then Y := Floor(P.Y);
  ScrollTo(X, Y);
end;

procedure TDaisyFmxScrollBox.SetHorzPosition(Value: Integer);
begin
  if csLoading in ComponentState then FHorzPosition := Value
  else ScrollTo(Value, FVertPosition);
end;

procedure TDaisyFmxScrollBox.SetVertPosition(Value: Integer);
begin
  if csLoading in ComponentState then FVertPosition := Value
  else ScrollTo(FHorzPosition, Value);
end;

procedure TDaisyFmxScrollBox.SetContentWidth(Value: Integer);
begin
  FContentWidth := Max(0, Value);
  UpdateScrollBars;
end;

procedure TDaisyFmxScrollBox.SetContentHeight(Value: Integer);
begin
  FContentHeight := Max(0, Value);
  UpdateScrollBars;
end;

procedure TDaisyFmxScrollBox.SizeChanged;
begin
  inherited;
  UpdateScrollBars;
end;

procedure TDaisyFmxScrollBox.Resize;
begin
  inherited;
  UpdateScrollBars;
end;

procedure TDaisyFmxScrollBox.Loaded;
begin
  inherited;
  UpdateScrollBars;
end;

procedure TDaisyFmxScrollBox.MouseWheel(Shift: TShiftState; WheelDelta: Integer;
  var Handled: Boolean);
var
  OldX, OldY, Delta: Integer;
begin
  if Handled then Exit;
  OldX := FHorzPosition;
  OldY := FVertPosition;
  Delta := -Round(WheelDelta * 40 / 120);
  if (ssShift in Shift) or not FVertical then ScrollBy(Delta, 0)
  else ScrollBy(0, Delta);
  Handled := (OldX <> FHorzPosition) or (OldY <> FVertPosition);
  if not Handled then inherited;
end;

procedure TDaisyFmxScrollBox.MoveThumb(X, Y: Single);
var
  R, Thumb: TRectF;
begin
  R := BarRect(FDrag = 2, False);
  Thumb := BarRect(FDrag = 2, True);
  if FDrag = 2 then
    ScrollTo(FHorzPosition, Round(DaisyScrollPosition(Y, FGrab, R.Top, R.Height,
      Thumb.Height, FViewHeight, FExtentHeight)))
  else if FDrag = 1 then
    ScrollTo(Round(DaisyScrollPosition(X, FGrab, R.Left, R.Width,
      Thumb.Width, FViewWidth, FExtentWidth)), FVertPosition);
end;

procedure TDaisyFmxScrollBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single);
var
  Vertical: Boolean;
  R: TRectF;
begin
  inherited;
  if Button <> TMouseButton.mbLeft then Exit;
  for Vertical := False to True do
    if ((Vertical and FVertical) or (not Vertical and FHorizontal)) and
      BarRect(Vertical, False).Contains(PointF(X, Y)) then
    begin
      FDrag := 1 + Ord(Vertical);
      R := BarRect(Vertical, True);
      if R.Contains(PointF(X, Y)) then
      begin
        if Vertical then FGrab := Y - R.Top else FGrab := X - R.Left;
      end
      else if Vertical then FGrab := R.Height / 2 else FGrab := R.Width / 2;
      Capture;
      SetFocus;
      MoveThumb(X, Y);
      Break;
    end;
end;

procedure TDaisyFmxScrollBox.MouseMove(Shift: TShiftState; X, Y: Single);
begin
  inherited;
  if FDrag <> 0 then MoveThumb(X, Y);
end;

procedure TDaisyFmxScrollBox.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Single);
begin
  inherited;
  FDrag := 0;
  ReleaseCapture;
end;

procedure TDaisyFmxScrollBox.KeyDown(var Key: Word; var KeyChar: WideChar; Shift: TShiftState);
begin
  case Key of
    vkUp: ScrollBy(0, -40);
    vkDown: ScrollBy(0, 40);
    vkLeft: ScrollBy(-40, 0);
    vkRight: ScrollBy(40, 0);
    vkPrior: ScrollBy(0, -FViewHeight);
    vkNext: ScrollBy(0, FViewHeight);
    vkHome: ScrollTo(0, 0);
    vkEnd: ScrollTo(FExtentWidth, FExtentHeight);
  else
    inherited;
    Exit;
  end;
  Key := 0;
end;

end.
