unit Daisy.FMX.Drawer;

{
  TDaisyFmxDrawer - the daisyUI drawer: a side panel that slides in over the page and dims it, or
  sits beside the page.

  The drawer is only the side panel: drop the sidebar's controls (a TDaisyFmxMenu, buttons ...) on
  it. The page is whatever else shares the drawer's parent. In the default overlay mode the drawer
  slides over the page; a dim scrim covers the rest of the parent, and a click on it closes the
  drawer. In inline mode (and whenever RailWidth > 0, or the parent is at least PinWidth wide) the
  drawer takes its own space (Align Left / Right) and the page is pushed aside.

  Design time: the drawer shows fully open at the size you give it. At run time it manages its own
  Align, Position.X, Width and Visible; Top is the design-time one and, as an overlay, the distance
  to the bottom of the parent is kept, so the drawer follows the height of the parent.
  The overlay drawer slides in from the edge of its parent: unless the parent is the form, set its
  ClipChildren so the drawer is not drawn outside of it while it moves.

  The scrim is a control the drawer creates in its parent at run time (never at design time, and it
  is not saved with the form). It is aligned to the whole parent (Align Contents), which is also
  how the drawer learns that the parent was resized (PinWidth). FMX anchors are deliberately not
  used: a run-time SetBounds of an anchored control is relative to the form's design-time size.
}

interface

uses
  System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, Daisy.Theme,
  Daisy.Drawers, Daisy.FMX.Control;

type
  // Internal: the dimmed overlay. It covers its parent except where the drawer is.
  TDaisyFmxDrawerScrim = class(TControl)
  strict private
    FCutOut: TRectF;
    FActive: Boolean;
    FOnPress: TNotifyEvent;
    FOnFit: TNotifyEvent;
  protected
    procedure Paint; override;
    procedure DoResized; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Present(const ACutOut: TRectF; AAlpha: Single);
    procedure Dismiss;
    // Dimming and swallowing the mouse; otherwise it is an invisible, click-through control
    property Active: Boolean read FActive;
    property OnPress: TNotifyEvent read FOnPress write FOnPress;
    // The scrim followed a change of its parent's size
    property OnFit: TNotifyEvent read FOnFit write FOnFit;
  end;

  TDaisyFmxDrawer = class(TDaisyControl)
  strict private
    FPlacement: TDaisyDrawerPlacement;
    FMode: TDaisyDrawerMode;
    FOpen: Boolean;
    FSideWidth: Integer;
    FRailWidth: Integer;
    FPinWidth: Integer;
    FOverlay: Boolean;
    FCloseOnOverlayClick: Boolean;
    FAnimated: Boolean;
    FOnOpen: TNotifyEvent;
    FOnClose: TNotifyEvent;
    FOnChange: TNotifyEvent;
    FProgress: Double;
    FFrom: Double;
    FTarget: Double;
    FStart: Int64;
    FAnimating: Boolean;
    FLayouting: Boolean;
    FSyncing: Boolean;
    FWasPinned: Boolean;
    FPlaced: Boolean;
    FFreeTop: Single;
    FFreeGap: Single;
    FScrim: TDaisyFmxDrawerScrim;
    procedure SetPlacement(const Value: TDaisyDrawerPlacement);
    procedure SetMode(const Value: TDaisyDrawerMode);
    procedure SetOpen(const Value: Boolean);
    procedure SetSideWidth(const Value: Integer);
    procedure SetRailWidth(const Value: Integer);
    procedure SetPinWidth(const Value: Integer);
    procedure SetOverlay(const Value: Boolean);
    function GetPinned: Boolean;
    function ParentSize(out AWidth, AHeight: Single): Boolean;
    function FormShowing: Boolean;
    function IsInline: Boolean;
    function AtEnd: Boolean;
    function TargetProgress: Double;
    function WantsScrim: Boolean;
    procedure Transition;
    procedure StopAnimation;
    procedure Tick(Sender: TObject);
    procedure Relayout;
    procedure RememberPlacement;
    procedure EnsureScrim;
    procedure UpdateScrim;
    procedure RaiseDrawer;
    procedure ScrimPressed(Sender: TObject);
    procedure ParentResized(Sender: TObject);
    procedure RealignParent;
  protected
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure ParentChanged; override;
    procedure Resize; override;
    procedure SizeChanged; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultShadowSize: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetBounds(X, Y, AWidth, AHeight: Single); override;
    procedure Toggle;
    procedure OpenDrawer;
    procedure CloseDrawer;
    // True while the parent is at least PinWidth wide: the drawer is then always open, inline
    property Pinned: Boolean read GetPinned;
    // 0 (closed) to 1 (open); animates between the two
    property Progress: Double read FProgress;
  published
    property Background default dbBase200;
    // The edge the drawer belongs to; the start edge is the right one in a right-to-left layout
    property Placement: TDaisyDrawerPlacement read FPlacement write SetPlacement default ddpStart;
    // ddmOverlay slides over the page; ddmInline pushes the page aside
    property Mode: TDaisyDrawerMode read FMode write SetMode default ddmOverlay;
    property Open: Boolean read FOpen write SetOpen default False;
    // The open width. At design time this follows Width.
    property SideWidth: Integer read FSideWidth write SetSideWidth default CDaisyDrawerDefaultWidth;
    // The width of the strip left when the drawer is closed (0 = nothing); the drawer is then inline
    property RailWidth: Integer read FRailWidth write SetRailWidth default 0;
    // When the parent is at least this wide the drawer stays open beside the page (0 = never)
    property PinWidth: Integer read FPinWidth write SetPinWidth default 0;
    // Dims the page behind an open overlay drawer
    property Overlay: Boolean read FOverlay write SetOverlay default True;
    property CloseOnOverlayClick: Boolean read FCloseOnOverlayClick write FCloseOnOverlayClick
      default True;
    property Animated: Boolean read FAnimated write FAnimated default True;
    property OnOpen: TNotifyEvent read FOnOpen write FOnOpen;
    property OnClose: TNotifyEvent read FOnClose write FOnClose;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses
  System.SysUtils, System.Math, System.Diagnostics, FMX.Graphics, FMX.Forms, Daisy.Animation;

