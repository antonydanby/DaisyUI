unit Daisy.VCL.Drawer;

{
  TDaisyDrawer - the daisyUI drawer: a side panel that slides in over the page and dims it, or
  sits beside the page.

  The drawer is only the side panel: drop the sidebar's controls (a TDaisyMenu, buttons ...) on it.
  The page is whatever else shares the drawer's parent. In the default overlay mode the drawer slides
  over the page; a dim scrim covers the rest of the parent, and a click on it closes the drawer.
  In inline mode (and whenever RailWidth > 0, or the parent is at least PinWidth wide) the drawer takes
  its own space and the page is pushed aside.

  Design time: the drawer shows fully open at the size you give it. At run time it manages its own
  Left, Width, Align, Anchors and Visible; Top and Height are the design-time ones.
}

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, System.Types, System.UITypes,
  System.Math, System.Diagnostics, System.Generics.Collections, Vcl.Controls, Vcl.Graphics,
  Vcl.Forms, Vcl.ExtCtrls, Daisy.Theme, Daisy.Drawers, Daisy.VCL.Control;

const
  CM_DAISYDRAWERRELAYOUT = WM_APP + 44;

type
  TDaisyDrawer = class;

  // Internal: reports size and position changes of a window the drawer depends on.
  // It hooks the window's WindowProc once and lives as long as that window.
  TDaisyDrawerWatch = class(TComponent)
  strict private
    FControl: TWinControl;
    FOldProc: TWndMethod;
    FDrawers: TList<TDaisyDrawer>;
    FCompositeWnd: HWND;
    FRestoreComposite: Boolean;
    procedure UpdateComposition;
    procedure ReleaseComposition;
    procedure Hook(var Message: TMessage);
  public
    constructor Create(AControl: TWinControl); reintroduce;
    destructor Destroy; override;
    procedure Add(ADrawer: TDaisyDrawer);
    procedure Remove(ADrawer: TDaisyDrawer);
    class function Obtain(AControl: TWinControl): TDaisyDrawerWatch;
  end;

  // Internal: the dimmed overlay. A layered popup over the parent's client area with a hole where
  // the drawer is, so it dims live content (including child windows) and the drawer stays clear.
  TDaisyDrawerScrim = class(TWinControl)
  strict private
    FOnPress: TNotifyEvent;
    FSurface: TBitmap;
    FCutOut: TRect;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMMouseActivate(var Message: TWMMouseActivate); message WM_MOUSEACTIVATE;
    procedure WMLButtonDown(var Message: TWMLButtonDown); message WM_LBUTTONDOWN;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Present(AOwnerWnd: HWND; const AArea, ACutOut: TRect; AAlpha: Byte);
    procedure Dismiss;
    property OnPress: TNotifyEvent read FOnPress write FOnPress;
  end;

  TDaisyDrawer = class(TDaisyControl)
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
    FTimer: TTimer;
    FLayouting: Boolean;
    FSyncing: Boolean;
    FRelayoutPending: Boolean;
    FWasPinned: Boolean;
    FScrim: TDaisyDrawerScrim;
    FWatches: TList<TDaisyDrawerWatch>;
    procedure SetPlacement(const Value: TDaisyDrawerPlacement);
    procedure SetMode(const Value: TDaisyDrawerMode);
    procedure SetOpen(const Value: Boolean);
    procedure SetSideWidth(const Value: Integer);
    procedure SetRailWidth(const Value: Integer);
    procedure SetPinWidth(const Value: Integer);
    procedure SetOverlay(const Value: Boolean);
    function GetPinned: Boolean;
    function IsInline: Boolean;
    function AtEnd: Boolean;
    function TargetProgress: Double;
    function WantsScrim: Boolean;
    procedure Transition;
    procedure StopAnimation;
    procedure Tick(Sender: TObject);
    procedure Relayout;
    procedure ScheduleRelayout;
    procedure UpdateScrim;
    procedure ScrimPressed(Sender: TObject);
    procedure UpdateWatches;
    procedure ReleaseWatches;
    procedure CMShowingChanged(var Message: TMessage); message CM_SHOWINGCHANGED;
    procedure CMRelayout(var Message: TMessage); message CM_DAISYDRAWERRELAYOUT;
  protected
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure SizeChanged; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultShadowSize: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetParent(AParent: TWinControl); override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    // Internal: called by the watchers when the parent or the form changes size or position
    procedure WatchedChanged(AShowChanged: Boolean = False);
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

