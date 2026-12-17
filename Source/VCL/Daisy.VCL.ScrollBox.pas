unit Daisy.VCL.ScrollBox;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math,
  Winapi.Windows, Winapi.Messages, Winapi.GDIPOBJ, Vcl.Controls,
  Daisy.Theme, Daisy.Containers, Daisy.VCL.Control;

type
  TDaisyScrollBox = class;

  TDaisyScrollSurface = class(TDaisyControl)
  private
    FScrollBox: TDaisyScrollBox;
    procedure CMFocusChanged(var Message: TCMFocusChanged); message CM_FOCUSCHANGED;
  protected
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure AlignControls(AControl: TControl; var Rect: TRect); override;
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean; override;
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TDaisyScrollBox = class(TDaisyControl)
  strict private
    FViewport, FContent: TDaisyScrollSurface;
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
    procedure CMControlListChanging(var Message: TCMControlListChanging); message CM_CONTROLLISTCHANGING;
    function BarRect(AVertical: Boolean; AThumb: Boolean): TRectF;
    procedure MoveThumb(X, Y: Integer);
  protected
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); override;
    procedure Resize; override;
    procedure SizeChanged; override;
    procedure SurfaceChanged; override;
    procedure Loaded; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure UpdateScrollBars;
    procedure ScrollBy(ADeltaX, ADeltaY: Integer); reintroduce;
    procedure ScrollTo(AX, AY: Integer);
    procedure ScrollInView(AControl: TControl);
    property Content: TDaisyScrollSurface read FContent;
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

constructor TDaisyScrollSurface.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := ControlStyle + [csAcceptsControls];
  TabStop := False;
end;

function TDaisyScrollSurface.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Text := Theme.BaseContent;
end;

procedure TDaisyScrollSurface.AlignControls(AControl: TControl; var Rect: TRect);
begin
  inherited;
  if FScrollBox <> nil then FScrollBox.UpdateScrollBars;
end;

procedure TDaisyScrollSurface.CMFocusChanged(var Message: TCMFocusChanged);
begin
  inherited;
  if (FScrollBox <> nil) and (Message.Sender <> nil) then
    FScrollBox.ScrollInView(Message.Sender);
end;

function TDaisyScrollSurface.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint): Boolean;
begin
  Result := (FScrollBox <> nil) and FScrollBox.DoMouseWheel(Shift, WheelDelta, MousePos);
end;

constructor TDaisyScrollBox.Create(AOwner: TComponent);
begin
  inherited;
  Background := dbBase200;
  ControlStyle := ControlStyle + [csAcceptsControls];
  TabStop := True;
  FViewport := TDaisyScrollSurface.Create(Self);
  FViewport.Parent := Self;
  FContent := TDaisyScrollSurface.Create(Self);
  FContent.Parent := FViewport;
  FContent.FScrollBox := Self;
  SetBounds(Left, Top, 320, 220);
end;

destructor TDaisyScrollBox.Destroy;
begin
  FUpdating := True;
  if FContent <> nil then FContent.FScrollBox := nil;
  inherited;
end;

procedure TDaisyScrollBox.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
  FContent.GetChildren(Proc, Root);
end;

procedure TDaisyScrollBox.CMControlListChanging(var Message: TCMControlListChanging);
begin
  inherited;
  if Message.Inserting and (FContent <> nil) and
    (Message.ControlListItem.Parent = Self) and
    (Message.ControlListItem.Control <> FViewport) then
  begin
    Message.ControlListItem.Control.Parent := FContent;
    Message.ControlListItem.Parent := FContent;
  end;
end;

function TDaisyScrollBox.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyScrollBox.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyScrollBox.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Background := DaisyBaseColor(Theme, Background);
  if Bordered then
    Result.Border := DaisyWithAlpha(Theme.BaseContent, 0.2);
  Result.Text := Theme.BaseContent;
end;

procedure TDaisyScrollBox.SurfaceChanged;
begin
  inherited;
  if HandleAllocated then
    RedrawWindow(Handle, nil, 0, RDW_INVALIDATE or RDW_ALLCHILDREN);
end;

procedure TDaisyScrollBox.UpdateScrollBars;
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
    for I := 0 to FContent.ControlCount - 1 do
    begin
      C := FContent.Controls[I];
      if C.Visible then
      begin
        if not (C.Align in [alClient, alTop, alBottom]) then
          if C.AlignWithMargins then W := Max(W, C.Left + C.Width + C.Margins.Right)
          else W := Max(W, C.Left + C.Width);
        if not (C.Align in [alClient, alLeft, alRight]) then
          if C.AlignWithMargins then H := Max(H, C.Top + C.Height + C.Margins.Bottom)
          else H := Max(H, C.Top + C.Height);
      end;
    end;
    Bar := ScaleValue(12);
    FViewWidth := Max(0, ClientWidth - 2);
    FViewHeight := Max(0, ClientHeight - 2);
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
    Invalidate;
  finally
    FUpdating := False;
  end;
  if ((OldX <> FHorzPosition) or (OldY <> FVertPosition)) and Assigned(FOnScroll) then
    FOnScroll(Self);
end;

function TDaisyScrollBox.BarRect(AVertical, AThumb: Boolean): TRectF;
var
  Span: TPointF;