{ TDaisyFmxDrawerScrim }

constructor TDaisyFmxDrawerScrim.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Align := TAlignLayout.Contents;
  HitTest := False;
  CanFocus := False;
  TabStop := False;
  Stored := False;
end;

procedure TDaisyFmxDrawerScrim.DoResized;
begin
  inherited;
  if Assigned(FOnFit) then
    FOnFit(Self);
end;

procedure TDaisyFmxDrawerScrim.Paint;

  procedure Dim(ALeft, ATop, ARight, ABottom: Single);
  begin
    if (ARight > ALeft) and (ABottom > ATop) then
      Canvas.FillRect(RectF(ALeft, ATop, ARight, ABottom), 0, 0, AllCorners, AbsoluteOpacity);
  end;

var
  LHole: TRectF;
begin
  if not FActive then
    Exit;
  Canvas.Fill.Kind := TBrushKind.Solid;
  Canvas.Fill.Color := TAlphaColors.Black;
  LHole := TRectF.Intersect(FCutOut, LocalRect);
  if LHole.IsEmpty then
    Dim(0, 0, Width, Height)
  else
  begin
    Dim(0, 0, Width, LHole.Top);
    Dim(0, LHole.Bottom, Width, Height);
    Dim(0, LHole.Top, LHole.Left, LHole.Bottom);
    Dim(LHole.Right, LHole.Top, Width, LHole.Bottom);
  end;
end;

procedure TDaisyFmxDrawerScrim.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single);
begin
  inherited;
  if (Button = TMouseButton.mbLeft) and Assigned(FOnPress) then
    FOnPress(Self);
end;

procedure TDaisyFmxDrawerScrim.Present(const ACutOut: TRectF; AAlpha: Single);
begin
  FCutOut := ACutOut;
  FActive := True;
  Opacity := AAlpha;
  HitTest := True;
  Repaint;
end;

procedure TDaisyFmxDrawerScrim.Dismiss;
begin
  if FActive then
  begin
    FActive := False;
    HitTest := False;
    Repaint;
  end;