const
  CWatchName = 'DaisyDrawerWatch';

{ TDaisyDrawerWatch }

class function TDaisyDrawerWatch.Obtain(AControl: TWinControl): TDaisyDrawerWatch;
var
  LFound: TComponent;
begin
  LFound := AControl.FindComponent(CWatchName);
  if LFound is TDaisyDrawerWatch then
    Result := TDaisyDrawerWatch(LFound)
  else
    Result := TDaisyDrawerWatch.Create(AControl);
end;

constructor TDaisyDrawerWatch.Create(AControl: TWinControl);
begin
  inherited Create(AControl);
  Name := CWatchName;
  FControl := AControl;
  FDrawers := TList<TDaisyDrawer>.Create;
  FOldProc := AControl.WindowProc;
  AControl.WindowProc := Hook;
end;

destructor TDaisyDrawerWatch.Destroy;
begin
  ReleaseComposition;
  // The window dies with its owner, but restore the chain when nobody hooked above us
  if (FControl <> nil) and (TMethod(FControl.WindowProc).Data = Pointer(Self)) then
    FControl.WindowProc := FOldProc;
  FDrawers.Free;
  inherited;
end;

procedure TDaisyDrawerWatch.Add(ADrawer: TDaisyDrawer);
begin
  if FDrawers.IndexOf(ADrawer) < 0 then
    FDrawers.Add(ADrawer);
  UpdateComposition;
end;

procedure TDaisyDrawerWatch.Remove(ADrawer: TDaisyDrawer);
begin
  FDrawers.Remove(ADrawer);
  UpdateComposition;
end;

procedure TDaisyDrawerWatch.UpdateComposition;
var
  LDrawer: TDaisyDrawer;
  LNeeded: Boolean;
  LStyle: LONG_PTR;
begin
  LNeeded := False;
  for LDrawer in FDrawers do
    if LDrawer.Parent = FControl then
    begin
      LNeeded := True;
      Break;
    end;
  if not LNeeded or not FControl.HandleAllocated then
  begin
    ReleaseComposition;
    Exit;
  end;
  if FCompositeWnd = FControl.Handle then
    Exit;
  FCompositeWnd := FControl.Handle;
  LStyle := GetWindowLongPtr(FCompositeWnd, GWL_EXSTYLE);
  FRestoreComposite := LStyle and WS_EX_COMPOSITED = 0;
  // The moving drawer and the page it exposes must be presented as one child-window tree.
  if FRestoreComposite then
    SetWindowLongPtr(FCompositeWnd, GWL_EXSTYLE, LStyle or WS_EX_COMPOSITED);
end;

procedure TDaisyDrawerWatch.ReleaseComposition;
begin
  if FRestoreComposite and FControl.HandleAllocated and (FControl.Handle = FCompositeWnd) then
    SetWindowLongPtr(FCompositeWnd, GWL_EXSTYLE,
      GetWindowLongPtr(FCompositeWnd, GWL_EXSTYLE) and not LONG_PTR(WS_EX_COMPOSITED));
  FCompositeWnd := 0;
  FRestoreComposite := False;
end;

procedure TDaisyDrawerWatch.Hook(var Message: TMessage);
var
  LDrawers: TArray<TDaisyDrawer>;
  LDrawer: TDaisyDrawer;