begin
  if AVertical then
  begin
    Result := RectF(ClientWidth - ScaleValue(12), 1, ClientWidth - 1, 1 + FViewHeight);
    Result.Inflate(-2, -2);
    if AThumb then
    begin
      Span := DaisyScrollThumb(Result.Top, Result.Height, FViewHeight, FExtentHeight,
        FVertPosition, ScaleValue(20));
      Result.Top := Span.X;
      Result.Bottom := Span.Y;
    end;
  end
  else
  begin
    Result := RectF(1, ClientHeight - ScaleValue(12), 1 + FViewWidth, ClientHeight - 1);
    Result.Inflate(-2, -2);
    if AThumb then
    begin
      Span := DaisyScrollThumb(Result.Left, Result.Width, FViewWidth, FExtentWidth,
        FHorzPosition, ScaleValue(20));
      Result.Left := Span.X;
      Result.Right := Span.Y;
    end;
  end;
end;

procedure TDaisyScrollBox.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
var
  G: TGPGraphics;
  Vertical: Boolean;
  R: TRectF;
begin
  G := NewGraphics;
  try
    for Vertical := False to True do
      if (Vertical and FVertical) or (not Vertical and FHorizontal) then
      begin
        R := BarRect(Vertical, False);
        FillRoundRect(G, R, 4, DaisyWithAlpha(Theme.BaseContent, 0.06));
        R := BarRect(Vertical, True);
        FillRoundRect(G, R, 4, DaisyWithAlpha(Theme.BaseContent, 0.35));
      end;
  finally
    G.Free;
  end;
end;

procedure TDaisyScrollBox.ScrollTo(AX, AY: Integer);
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

procedure TDaisyScrollBox.ScrollBy(ADeltaX, ADeltaY: Integer);
begin
  ScrollTo(FHorzPosition + ADeltaX, FVertPosition + ADeltaY);
end;

procedure TDaisyScrollBox.ScrollInView(AControl: TControl);
var
  P: TPoint;
  C: TControl;
  X, Y: Integer;
begin
  if AControl = nil then Exit;
  P := Point(0, 0);
  C := AControl;
  while (C <> nil) and (C <> FContent) do
  begin
    Inc(P.X, C.Left);
    Inc(P.Y, C.Top);
    C := C.Parent;
  end;
  if C <> FContent then Exit;
  X := FHorzPosition;
  Y := FVertPosition;
  if P.X + AControl.Width > X + FViewWidth then X := P.X + AControl.Width - FViewWidth;
  if P.Y + AControl.Height > Y + FViewHeight then Y := P.Y + AControl.Height - FViewHeight;
  if P.X < X then X := P.X;
  if P.Y < Y then Y := P.Y;
  ScrollTo(X, Y);
end;

procedure TDaisyScrollBox.SetHorzPosition(Value: Integer);
begin
  if csLoading in ComponentState then FHorzPosition := Value
  else ScrollTo(Value, FVertPosition);
end;

procedure TDaisyScrollBox.SetVertPosition(Value: Integer);
begin
  if csLoading in ComponentState then FVertPosition := Value
  else ScrollTo(FHorzPosition, Value);
end;

procedure TDaisyScrollBox.SetContentWidth(Value: Integer);
begin
  FContentWidth := Max(0, Value);
  UpdateScrollBars;
end;

procedure TDaisyScrollBox.SetContentHeight(Value: Integer);
begin
  FContentHeight := Max(0, Value);
  UpdateScrollBars;
end;

procedure TDaisyScrollBox.SizeChanged;
begin
  inherited;
  UpdateScrollBars;
end;

procedure TDaisyScrollBox.Resize;
begin
  inherited;
  UpdateScrollBars;
end;

procedure TDaisyScrollBox.Loaded;
begin
  inherited;
  UpdateScrollBars;
end;

function TDaisyScrollBox.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint): Boolean;
var
  OldX, OldY, Delta: Integer;
begin
  OldX := FHorzPosition;
  OldY := FVertPosition;
  Delta := -MulDiv(WheelDelta, ScaleValue(40), WHEEL_DELTA);
  if (ssShift in Shift) or not FVertical then ScrollBy(Delta, 0)
  else ScrollBy(0, Delta);
  Result := (OldX <> FHorzPosition) or (OldY <> FVertPosition);
  if not Result then Result := inherited;
end;

procedure TDaisyScrollBox.MoveThumb(X, Y: Integer);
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

procedure TDaisyScrollBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Vertical: Boolean;
  R: TRectF;
begin
  inherited;
  if Button <> mbLeft then Exit;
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
      MouseCapture := True;
      SetFocus;
      MoveThumb(X, Y);
      Break;
    end;
end;

procedure TDaisyScrollBox.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if FDrag <> 0 then MoveThumb(X, Y);
end;

procedure TDaisyScrollBox.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  FDrag := 0;
  MouseCapture := False;
end;

procedure TDaisyScrollBox.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTARROWS;
end;

procedure TDaisyScrollBox.KeyDown(var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_UP: ScrollBy(0, -ScaleValue(40));
    VK_DOWN: ScrollBy(0, ScaleValue(40));
    VK_LEFT: ScrollBy(-ScaleValue(40), 0);
    VK_RIGHT: ScrollBy(ScaleValue(40), 0);
    VK_PRIOR: ScrollBy(0, -FViewHeight);
    VK_NEXT: ScrollBy(0, FViewHeight);
    VK_HOME: ScrollTo(0, 0);
    VK_END: ScrollTo(FExtentWidth, FExtentHeight);
  else
    inherited;
    Exit;
  end;
  Key := 0;
end;

end.