end;

{ TDaisyFmxDrawer }

constructor TDaisyFmxDrawer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Background := dbBase200;
  FPlacement := ddpStart;
  FMode := ddmOverlay;
  FSideWidth := CDaisyDrawerDefaultWidth;
  FOverlay := True;
  FCloseOnOverlayClick := True;
  FAnimated := True;
  SetBounds(Position.X, Position.Y, FSideWidth, 480);
end;

destructor TDaisyFmxDrawer.Destroy;
begin
  TThread.RemoveQueuedEvents(nil, RealignParent);
  StopAnimation;
  inherited;
end;

function TDaisyFmxDrawer.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyFmxDrawer.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

// The sidebar sits on base-200, like the menu in the daisyUI examples
function TDaisyFmxDrawer.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
var
  LTheme: TDaisyTheme;
begin
  LTheme := Theme;
  Result := DaisyResolveColors(LTheme, Variant, dsSolid, dstNormal);
  if Variant = dvDefault then
  begin
    Result.Background := DaisyBaseColor(LTheme, Background);
    Result.Text := LTheme.BaseContent;
  end;
  Result.Border := TAlphaColors.Null;
end;

{ Layout }

function TDaisyFmxDrawer.ParentSize(out AWidth, AHeight: Single): Boolean;
var
  LContainer: IContainerObject;
begin
  Result := (Parent <> nil) and Supports(Parent, IContainerObject, LContainer);
  if Result then
  begin
    AWidth := LContainer.ContainerWidth;
    AHeight := LContainer.ContainerHeight;
  end;
end;

function TDaisyFmxDrawer.GetPinned: Boolean;
var
  LWidth, LHeight: Single;
begin
  Result := (FPinWidth > 0) and ParentSize(LWidth, LHeight) and
    DaisyDrawerPinned(Round(LWidth), FPinWidth);
end;

// The slide is only animated once the form is on screen
function TDaisyFmxDrawer.FormShowing: Boolean;
var
  LRoot: TFmxObject;
begin
  Result := False;
  if Root = nil then
    Exit;
  LRoot := Root.GetObject;
  Result := not (LRoot is TCommonCustomForm) or TCommonCustomForm(LRoot).Visible;
end;

function TDaisyFmxDrawer.IsInline: Boolean;
begin
  Result := (FMode = ddmInline) or (FRailWidth > 0) or Pinned;
end;

function TDaisyFmxDrawer.AtEnd: Boolean;
begin
  Result := (FPlacement = ddpEnd) <> IsRTL;
end;

function TDaisyFmxDrawer.TargetProgress: Double;
begin
  if FOpen or Pinned then
    Result := 1
  else
    Result := 0;
end;

procedure TDaisyFmxDrawer.RememberPlacement;
var
  LWidth, LHeight: Single;
begin
  if ParentSize(LWidth, LHeight) then
  begin
    FPlaced := True;
    FFreeTop := Position.Y;
    FFreeGap := LHeight - Position.Y - Height;
  end;
end;

procedure TDaisyFmxDrawer.SetBounds(X, Y, AWidth, AHeight: Single);
begin
  inherited;
  if not FLayouting and (Align = TAlignLayout.None) and
    ([csDesigning, csLoading, csDestroying] * ComponentState = []) then
    RememberPlacement;
end;

procedure TDaisyFmxDrawer.Relayout;
var
  LLayout: TDaisyDrawerLayout;
  LInline, LAtEnd: Boolean;
  LAlign: TAlignLayout;
  LParentWidth, LParentHeight, LHeight: Single;