begin
  FOldProc(Message);
  if Message.Msg = WM_NCDESTROY then
  begin
    FCompositeWnd := 0;
    FRestoreComposite := False;
  end;
  case Message.Msg of
    WM_SIZE, WM_MOVE, WM_WINDOWPOSCHANGED, WM_SHOWWINDOW:
      if FDrawers.Count > 0 then
      begin
        UpdateComposition;
        LDrawers := FDrawers.ToArray; // a drawer may unsubscribe while it reacts
        for LDrawer in LDrawers do
          if FDrawers.IndexOf(LDrawer) >= 0 then
            LDrawer.WatchedChanged(Message.Msg = WM_SHOWWINDOW);
      end;
  end;
end;

{ TDaisyDrawerScrim }

constructor TDaisyDrawerScrim.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSurface := TBitmap.Create;
  FSurface.PixelFormat := pf32bit;
  FSurface.AlphaFormat := afPremultiplied;
end;

destructor TDaisyDrawerScrim.Destroy;
begin
  FSurface.Free;
  inherited;
end;

procedure TDaisyDrawerScrim.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := WS_POPUP;
  Params.ExStyle := WS_EX_TOOLWINDOW or WS_EX_LAYERED or WS_EX_NOACTIVATE;
end;

procedure TDaisyDrawerScrim.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TDaisyDrawerScrim.WMMouseActivate(var Message: TWMMouseActivate);
begin
  Message.Result := MA_NOACTIVATE;
end;

procedure TDaisyDrawerScrim.WMLButtonDown(var Message: TWMLButtonDown);
begin
  if Assigned(FOnPress) then
    FOnPress(Self);
end;

procedure TDaisyDrawerScrim.Present(AOwnerWnd: HWND; const AArea, ACutOut: TRect; AAlpha: Byte);
var
  LPosition, LSource: TPoint;
  LSize: TSize;
  LBlend: TBlendFunction;
  LPixel: PCardinal;
  LCutOut: TRect;
  X, Y: Integer;
begin
  if IsRectEmpty(AArea) then
  begin
    Dismiss;
    Exit;
  end;
  HandleNeeded;
  // An owned popup stays above its form, but not above other applications
  if HWND(GetWindowLongPtr(Handle, GWLP_HWNDPARENT)) <> AOwnerWnd then
    SetWindowLongPtr(Handle, GWLP_HWNDPARENT, LONG_PTR(AOwnerWnd));

  if (FSurface.Width <> AArea.Width) or (FSurface.Height <> AArea.Height) or
    not EqualRect(FCutOut, ACutOut) then
  begin
    FSurface.SetSize(AArea.Width, AArea.Height);
    if not IntersectRect(LCutOut, ACutOut, Rect(0, 0, AArea.Width, AArea.Height)) then
      LCutOut := Rect(0, 0, 0, 0);
    for Y := 0 to FSurface.Height - 1 do
    begin
      LPixel := FSurface.ScanLine[FSurface.Height - 1 - Y];
      for X := 0 to FSurface.Width - 1 do
      begin
        LPixel^ := $FF000000;
        Inc(LPixel);
      end;
      if (Y >= LCutOut.Top) and (Y < LCutOut.Bottom) then
      begin
        LPixel := FSurface.ScanLine[FSurface.Height - 1 - Y];
        Inc(LPixel, LCutOut.Left);
        FillChar(LPixel^, LCutOut.Width * SizeOf(Cardinal), 0);
      end;
    end;
    FCutOut := ACutOut;
  end;

  LPosition := AArea.TopLeft;
  LSize := TSize.Create(AArea.Width, AArea.Height);
  LSource := Point(0, 0);
  LBlend.BlendOp := AC_SRC_OVER;
  LBlend.BlendFlags := 0;
  LBlend.SourceConstantAlpha := AAlpha;
  LBlend.AlphaFormat := AC_SRC_ALPHA;
  // Publish the moving cutout and opacity together, without erasing a live window region.
  if not UpdateLayeredWindow(Handle, 0, @LPosition, @LSize, FSurface.Canvas.Handle,
    @LSource, 0, @LBlend, ULW_ALPHA) then
    RaiseLastOSError;
  if not IsWindowVisible(Handle) then
    ShowWindow(Handle, SW_SHOWNOACTIVATE);