begin
  if FLayouting or (csDesigning in ComponentState) or (csLoading in ComponentState) or
    (csDestroying in ComponentState) or not ParentSize(LParentWidth, LParentHeight) or
    (LParentWidth < 1) then
    Exit;

  // Top and the gap to the bottom of the parent are the ones the user gave while the drawer floats
  if not FPlaced then
    RememberPlacement;

  FLayouting := True;
  try
    LInline := IsInline;
    LAtEnd := AtEnd;
    LLayout := DaisyDrawerLayout(Round(LParentWidth), FSideWidth, FRailWidth, LInline, LAtEnd,
      FProgress);

    if LInline then
    begin
      if LAtEnd then
        LAlign := TAlignLayout.Right
      else
        LAlign := TAlignLayout.Left;
      if Align <> LAlign then
        Align := LAlign;
      if LLayout.Visible and not SameValue(Width, Single(LLayout.Width)) then
        Width := LLayout.Width;
    end
    else
    begin
      LHeight := Max(0, LParentHeight - FFreeTop - FFreeGap);
      if Align <> TAlignLayout.None then
        Align := TAlignLayout.None;
      if not SameValue(Position.X, Single(LLayout.Left)) or
        not SameValue(Width, Single(LLayout.Width)) or
        not SameValue(Position.Y, FFreeTop) or not SameValue(Height, LHeight) then
        SetBounds(LLayout.Left, FFreeTop, LLayout.Width, LHeight);
    end;

    if Visible <> LLayout.Visible then
      Visible := LLayout.Visible;
  finally
    FLayouting := False;
  end;
  UpdateScrim;
end;

procedure TDaisyFmxDrawer.Resize;
begin
  inherited;
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) and not FSyncing then
    FSideWidth := Round(Width);
end;

procedure TDaisyFmxDrawer.SizeChanged;
begin
  inherited;
  Relayout; // the layout direction changed
end;

procedure TDaisyFmxDrawer.ParentResized(Sender: TObject);
var
  LPinned: Boolean;
begin
  if csDestroying in ComponentState then
    Exit;
  LPinned := Pinned;
  if LPinned <> FWasPinned then
  begin
    FWasPinned := LPinned;
    StopAnimation;
    FProgress := TargetProgress;
    // The scrim reports resizing during parent alignment; refit siblings afterwards.
    TThread.RemoveQueuedEvents(nil, RealignParent);
    TThread.ForceQueue(nil, RealignParent);
  end;
  Relayout;
end;

procedure TDaisyFmxDrawer.RealignParent;
var
  LAlignRoot: IAlignRoot;
begin
  if Supports(Parent, IAlignRoot, LAlignRoot) then
    LAlignRoot.Realign;
end;

procedure TDaisyFmxDrawer.Loaded;
begin
  inherited;
  if csDesigning in ComponentState then
    Exit;
  EnsureScrim;
  FWasPinned := Pinned;
  FProgress := TargetProgress;
  Relayout;
end;

procedure TDaisyFmxDrawer.ParentChanged;
begin
  inherited;
  if [csDesigning, csLoading, csDestroying] * ComponentState <> [] then
    Exit;
  if Parent = nil then
  begin
    if FScrim <> nil then
    begin
      FScrim.Dismiss;
      FScrim.Parent := nil;
    end;
    Exit;
  end;
  EnsureScrim;
  FWasPinned := Pinned;
  if not FAnimating then
    FProgress := TargetProgress;
  Relayout;
end;

procedure TDaisyFmxDrawer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent <> nil) and (AComponent = FScrim) then
    FScrim := nil;
end;

{ Scrim }

procedure TDaisyFmxDrawer.EnsureScrim;
begin
  if ([csDesigning, csDestroying] * ComponentState <> []) or (Parent = nil) then
    Exit;
  if FScrim = nil then
  begin
    FScrim := TDaisyFmxDrawerScrim.Create(Self);
    FScrim.OnPress := ScrimPressed;
  end;
  if FScrim.Parent <> Parent then
  begin
    FScrim.OnFit := nil;
    FScrim.Parent := Parent;
    FScrim.OnFit := ParentResized;
  end;
end;

function TDaisyFmxDrawer.WantsScrim: Boolean;
begin
  Result := FOverlay and (FProgress > 0) and Visible and (Parent <> nil) and
    ([csDesigning, csDestroying] * ComponentState = []) and not IsInline;
end;

procedure TDaisyFmxDrawer.RaiseDrawer;
begin
  if FScrim <> nil then
    FScrim.BringToFront;
  BringToFront;
end;