end;

procedure TDaisyDrawerScrim.Dismiss;
begin
  if HandleAllocated and IsWindowVisible(Handle) then
    ShowWindow(Handle, SW_HIDE);
end;

{ TDaisyDrawer }

constructor TDaisyDrawer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Background := dbBase200;
  ControlStyle := ControlStyle + [csAcceptsControls];
  FPlacement := ddpStart;
  FMode := ddmOverlay;
  FSideWidth := CDaisyDrawerDefaultWidth;
  FOverlay := True;
  FCloseOnOverlayClick := True;
  FAnimated := True;
  FTimer := TTimer.Create(Self);
  FTimer.Enabled := False;
  FTimer.Interval := 15;
  FTimer.OnTimer := Tick;
  FWatches := TList<TDaisyDrawerWatch>.Create;
  SetBounds(Left, Top, FSideWidth, 480);
end;

destructor TDaisyDrawer.Destroy;
begin
  StopAnimation;
  ReleaseWatches;
  FWatches.Free;
  inherited;
end;

function TDaisyDrawer.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyDrawer.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

// The sidebar sits on base-200, like the menu in the daisyUI examples
function TDaisyDrawer.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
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

function TDaisyDrawer.GetPinned: Boolean;
begin
  Result := (FPinWidth > 0) and (Parent <> nil) and Parent.HandleAllocated and
    DaisyDrawerPinned(Parent.ClientWidth, ScaleValue(FPinWidth));
end;

function TDaisyDrawer.IsInline: Boolean;
begin
  Result := (FMode = ddmInline) or (FRailWidth > 0) or Pinned;
end;

function TDaisyDrawer.AtEnd: Boolean;
begin
  Result := (FPlacement = ddpEnd) <> IsRTL;
end;

function TDaisyDrawer.TargetProgress: Double;
begin
  if FOpen or Pinned then
    Result := 1
  else
    Result := 0;
end;

procedure TDaisyDrawer.Relayout;
var
  LLayout: TDaisyDrawerLayout;
  LInline, LAtEnd: Boolean;
  LAlign: TAlign;
  LAnchors: TAnchors;
begin
  if FLayouting or (csDesigning in ComponentState) or (csLoading in ComponentState) or
    (csDestroying in ComponentState) or (Parent = nil) or not Parent.HandleAllocated then
    Exit;

  FLayouting := True;
  try
    LInline := IsInline;
    LAtEnd := AtEnd;
    LLayout := DaisyDrawerLayout(Parent.ClientWidth, ScaleValue(FSideWidth),
      ScaleValue(FRailWidth), LInline, LAtEnd, FProgress);

    if LInline then
    begin
      if LAtEnd then
        LAlign := alRight
      else
        LAlign := alLeft;
      if Align <> LAlign then
        Align := LAlign;
      if Width <> LLayout.Width then
        Width := LLayout.Width;
    end
    else
    begin
      if LAtEnd then
        LAnchors := [akTop, akBottom, akRight]
      else
        LAnchors := [akTop, akBottom, akLeft];
      if Align <> alNone then
        Align := alNone;
      if Anchors <> LAnchors then
        Anchors := LAnchors;
      if (Left <> LLayout.Left) or (Width <> LLayout.Width) then
        SetBounds(LLayout.Left, Top, LLayout.Width, Height);
    end;

    if Visible <> LLayout.Visible then
      Visible := LLayout.Visible;
  finally
    FLayouting := False;
  end;
  UpdateScrim;
end;

procedure TDaisyDrawer.ScheduleRelayout;
begin
  if (csDesigning in ComponentState) or FRelayoutPending or not HandleAllocated then
    Exit;
  FRelayoutPending := True;
  PostMessage(Handle, CM_DAISYDRAWERRELAYOUT, 0, 0);
end;

procedure TDaisyDrawer.CMRelayout(var Message: TMessage);
begin
  FRelayoutPending := False;
  Relayout;
end;

procedure TDaisyDrawer.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
begin
  inherited SetBounds(ALeft, ATop, AWidth, AHeight);
  if csDesigning in ComponentState then
  begin
    if not (csLoading in ComponentState) and not FSyncing then
      FSideWidth := MulDiv(AWidth, 96, CurrentPPI);
  end
  else if not FLayouting and not (csLoading in ComponentState) then
    ScheduleRelayout; // something else moved us (for example FlipChildren): restore the layout
end;

procedure TDaisyDrawer.SizeChanged;
begin
  inherited;
  ScheduleRelayout; // the layout direction changed
end;

procedure TDaisyDrawer.WatchedChanged(AShowChanged: Boolean);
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
  end;
  Relayout;
  // the window state may not be final yet while WM_SHOWWINDOW is being handled: look again afterwards
  if AShowChanged then
    ScheduleRelayout;
end;

procedure TDaisyDrawer.CreateWnd;
begin
  inherited CreateWnd;
  if csDesigning in ComponentState then
    Exit;
  UpdateWatches;
  if not FAnimating then
  begin
    FWasPinned := Pinned;
    FProgress := TargetProgress;
  end;
  Relayout;
end;

procedure TDaisyDrawer.DestroyWnd;
begin
  if FScrim <> nil then
    FScrim.Dismiss;
  inherited;
end;

procedure TDaisyDrawer.Loaded;
begin
  inherited;
  if csDesigning in ComponentState then
    Exit;
  FProgress := TargetProgress;
  Relayout;
end;

procedure TDaisyDrawer.SetParent(AParent: TWinControl);
begin
  if AParent <> Parent then
  begin
    ReleaseWatches;
    if FScrim <> nil then
      FScrim.Dismiss;
  end;
  inherited SetParent(AParent);
  if (AParent <> nil) and not (csDesigning in ComponentState) then
  begin
    UpdateWatches;
    ScheduleRelayout;
  end;
end;

// Every ancestor is watched: a page control hides a whole sheet, and only that sheet hears about it
procedure TDaisyDrawer.UpdateWatches;
var
  LControl: TWinControl;
  LWatch: TDaisyDrawerWatch;
begin
  if (Parent = nil) or (csDesigning in ComponentState) then
    Exit;
  ReleaseWatches;
  LControl := Parent;
  while LControl <> nil do
  begin
    LWatch := TDaisyDrawerWatch.Obtain(LControl);
    LWatch.FreeNotification(Self);
    LWatch.Add(Self);
    FWatches.Add(LWatch);
    LControl := LControl.Parent;
  end;
end;

procedure TDaisyDrawer.ReleaseWatches;
var
  LWatch: TDaisyDrawerWatch;
begin
  for LWatch in FWatches do
  begin
    LWatch.Remove(Self);
    LWatch.RemoveFreeNotification(Self);
  end;
  FWatches.Clear;
end;

procedure TDaisyDrawer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if Operation = opRemove then
  begin
    if AComponent is TDaisyDrawerWatch then
      FWatches.Remove(TDaisyDrawerWatch(AComponent));
    if AComponent = FScrim then
      FScrim := nil;
  end;
end;

{ Scrim }

// Showing only says this control is visible: a hidden ancestor needs the window state
function TDaisyDrawer.WantsScrim: Boolean;
begin
  Result := FOverlay and (FProgress > 0) and not (csDesigning in ComponentState) and
    not (csDestroying in ComponentState) and not IsInline and HandleAllocated and
    IsWindowVisible(Handle) and (GetParentForm(Self) <> nil) and GetParentForm(Self).HandleAllocated;
end;

procedure TDaisyDrawer.UpdateScrim;
var
  LOrigin: TPoint;
  LArea: TRect;