procedure TDaisyFmxDrawer.UpdateScrim;
begin
  if FScrim = nil then
    Exit;
  if not WantsScrim then
  begin
    FScrim.Dismiss;
    Exit;
  end;
  if not FScrim.Active then
    RaiseDrawer;
  FScrim.Present(RectF(Position.X, Position.Y, Position.X + Width, Position.Y + Height),
    CDaisyDrawerOverlayAlpha * Min(1.0, FProgress));
end;

procedure TDaisyFmxDrawer.ScrimPressed(Sender: TObject);
begin
  if FCloseOnOverlayClick then
    CloseDrawer;
end;

{ Opening and closing }

procedure TDaisyFmxDrawer.StopAnimation;
begin
  if FAnimating then
  begin
    FAnimating := False;
    DaisyAnimationClock.RemoveListener(Tick);
  end;
end;

procedure TDaisyFmxDrawer.Transition;
begin
  FTarget := TargetProgress;
  if (csLoading in ComponentState) or (csDesigning in ComponentState) or not FAnimated or
    not FormShowing or (FTarget = FProgress) then
  begin
    StopAnimation;
    FProgress := FTarget;
    Relayout;
    Exit;
  end;

  if (FTarget > FProgress) and not IsInline then
    RaiseDrawer;
  FFrom := FProgress;
  FStart := TStopwatch.GetTimeStamp;
  if not FAnimating then
  begin
    FAnimating := True;
    DaisyAnimationClock.AddListener(Tick);
  end;
  Relayout;
end;

procedure TDaisyFmxDrawer.Tick(Sender: TObject);
var
  LT: Double;
begin
  LT := (TStopwatch.GetTimeStamp - FStart) / TStopwatch.Frequency / CDaisyDrawerSeconds;
  if LT >= 1 then
  begin
    FProgress := FTarget;
    StopAnimation;
  end
  else
    FProgress := FFrom + (FTarget - FFrom) * DaisyDrawerEase(LT);
  Relayout;
end;

procedure TDaisyFmxDrawer.SetOpen(const Value: Boolean);
begin
  if FOpen = Value then
    Exit;
  FOpen := Value;
  if (csLoading in ComponentState) or (csDesigning in ComponentState) then
    Exit;
  Transition;
  if FOpen then
  begin
    if Assigned(FOnOpen) then
      FOnOpen(Self);
  end
  else if Assigned(FOnClose) then
    FOnClose(Self);
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TDaisyFmxDrawer.Toggle;
begin
  Open := not FOpen;
end;

procedure TDaisyFmxDrawer.OpenDrawer;
begin
  Open := True;
end;

procedure TDaisyFmxDrawer.CloseDrawer;
begin
  Open := False;
end;

{ Properties }

procedure TDaisyFmxDrawer.SetPlacement(const Value: TDaisyDrawerPlacement);
begin
  if FPlacement = Value then
    Exit;
  FPlacement := Value;
  Relayout;
end;

procedure TDaisyFmxDrawer.SetMode(const Value: TDaisyDrawerMode);
begin
  if FMode = Value then
    Exit;
  FMode := Value;
  Relayout;
end;

procedure TDaisyFmxDrawer.SetSideWidth(const Value: Integer);
begin
  if (FSideWidth = Value) or (Value < 0) then
    Exit;
  FSideWidth := Value;
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) then
  begin
    FSyncing := True;
    try
      SetBounds(Position.X, Position.Y, Value, Height);
    finally
      FSyncing := False;
    end;
  end
  else
    Relayout;
end;

procedure TDaisyFmxDrawer.SetRailWidth(const Value: Integer);
begin
  if (FRailWidth = Value) or (Value < 0) then
    Exit;
  FRailWidth := Value;
  Relayout;
end;

procedure TDaisyFmxDrawer.SetPinWidth(const Value: Integer);
begin
  if (FPinWidth = Value) or (Value < 0) then
    Exit;
  FPinWidth := Value;
  ParentResized(nil);
end;

procedure TDaisyFmxDrawer.SetOverlay(const Value: Boolean);
begin
  if FOverlay = Value then
    Exit;
  FOverlay := Value;
  UpdateScrim;
end;

end.