begin
  if not WantsScrim then
  begin
    if FScrim <> nil then
      FScrim.Dismiss;
    Exit;
  end;

  if FScrim = nil then
  begin
    FScrim := TDaisyDrawerScrim.Create(Self);
    FScrim.OnPress := ScrimPressed;
  end;
  LOrigin := Parent.ClientToScreen(Point(0, 0));
  LArea := Rect(LOrigin.X, LOrigin.Y, LOrigin.X + Parent.ClientWidth, LOrigin.Y + Parent.ClientHeight);
  FScrim.Present(GetParentForm(Self).Handle, LArea, BoundsRect,
    Round(255 * CDaisyDrawerOverlayAlpha * Min(1.0, FProgress)));
end;

procedure TDaisyDrawer.ScrimPressed(Sender: TObject);
begin
  if FCloseOnOverlayClick then
    CloseDrawer;
end;

procedure TDaisyDrawer.CMShowingChanged(var Message: TMessage);
begin
  inherited;
  UpdateScrim;
end;

{ Opening and closing }

procedure TDaisyDrawer.StopAnimation;
begin
  if FAnimating then
  begin
    FAnimating := False;
    FTimer.Enabled := False;
  end;
end;

procedure TDaisyDrawer.Transition;
begin
  FTarget := TargetProgress;
  if (csLoading in ComponentState) or (csDesigning in ComponentState) or not FAnimated or
    not HandleAllocated or (Parent = nil) or not Parent.HandleAllocated or
    not IsWindowVisible(Parent.Handle) or (FTarget = FProgress) then
  begin
    StopAnimation;
    FProgress := FTarget;
    Relayout;
    Exit;
  end;

  if (FTarget > FProgress) and not IsInline then
    BringToFront;
  FFrom := FProgress;
  FStart := TStopwatch.GetTimeStamp;
  if not FAnimating then
  begin
    FAnimating := True;
    FTimer.Enabled := True;
  end;
  Relayout;
end;

procedure TDaisyDrawer.Tick(Sender: TObject);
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

procedure TDaisyDrawer.SetOpen(const Value: Boolean);
begin
  if FOpen = Value then
    Exit;
  if Value and not HandleAllocated and not (csLoading in ComponentState) and
    not (csDesigning in ComponentState) and (Parent <> nil) and Parent.HandleAllocated and
    IsWindowVisible(Parent.Handle) then
    HandleNeeded;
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

procedure TDaisyDrawer.Toggle;
begin
  Open := not FOpen;
end;

procedure TDaisyDrawer.OpenDrawer;
begin
  Open := True;
end;

procedure TDaisyDrawer.CloseDrawer;
begin
  Open := False;
end;

{ Properties }

procedure TDaisyDrawer.SetPlacement(const Value: TDaisyDrawerPlacement);
begin
  if FPlacement = Value then
    Exit;
  FPlacement := Value;
  Relayout;
end;

procedure TDaisyDrawer.SetMode(const Value: TDaisyDrawerMode);
begin
  if FMode = Value then
    Exit;
  FMode := Value;
  Relayout;
end;

procedure TDaisyDrawer.SetSideWidth(const Value: Integer);
begin
  if (FSideWidth = Value) or (Value < 0) then
    Exit;
  FSideWidth := Value;
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) then
  begin
    FSyncing := True;
    try
      SetBounds(Left, Top, ScaleValue(Value), Height);
    finally
      FSyncing := False;
    end;
  end
  else
    Relayout;
end;

procedure TDaisyDrawer.SetRailWidth(const Value: Integer);
begin
  if (FRailWidth = Value) or (Value < 0) then
    Exit;
  FRailWidth := Value;
  Relayout;
end;

procedure TDaisyDrawer.SetPinWidth(const Value: Integer);
begin
  if (FPinWidth = Value) or (Value < 0) then
    Exit;
  FPinWidth := Value;
  WatchedChanged;
end;

procedure TDaisyDrawer.SetOverlay(const Value: Boolean);
begin
  if FOverlay = Value then
    Exit;
  FOverlay := Value;
  UpdateScrim;
end;

end.
