unit Daisy.VCL.Control;

{
  TDaisyControl - base class for all DaisyUI VCL components.

  Owns everything the components have in common: theme resolution, variant /
  style / size, spacing, corner radius, shadow, hover / pressed / focus state,
  transparent corners and the GDI+ drawing helpers. Descendants only describe
  their own content by overriding DrawContent (and a few Default* hooks).
}

interface

uses
  Winapi.Windows, Winapi.Messages, Winapi.GDIPAPI, Winapi.GDIPOBJ,
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, System.TypInfo,
  Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.Direct2D, Vcl.ExtCtrls, Daisy.Theme, Daisy.SVG, Daisy.Animation, Daisy.Widgets,
  Daisy.Tooltips, Daisy.VCL.Hint, Daisy.Containers, Daisy.Aura;

type
  TDaisyControl = class(TCustomControl)
  strict private
    FThemeKind: TDaisyThemeKind;
    FVariant: TDaisyVariant;
    FStyle: TDaisyStyle;
    FBaseBackground: TDaisyBackground;
    FSurfaceBordered: Boolean;
    FSize: TDaisySize;
    FContentPadding: Integer;
    FWordWrap: Boolean;
    FCaptionAlignment: TDaisyCaptionAlignment;
    FCornerRadius: Integer;
    FShadowSize: Integer;
    FJoinCorners: TDaisyCorners;
    FJoinSelected: Boolean;
    FJoinClick: TNotifyEvent;
    FHot: Boolean;
    FPressed: Boolean;
    FShowFocus: Boolean;
    FFlipGlyphs: Boolean;
    FTrackedItem: Integer;
    FHintSVG: TStrings;
    FHintPlacement: TDaisyHintPlacement;
    FHintAlign: TDaisyHintAlign;
    FHintVariant: TDaisyVariant;
    FHintOpen: Boolean;
    FHintData: TDaisyHintData;
    FOpenWindow: TDaisyHintWindow;
    FOpenTimer: TTimer;
    FOpenSignature: string;
    FAura: TDaisyAuraKind;
    FAuraSize: TDaisyAuraSize;
    FAuraColor: TColor;
    FAuraBackColor: TColor;
    FAuraAnimated: Boolean;
    FAuraDuration: Integer;
    FAuraRenderer: TDaisyAuraRenderer;
    FAuraTicking: Boolean;
    procedure SetAura(const Value: TDaisyAuraKind);
    procedure SetAuraSize(const Value: TDaisyAuraSize);
    procedure SetAuraColor(const Value: TColor);
    procedure SetAuraBackColor(const Value: TColor);
    procedure SetAuraAnimated(const Value: Boolean);
    procedure SetAuraDuration(const Value: Integer);
    procedure AuraTick(Sender: TObject);
    procedure UpdateAuraTicking;
    procedure DrawAura(AGraphics: TGPGraphics);
    procedure SetTrackedItem(const Value: Integer);
    procedure SetHintSVG(const Value: TStrings);
    procedure SetHintPlacement(const Value: TDaisyHintPlacement);
    procedure SetHintAlign(const Value: TDaisyHintAlign);
    procedure SetHintVariant(const Value: TDaisyVariant);
    procedure SetHintOpen(const Value: Boolean);
    procedure HintLookChanged(Sender: TObject);
    function BuildHintData(out ACursorRect: TRect): TDaisyHintData;
    procedure SyncOpenHint(Sender: TObject);
    procedure HideOpenHint;
    procedure UpdateOpenHint;
    procedure CMHintShow(var Message: TCMHintShow); message CM_HINTSHOW;
    procedure SetThemeKind(const Value: TDaisyThemeKind);
    procedure SetVariant(const Value: TDaisyVariant);
    procedure SetStyle(const Value: TDaisyStyle);
    procedure SetBaseBackground(const Value: TDaisyBackground);
    procedure SetSurfaceBordered(const Value: Boolean);
    procedure ReadLegacyStyle(Reader: TReader);
    procedure SetSizeKind(const Value: TDaisySize);
    procedure SetContentPadding(const Value: Integer);
    procedure SetWordWrap(const Value: Boolean);
    procedure SetCaptionAlignment(const Value: TDaisyCaptionAlignment);
    procedure SetCornerRadius(const Value: Integer);
    procedure SetShadowSize(const Value: Integer);
    procedure SetHot(const Value: Boolean);
    procedure SetPressed(const Value: Boolean);
    function GetTheme: TDaisyTheme;
    procedure GlobalThemeChanged(Sender: TObject);
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMLButtonDblClk(var Message: TWMLButtonDblClk); message WM_LBUTTONDBLCLK;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMBiDiModeChanged(var Message: TMessage); message CM_BIDIMODECHANGED;
    class var FThemedTitleBar: Boolean;
    class procedure SetThemedTitleBar(const Value: Boolean); static;
  protected
    procedure CreateWnd; override;
    procedure DefineProperties(Filer: TFiler); override;
    procedure WndProc(var Message: TMessage); override;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
    procedure Paint; override;
    procedure Resize; override;
    procedure Loaded; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;

    // Only controls whose look has solid / outline / dash / soft / ghost forms (buttons, badges,
    // fields, panels, alerts ...) redeclare Style as published; elsewhere it would do nothing.
    property Style: TDaisyStyle read FStyle write SetStyle default dsSolid;
    property Background: TDaisyBackground read FBaseBackground write SetBaseBackground default dbBase100;
    property Bordered: Boolean read FSurfaceBordered write SetSurfaceBordered default True;
    property WordWrap: Boolean read FWordWrap write SetWordWrap default False;
    property CaptionAlignment: TDaisyCaptionAlignment read FCaptionAlignment
      write SetCaptionAlignment default caCentreAligned;

    // daisyUI aura: a coloured light circling the body. Only the controls that publish these
    // properties (buttons and cards) show it; the space it needs is kept free around the body.
    property Aura: TDaisyAuraKind read FAura write SetAura default akNone;
    property AuraSize: TDaisyAuraSize read FAuraSize write SetAuraSize default azMD;
    // clNone = the variant colour (the text colour for the default variant)
    property AuraColor: TColor read FAuraColor write SetAuraColor default Vcl.Graphics.clNone;
    // clNone = no colour behind the light (aura-bg-*)
    property AuraBackColor: TColor read FAuraBackColor write SetAuraBackColor default Vcl.Graphics.clNone;
    property AuraAnimated: Boolean read FAuraAnimated write SetAuraAnimated default True;
    // Milliseconds for one turn; 0 = the style default (6 s, 20 s for holo)
    property AuraDuration: Integer read FAuraDuration write SetAuraDuration default 0;
    // dzUserDefined: the user sets the bounds, so nothing may resize the control to fit its size
    function IsUserSized: Boolean;
    function AuraMargin: Integer;

    { Hooks for descendants }
    function IsInteractive: Boolean; virtual;
    property ShowFocusCue: Boolean read FShowFocus;
    // False when a descendant draws its own focus indication
    function DrawsFocusRing: Boolean; virtual;
    function DefaultCornerRadius: Integer; virtual;
    function DefaultShadowSize: Integer; virtual;
    // The theme colour picked by Background; fields, boxes and switches paint their surface with it
    function BaseSurface: TAlphaColor;
    function DefaultContentPadding: Integer; virtual;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; virtual;
    procedure SizeChanged; virtual;
    procedure SurfaceChanged; virtual;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); virtual;

    { State and metrics }
    function ResolvedThemeKind: TDaisyThemeKind;
    function DesignFormStyler: TComponent;
    function GetState: TDaisyState; virtual;
    function ResolveColors: TDaisyColors;
    function ScaleValue(AValue: Integer): Integer;
    function ResolvedCornerRadius: Integer;
    function ResolvedShadowSize: Integer;
    function ResolvedContentPadding: Integer;
    function BodyRect: TRect;
    function ContentRect: TRect;
    property Hot: Boolean read FHot;
    property Pressed: Boolean read FPressed write SetPressed;

    { Item tracking for components made of several clickable items (the navigation components).
      Descendants return the item under a point (left-to-right layout coordinates, -1 for none)
      from TrackedItemAt; the base keeps TrackedItem on the item under the mouse. }
    function TrackedItemAt(const APoint: TPoint): Integer; virtual;
    procedure TrackedItemChanged; virtual;
    property TrackedItem: Integer read FTrackedItem;
    // Hand cursor while the mouse is over a clickable item, the default cursor otherwise
    procedure SetItemCursor(AHand: Boolean);
    // The keyboard focus outline drawn around one item
    procedure DrawItemFocus(AGraphics: TGPGraphics; const ARect: TRectF; ARadius: Single);

    { Right-to-left support.
      Components lay out in left-to-right coordinates; when IsRTL is True everything drawn
      through the helpers below (and mouse input) is mirrored across the control's width. }
    // True when the layout is mirrored (BiDiMode = bdRightToLeft)
    function IsRTL: Boolean;
    // True when text should read right to left (any right-to-left BiDiMode)
    function IsRTLReading: Boolean;
    // Mirrors a logical X / rect / point into physical coordinates (and back: it is its own inverse)
    function MirrorX(AX: Integer): Integer;
    function MirrorRect(const ARect: TRect): TRect;
    function MirrorPoint(const APoint: TPoint): TPoint;
    // Logical client coordinates <-> screen coordinates (VCL's own conversions are physical)
    function LogicalToScreen(const APoint: TPoint): TPoint;
    function ScreenToLogical(const APoint: TPoint): TPoint;
    function LogicalToScreenRect(const ARect: TRect): TRect;
    // Directional icons (arrows, chevrons) keep mirroring with the layout; others are drawn upright
    property FlipGlyphs: Boolean read FFlipGlyphs write FFlipGlyphs;
    // Counter-flips non-directional glyphs about the box centre; pair with AGraphics.EndContainer
    function BeginGlyphFlip(AGraphics: TGPGraphics; const ABox: TRectF;
      out AState: GraphicsContainer): Boolean;

    { Tooltips: the standard Hint / ShowHint, drawn as a daisyUI tooltip (see TDaisyHintWindow).
      Override to aim the tooltip at one part of the control: ATarget is in logical client
      coordinates (default ClientRect), ACursorRect (physical client coordinates) is the area
      that keeps the current tooltip - leaving it shows a fresh one. }
    procedure DescribeHint(var ATarget: TRect; var APlacement: TDaisyHintPlacement;
      var ACursorRect: TRect); virtual;

    { Drawing helpers }
    function CaptionGroupLeft(const ARect: TRect; AWidth: Integer): Integer;
    function CaptionTextWidth(const AText: string; AAvailableWidth: Integer): Integer;
    procedure DrawCaptionText(const AText: string; const ARect: TRect; AColor: TAlphaColor);
    function NewGraphics: TGPGraphics;
    procedure DrawText(const AText: string; const ARect: TRect; AColor: TAlphaColor;
      AFontSize: Integer; ABold: Boolean; AFlags: Cardinal);
    function MeasureTextHeight(const AText: string; AWidth, AFontSize: Integer;
      ABold: Boolean): Integer;
    // As DrawText, but text holding emoji goes through Direct2D so it is drawn in colour
    procedure DrawRichText(const AText: string; const ARect: TRect; AColor: TAlphaColor;
      AFontSize: Integer; ABold: Boolean; AFlags: Cardinal);
    // Draws the SVG icon if there is one, otherwise the emoji, centred in ABox
    procedure DrawGlyph(const AIcon: TDaisyIconSource; const ABox: TRect; AColor: TAlphaColor);
    procedure DrawPolylines(AGraphics: TGPGraphics; const APaths: TDaisyIconPaths;
      const ABounds: TRectF; AColor: TAlphaColor; AStrokeWidth: Single);
    // Colour emoji through Direct2D (falls back to GDI when it is unavailable)
    procedure DrawEmoji(const AText: string; const ARect: TRect; AColor: TAlphaColor;
      AFontSize: Integer);
    // Draws the shared animation primitives scaled into ABounds
    procedure DrawPrims(AGraphics: TGPGraphics; const APrims: TDaisyPrims;
      const ABounds: TRectF; AColor: TAlphaColor);
    function MeasureTextWidth(const AText: string; AFontSize: Integer; ABold: Boolean): Integer;
    // Strokes SVG path data (24 x 24 viewBox) into ABox
    procedure DrawIconPath(const AData: string; const ABox: TRectF; AColor: TAlphaColor);
    // Draws coloured SVG layers (TDaisySVG.Layers) into ABox; AColor is used for currentColor
    procedure DrawSVGLayers(const ALayers: TDaisySVGLayers; const ABox: TRectF; AColor: TAlphaColor);
    // Badge pieces shared by TDaisyBadge and badge-carrying controls.
    // A non-empty AIconPath replaces AIcon.
    function BadgeWidth(const AText: string; ASize: TDaisySize; AIcon: TDaisyIconKind;
      const AIconPath: string = ''): Integer;
    procedure DrawBadgeShape(const ARect: TRect; const AColors: TDaisyColors; ARadius: Integer);
    procedure DrawBadgeContent(const ARect: TRect; const AText: string; AColor: TAlphaColor;
      ASize: TDaisySize; AIcon: TDaisyIconKind; AIconPos: TDaisyBadgeIconPosition;
      const AIconPath: string = '');
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Click; override;
    procedure SetJoinAppearance(ACorners: TDaisyCorners; ASelected: Boolean;
      const AClick: TNotifyEvent);
    property JoinCorners: TDaisyCorners read FJoinCorners;
    procedure Invalidate; override;
    // Re-colours the caption of every open form from the current theme
    class procedure ApplyTitleBars;
    class function TitleBarBackground(AForm: TCustomForm; const ATheme: TDaisyTheme): TAlphaColor; static;
    // Called at the end of ApplyTitleBars (the theme changed or ThemedTitleBar was switched), so
    // title bar controls can restyle themselves
    class procedure AddTitleBarListener(AListener: TNotifyEvent);
    class procedure RemoveTitleBarListener(AListener: TNotifyEvent);
    // Switches a form's BiDiMode (and optionally flips its children) with painting suspended, so the
    // Switches a form's BiDiMode BiDiMode (and optionally flips its children) with painting suspended, so the    // many child windows are not repainted one by one (which flickers); repaints once at the end.
    class procedure ApplyBiDiMode(AForm: TWinControl; AMode: TBiDiMode; AFlipChildren: Boolean = True);
    // When True, form title bars (Windows 11+) follow the current Daisy theme
    class property ThemedTitleBar: Boolean read FThemedTitleBar write SetThemedTitleBar;
    property Theme: TDaisyTheme read GetTheme;
    // The text colour this control resolves for itself (used by child labels)
    function ResolvedTextColor: TAlphaColor;
  published
    property ThemeKind: TDaisyThemeKind read FThemeKind write SetThemeKind default dtInherit;
    property Variant: TDaisyVariant read FVariant write SetVariant default dvDefault;
    property SizeKind: TDaisySize read FSize write SetSizeKind default dzMD;
    // -1 = use the value defined by the component / theme
    property ContentPadding: Integer read FContentPadding write SetContentPadding default -1;
    property CornerRadius: Integer read FCornerRadius write SetCornerRadius default -1;
    property ShadowSize: Integer read FShadowSize write SetShadowSize default -1;

    property Align;
    property Anchors;
    property BiDiMode;
    property Constraints;
    property Cursor;
    property Enabled;
    property Font;
    property Hint;
    // SVG markup (static or animated) shown in the tooltip, above the Hint text
    property HintSVG: TStrings read FHintSVG write SetHintSVG;
    // daisyUI tooltip-top / -bottom / -left / -right
    property HintPlacement: TDaisyHintPlacement read FHintPlacement write SetHintPlacement
      default dhpTop;
    // daisyUI tooltip-start / -center / -end
    property HintAlign: TDaisyHintAlign read FHintAlign write SetHintAlign default dhaCenter;
    // The tooltip colour: dvDefault is neutral, the others are tooltip-primary ... tooltip-error
    property HintVariant: TDaisyVariant read FHintVariant write SetHintVariant default dvDefault;
    // daisyUI tooltip-open: the tooltip stays visible while the control is
    property HintOpen: Boolean read FHintOpen write SetHintOpen default False;
    property ParentBiDiMode;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
  end;

function DaisyToColor(AColor: TAlphaColor): TColor;
procedure FillRoundRect(AGraphics: TGPGraphics; const ARect: TRectF; ARadius: Single;
  AColor: TAlphaColor; ACorners: TDaisyCorners = DaisyAllCorners);
procedure StrokeRoundRect(AGraphics: TGPGraphics; const ARect: TRectF; ARadius: Single;
  AColor: TAlphaColor; AWidth: Single; ADashed: Boolean;
  ACorners: TDaisyCorners = DaisyAllCorners);

implementation

uses
  Daisy.VCL.FormStyler;

type
  TTitleBarHook = class
    procedure ThemeChanged(Sender: TObject);
  end;

var
  GTitleBarHook: TTitleBarHook = nil;
  GTitleBarListeners: TArray<TNotifyEvent> = nil;

procedure TTitleBarHook.ThemeChanged(Sender: TObject);
begin
  TDaisyControl.ApplyTitleBars;
end;

class procedure TDaisyControl.AddTitleBarListener(AListener: TNotifyEvent);
begin
  GTitleBarListeners := GTitleBarListeners + [AListener];
end;

class procedure TDaisyControl.RemoveTitleBarListener(AListener: TNotifyEvent);
var
  I: Integer;
begin
  for I := High(GTitleBarListeners) downto 0 do
    if (TMethod(GTitleBarListeners[I]).Code = TMethod(AListener).Code) and
      (TMethod(GTitleBarListeners[I]).Data = TMethod(AListener).Data) then
      Delete(GTitleBarListeners, I, 1);
end;

class function TDaisyControl.TitleBarBackground(AForm: TCustomForm;
  const ATheme: TDaisyTheme): TAlphaColor;
var
  I: Integer;
  LStyler: TDaisyFormStyler;
begin
  Result := ATheme.Base100;
  if AForm = nil then Exit;
  for I := 0 to AForm.ComponentCount - 1 do
    if AForm.Components[I] is TDaisyFormStyler then
    begin
      LStyler := TDaisyFormStyler(AForm.Components[I]);
      if LStyler.StyleForm then
        Result := ATheme.Base200;
    end;
end;

class procedure TDaisyControl.ApplyTitleBars;
var
  I: Integer;
  LTheme: TDaisyTheme;
  LListeners: TArray<TNotifyEvent>;
begin
  LTheme := DaisyGetTheme(dtInherit);
  for I := 0 to Screen.FormCount - 1 do
    if Screen.Forms[I].HandleAllocated then
      DaisySetTitleBarColors(Screen.Forms[I].Handle, FThemedTitleBar, LTheme,
        TitleBarBackground(Screen.Forms[I], LTheme));
  LListeners := Copy(GTitleBarListeners);
  for I := 0 to High(LListeners) do
    LListeners[I](nil);
end;

class procedure TDaisyControl.SetThemedTitleBar(const Value: Boolean);
begin
  if FThemedTitleBar = Value then
    Exit;
  FThemedTitleBar := Value;
  if Value then
  begin
    if GTitleBarHook = nil then
      GTitleBarHook := TTitleBarHook.Create;
    DaisyThemes.AddListener(GTitleBarHook.ThemeChanged);
  end
  else if GTitleBarHook <> nil then
    DaisyRemoveThemeListener(GTitleBarHook.ThemeChanged);
  ApplyTitleBars;
end;

procedure TDaisyControl.CreateWnd;
var
  LForm: TCustomForm;
  LTheme: TDaisyTheme;
begin
  inherited CreateWnd;
  if FThemedTitleBar then
  begin
    LForm := GetParentForm(Self);
    if (LForm <> nil) and LForm.HandleAllocated then
    begin
      LTheme := DaisyGetTheme(dtInherit);
      DaisySetTitleBarColors(LForm.Handle, True, LTheme, TitleBarBackground(LForm, LTheme));
    end;
  end;
end;

function DaisyToColor(AColor: TAlphaColor): TColor;
var
  LRec: TAlphaColorRec;
begin
  LRec := TAlphaColorRec(AColor);
  Result := TColor(RGB(LRec.R, LRec.G, LRec.B)); // TAlphaColor does not fit TColor under range checks
end;

{ TDaisyControl }

constructor TDaisyControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csOpaque] + [csParentBackground, csNoDesignVisible]; // Visible=False hides at design time too
  DoubleBuffered := True;
  FThemeKind := dtInherit;
  FVariant := dvDefault;
  FStyle := dsSolid;
  FSurfaceBordered := True;
  FSize := dzMD;
  FContentPadding := -1;
  FCaptionAlignment := caCentreAligned;
  FCornerRadius := -1;
  FShadowSize := -1;
  FJoinCorners := DaisyAllCorners;
  FTrackedItem := -1;
  FHintSVG := TStringList.Create;
  TStringList(FHintSVG).OnChange := HintLookChanged;
  FHintPlacement := dhpTop;
  FHintAlign := dhaCenter;
  FHintVariant := dvDefault;
  FAuraSize := azMD;
  FAuraColor := Vcl.Graphics.clNone;
  FAuraBackColor := Vcl.Graphics.clNone;
  FAuraAnimated := True;
  Font.Name := 'Segoe UI';
  DaisyThemes.AddListener(GlobalThemeChanged);
end;

destructor TDaisyControl.Destroy;
begin
  DaisyRemoveThemeListener(GlobalThemeChanged);
  if FAuraTicking then
    DaisyAnimationClock.RemoveListener(AuraTick);
  FAuraRenderer.Free;
  if FOpenTimer <> nil then
    FOpenTimer.Enabled := False;
  HideOpenHint;
  FHintSVG.Free;
  FHintData.Free;
  inherited;
end;

procedure TDaisyControl.Loaded;
begin
  inherited;
  UpdateAuraTicking;
  UpdateOpenHint;
  Invalidate;
end;

function TDaisyControl.BaseSurface: TAlphaColor;
begin
  Result := DaisyBaseColor(Theme, FBaseBackground);
end;

procedure TDaisyControl.SetBaseBackground(const Value: TDaisyBackground);
begin
  if FBaseBackground <> Value then
  begin
    FBaseBackground := Value;

    SurfaceChanged;
  end;
end;

procedure TDaisyControl.SetSurfaceBordered(const Value: Boolean);
begin
  if FSurfaceBordered <> Value then
  begin
    FSurfaceBordered := Value;
    SurfaceChanged;
  end;
end;

procedure TDaisyControl.SurfaceChanged;
begin
  Invalidate;
end;

procedure TDaisyControl.SetHintSVG(const Value: TStrings);
begin
  FHintSVG.Assign(Value);
end;

procedure TDaisyControl.SetHintPlacement(const Value: TDaisyHintPlacement);
begin
  if FHintPlacement <> Value then
  begin
    FHintPlacement := Value;
    HintLookChanged(nil);
  end;
end;

procedure TDaisyControl.SetHintAlign(const Value: TDaisyHintAlign);
begin
  if FHintAlign <> Value then
  begin
    FHintAlign := Value;
    HintLookChanged(nil);
  end;
end;

procedure TDaisyControl.SetHintVariant(const Value: TDaisyVariant);
begin
  if FHintVariant <> Value then
  begin
    FHintVariant := Value;
    HintLookChanged(nil);
  end;
end;

procedure TDaisyControl.SetHintOpen(const Value: Boolean);
begin
  if FHintOpen <> Value then
  begin
    FHintOpen := Value;
    UpdateOpenHint;
  end;
end;

procedure TDaisyControl.HintLookChanged(Sender: TObject);
begin
  FOpenSignature := ''; // forces the open tooltip to be drawn again
  if FHintOpen and (FOpenTimer <> nil) and FOpenTimer.Enabled then
    SyncOpenHint(nil);
end;

procedure TDaisyControl.DescribeHint(var ATarget: TRect; var APlacement: TDaisyHintPlacement;
  var ACursorRect: TRect);
begin
  // The whole control, with the placement chosen by HintPlacement
end;

function TDaisyControl.BuildHintData(out ACursorRect: TRect): TDaisyHintData;
var
  LTarget: TRect;
  LPlacement: TDaisyHintPlacement;
begin
  if FHintData = nil then
    FHintData := TDaisyHintData.Create;
  Result := FHintData;
  LTarget := ClientRect;
  ACursorRect := ClientRect;
  LPlacement := FHintPlacement;
  DescribeHint(LTarget, LPlacement, ACursorRect);
  if Trim(FHintSVG.Text) = '' then
    Result.SVG := ''
  else
    Result.SVG := FHintSVG.Text;
  Result.ThemeKind := FThemeKind;
  Result.Variant := FHintVariant;
  Result.Placement := LPlacement;
  Result.Align := FHintAlign;
  Result.Target := LogicalToScreenRect(LTarget);
  Result.Scale := CurrentPPI / 96;
  Result.RTL := IsRTL;
  Result.RTLReading := IsRTLReading;
  Result.FontName := Font.Name;
end;

procedure TDaisyControl.CMHintShow(var Message: TCMHintShow);
var
  LData: TDaisyHintData;
  LCursor: TRect;
begin
  inherited; // an action may veto the hint
  if Message.Result <> 0 then
    Exit;
  with Message.HintInfo^ do
  begin
    if (HintStr = '') and (Trim(FHintSVG.Text) = '') then
      Exit;
    LData := BuildHintData(LCursor);
    HintWindowClass := TDaisyHintWindow;
    HintData := TCustomData(LData);
    CursorRect := LCursor;
    if HintStr = '' then
      HintStr := ' '; // the Application shows nothing for an empty hint, but an SVG alone is one
  end;
end;

procedure TDaisyControl.UpdateOpenHint;
begin
  if (csLoading in ComponentState) or (csDesigning in ComponentState) then
    Exit;
  if FHintOpen then
  begin
    if FOpenTimer = nil then
    begin
      FOpenTimer := TTimer.Create(Self);
      FOpenTimer.Interval := 100;
      FOpenTimer.OnTimer := SyncOpenHint;
    end;
    FOpenTimer.Enabled := True;
    SyncOpenHint(nil);
  end
  else
  begin
    if FOpenTimer <> nil then
      FOpenTimer.Enabled := False;
    HideOpenHint;
  end;
end;

procedure TDaisyControl.HideOpenHint;
begin
  if FOpenWindow <> nil then
    FOpenWindow.HidePinned;
  FOpenSignature := '';
end;

procedure TDaisyControl.SyncOpenHint(Sender: TObject);
var
  LData: TDaisyHintData;
  LCursor: TRect;
  LText, LSignature: string;
  LRoot: HWND;
begin
  LText := GetShortHint(Hint);
  if (csDestroying in ComponentState) or not FHintOpen or not HandleAllocated or
    not IsWindowVisible(Handle) or ((LText = '') and (Trim(FHintSVG.Text) = '')) then
  begin
    HideOpenHint;
    Exit;
  end;
  LRoot := GetAncestor(Handle, GA_ROOT);
  if (LRoot = 0) or IsIconic(LRoot) then
  begin
    HideOpenHint;
    Exit;
  end;
  LData := BuildHintData(LCursor);
  LSignature := Format('%s|%d,%d,%d,%d|%d|%d|%d|%d|%d|%d', [LText, LData.Target.Left,
    LData.Target.Top, LData.Target.Right, LData.Target.Bottom, Ord(LData.Variant),
    Ord(LData.Placement), Ord(LData.Align), Ord(LData.ThemeKind), Ord(LData.RTL),
    Round(LData.Scale * 100)]);
  if LSignature = FOpenSignature then
    Exit;
  if FOpenWindow = nil then
    FOpenWindow := TDaisyHintWindow.Create(Self);
  FOpenWindow.ShowPinned(LRoot, LText, LData);
  FOpenSignature := LSignature;
end;

procedure TDaisyControl.GlobalThemeChanged(Sender: TObject);
begin
  FOpenSignature := '';
  if FThemeKind = dtInherit then
    Invalidate;
end;

{ Properties }

procedure TDaisyControl.SetThemeKind(const Value: TDaisyThemeKind);
begin
  if FThemeKind <> Value then
  begin
    FThemeKind := Value;
    SurfaceChanged;
  end;
end;

procedure TDaisyControl.SetVariant(const Value: TDaisyVariant);
begin
  if FVariant <> Value then
  begin
    FVariant := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetStyle(const Value: TDaisyStyle);
begin
  if FStyle <> Value then
  begin
    FStyle := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.ReadLegacyStyle(Reader: TReader);
begin
  Reader.ReadIdent; // Style used to be published on every control; the value is ignored now
end;

procedure TDaisyControl.DefineProperties(Filer: TFiler);
begin
  inherited;
  // Lets forms saved before Style was limited to the controls that support it still load
  if GetPropInfo(ClassInfo, 'Style') = nil then
    Filer.DefineProperty('Style', ReadLegacyStyle, nil, False);
end;

procedure TDaisyControl.SetSizeKind(const Value: TDaisySize);
begin
  if FSize <> Value then
  begin
    FSize := Value;
    if not (csLoading in ComponentState) then
      SizeChanged;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetContentPadding(const Value: Integer);
begin
  if FContentPadding <> Value then
  begin
    FContentPadding := Max(-1, Value);
    Invalidate;
  end;
end;

procedure TDaisyControl.SetCornerRadius(const Value: Integer);
begin
  if FCornerRadius <> Value then
  begin
    FCornerRadius := Max(-1, Value);
    Invalidate;
  end;
end;

procedure TDaisyControl.SetShadowSize(const Value: Integer);
begin
  if FShadowSize <> Value then
  begin
    FShadowSize := Max(-1, Value);
    Invalidate;
  end;
end;

procedure TDaisyControl.SetHot(const Value: Boolean);
begin
  if FHot <> Value then
  begin
    FHot := Value;
    if IsInteractive then
      Invalidate;
  end;
end;

function TDaisyControl.TrackedItemAt(const APoint: TPoint): Integer;
begin
  Result := -1;
end;

procedure TDaisyControl.TrackedItemChanged;
begin
  Invalidate;
end;

procedure TDaisyControl.SetItemCursor(AHand: Boolean);
var
  LCursor: TCursor;
begin
  if AHand then
    LCursor := crHandPoint
  else
    LCursor := crDefault;
  if Cursor <> LCursor then
  begin
    Cursor := LCursor;
    if HandleAllocated and not (csDesigning in ComponentState) then
      Winapi.Windows.SetCursor(Screen.Cursors[Cursor]);
  end;
end;

procedure TDaisyControl.SetTrackedItem(const Value: Integer);
begin
  if FTrackedItem <> Value then
  begin
    FTrackedItem := Value;
    TrackedItemChanged;
  end;
end;

procedure TDaisyControl.DrawItemFocus(AGraphics: TGPGraphics; const ARect: TRectF;
  ARadius: Single);
var
  LRect: TRectF;
begin
  LRect := ARect;
  LRect.Inflate(ScaleValue(2), ScaleValue(2));
  StrokeRoundRect(AGraphics, LRect, ARadius + ScaleValue(2),
    DaisyWithAlpha(Theme.BaseContent, 0.6), ScaleValue(2), False);
end;

procedure TDaisyControl.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseMove(Shift, X, Y);
  if not (csDesigning in ComponentState) then
    SetTrackedItem(TrackedItemAt(Point(X, Y)));
end;

procedure TDaisyControl.SetPressed(const Value: Boolean);
begin
  if FPressed <> Value then
  begin
    FPressed := Value;
    if IsInteractive then
      Invalidate;
  end;
end;

function TDaisyControl.GetTheme: TDaisyTheme;
var
  LStyler: TComponent;
begin
  LStyler := nil;
  if (FThemeKind = dtInherit) and (csDesigning in ComponentState) then
    LStyler := DesignFormStyler;
  if LStyler <> nil then
    Result := DaisyGetTheme(TDaisyFormStyler(LStyler).Theme, TDaisyFormStyler(LStyler).Background)
  else
    Result := DaisyGetTheme(ResolvedThemeKind);
end;

function TDaisyControl.DesignFormStyler: TComponent;
var
  LForm: TCustomForm;
  LOwner: TComponent;
  I: Integer;
begin
  Result := nil;
  LForm := GetParentForm(Self);
  LOwner := Owner;
  while (LForm = nil) and (LOwner <> nil) do
  begin
    if LOwner is TCustomForm then
      LForm := TCustomForm(LOwner)
    else
      LOwner := LOwner.Owner;
  end;
  if LForm <> nil then
    for I := 0 to LForm.ComponentCount - 1 do
      if LForm.Components[I] is TDaisyFormStyler then
        Exit(TDaisyFormStyler(LForm.Components[I]));
end;

function TDaisyControl.ResolvedThemeKind: TDaisyThemeKind;
var
  LStyler: TComponent;
begin
  Result := FThemeKind;
  if Result <> dtInherit then
    Exit;
  if csDesigning in ComponentState then
  begin
    LStyler := DesignFormStyler;
    if LStyler <> nil then
      Result := TDaisyFormStyler(LStyler).Theme;
  end;
  if Result = dtInherit then
    Result := DaisyThemes.Current;
end;

{ Hooks }

function TDaisyControl.IsInteractive: Boolean;
begin
  Result := False;
end;

function TDaisyControl.DrawsFocusRing: Boolean;
begin
  Result := True;
end;

function TDaisyControl.DefaultCornerRadius: Integer;
begin
  Result := Theme.RadiusBox;
end;

function TDaisyControl.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

function TDaisyControl.DefaultContentPadding: Integer;
begin
  Result := DaisyCardPadding(FSize);
end;

function TDaisyControl.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := DaisyResolveColors(Theme, FVariant, FStyle, AState);
end;

procedure TDaisyControl.SizeChanged;
begin
end;

procedure TDaisyControl.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
begin
end;

{ State and metrics }

function TDaisyControl.GetState: TDaisyState;
begin
  if not Enabled then
    Exit(dstDisabled);
  if FJoinSelected then
    Exit(dstPressed);
  if not IsInteractive then
    Exit(dstNormal);
  if FPressed and FHot then
    Result := dstPressed
  else if FHot then
    Result := dstHover
  else
    Result := dstNormal;
end;

function TDaisyControl.ResolveColors: TDaisyColors;
begin
  Result := DefaultStyleColors(GetState);
end;

function TDaisyControl.ResolvedTextColor: TAlphaColor;
begin
  Result := ResolveColors.Text;
end;

function TDaisyControl.ScaleValue(AValue: Integer): Integer;
begin
  Result := MulDiv(AValue, CurrentPPI, 96);
end;

function TDaisyControl.ResolvedCornerRadius: Integer;
begin
  if FCornerRadius >= 0 then
    Result := FCornerRadius
  else
    Result := DefaultCornerRadius;
  Result := ScaleValue(Result);
end;

function TDaisyControl.ResolvedShadowSize: Integer;
begin
  if FShadowSize >= 0 then
    Result := FShadowSize
  else
    Result := DefaultShadowSize;
  Result := ScaleValue(Result);
end;

function TDaisyControl.ResolvedContentPadding: Integer;
begin
  if FContentPadding >= 0 then
    Result := FContentPadding
  else
    Result := DefaultContentPadding;
  Result := ScaleValue(Result);
end;

// The visible shape. The client area is reduced so the shadow is never clipped.
function TDaisyControl.BodyRect: TRect;
var
  LMargin, LOffset: Integer;
begin
  LMargin := ResolvedShadowSize;
  LOffset := LMargin div 2;
  Result := Rect(LMargin, LMargin - LOffset, Width - LMargin, Height - LMargin - LOffset); // no ClientWidth: it would create the window early
  if FAura <> akNone then
    InflateRect(Result, -AuraMargin, -AuraMargin); // the aura sits between the body and the edge of the control
end;

{ Aura }

function ColorToAlpha(AColor: TColor): TAlphaColor;
var
  LRef: Cardinal;
begin
  LRef := Cardinal(ColorToRGB(AColor));
  Result := TAlphaColor($FF000000 or ((LRef and $FF) shl 16) or (LRef and $FF00) or ((LRef shr 16) and $FF));
end;

function TDaisyControl.IsUserSized: Boolean;
begin
  Result := FSize = dzUserDefined;
end;

function TDaisyControl.AuraMargin: Integer;
begin
  Result := ScaleValue(DaisyAuraMargin(FAura, FAuraSize));
end;

procedure TDaisyControl.SetAura(const Value: TDaisyAuraKind);
var
  LGrow: Integer;
begin
  if FAura = Value then
    Exit;
  // Switching it on or off at design time makes room for it (or takes the room away) so the body keeps its size
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) and ((FAura = akNone) <> (Value = akNone)) then
  begin
    LGrow := ScaleValue(DaisyAuraMargin(akDefault, FAuraSize));
    if Value = akNone then
      LGrow := -LGrow;
    FAura := Value;
    SetBounds(Left - LGrow, Top - LGrow, Width + 2 * LGrow, Height + 2 * LGrow);
  end
  else
    FAura := Value;
  UpdateAuraTicking;
  SurfaceChanged;
end;

procedure TDaisyControl.SetAuraSize(const Value: TDaisyAuraSize);
begin
  if FAuraSize <> Value then
  begin
    FAuraSize := Value;
    SurfaceChanged;
  end;
end;

procedure TDaisyControl.SetAuraColor(const Value: TColor);
begin
  if FAuraColor <> Value then
  begin
    FAuraColor := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetAuraBackColor(const Value: TColor);
begin
  if FAuraBackColor <> Value then
  begin
    FAuraBackColor := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetAuraAnimated(const Value: Boolean);
begin
  if FAuraAnimated <> Value then
  begin
    FAuraAnimated := Value;
    UpdateAuraTicking;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetAuraDuration(const Value: Integer);
begin
  if (FAuraDuration <> Value) and (Value >= 0) then
  begin
    FAuraDuration := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.UpdateAuraTicking;
var
  LWanted: Boolean;
begin
  LWanted := (FAura <> akNone) and FAuraAnimated and not (csLoading in ComponentState);
  if LWanted = FAuraTicking then
    Exit;
  FAuraTicking := LWanted;
  if LWanted then
    DaisyAnimationClock.AddListener(AuraTick)
  else
    DaisyAnimationClock.RemoveListener(AuraTick);
end;

procedure TDaisyControl.AuraTick(Sender: TObject);
begin
  if HandleAllocated and Visible and IsWindowVisible(Handle) then
    Invalidate;
end;

procedure TDaisyControl.DrawAura(AGraphics: TGPGraphics);
var
  LBody: TRect;
  LColor, LBack: TAlphaColor;
  LBitmap: TGPBitmap;
  LTime: Double;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FAuraRenderer = nil then
    FAuraRenderer := TDaisyAuraRenderer.Create;
  if FAuraColor <> Vcl.Graphics.clNone then
    LColor := ColorToAlpha(FAuraColor)
  else
    LColor := DaisyLoadingTint(Theme, Variant);
  LBack := TAlphaColors.Null;
  if FAuraBackColor <> Vcl.Graphics.clNone then
    LBack := ColorToAlpha(FAuraBackColor);
  if FAuraAnimated then
    LTime := DaisyAnimationClock.Time
  else
    LTime := 0;
  LBody := BodyRect;
  FAuraRenderer.Render(Width, Height, RectF(LBody.Left, LBody.Top, LBody.Right, LBody.Bottom),
    ResolvedCornerRadius, ScaleValue(DaisyAuraPad(FAuraSize)), ScaleValue(CAuraGlowExtent),
    CurrentPPI / 96, FAura, LColor, LBack, LTime, FAuraDuration / 1000);
  LBitmap := TGPBitmap.Create(Width, Height, Width * 4, PixelFormat32bppPARGB, FAuraRenderer.Bits);
  try
    AGraphics.DrawImage(LBitmap, 0, 0, Width, Height);
  finally
    LBitmap.Free;
  end;
end;

function TDaisyControl.ContentRect: TRect;
var
  LPadding: Integer;
begin
  LPadding := ResolvedContentPadding;
  Result := BodyRect;
  InflateRect(Result, -LPadding, -LPadding);
end;

{ Drawing helpers }

function TDaisyControl.IsRTL: Boolean;
begin
  Result := BiDiMode = bdRightToLeft; // not UseRightToLeftAlignment: that is False on non Middle East systems
end;

function TDaisyControl.IsRTLReading: Boolean;
begin
  Result := BiDiMode <> bdLeftToRight;
end;

function TDaisyControl.MirrorX(AX: Integer): Integer;
begin
  if IsRTL then
    Result := Width - AX
  else
    Result := AX;
end;

function TDaisyControl.MirrorRect(const ARect: TRect): TRect;
begin
  if IsRTL then
    Result := Rect(Width - ARect.Right, ARect.Top, Width - ARect.Left, ARect.Bottom)
  else
    Result := ARect;
end;

function TDaisyControl.MirrorPoint(const APoint: TPoint): TPoint;
begin
  Result := APoint;
  if IsRTL then
    Result.X := Width - 1 - APoint.X;
end;

function TDaisyControl.LogicalToScreen(const APoint: TPoint): TPoint;
begin
  Result := ClientToScreen(MirrorPoint(APoint));
end;

function TDaisyControl.ScreenToLogical(const APoint: TPoint): TPoint;
begin
  Result := MirrorPoint(ScreenToClient(APoint));
end;

function TDaisyControl.LogicalToScreenRect(const ARect: TRect): TRect;
begin
  Result := MirrorRect(ARect);
  Result.TopLeft := ClientToScreen(Result.TopLeft);
  Result.BottomRight := ClientToScreen(Result.BottomRight);
end;

function TDaisyControl.BeginGlyphFlip(AGraphics: TGPGraphics; const ABox: TRectF;
  out AState: GraphicsContainer): Boolean;
var
  LCenter: Single;
begin
  Result := IsRTL and not FFlipGlyphs;
  AState := 0;
  if not Result then
    Exit;
  LCenter := (ABox.Left + ABox.Right) / 2;
  AState := AGraphics.BeginContainer;
  AGraphics.SetSmoothingMode(SmoothingModeAntiAlias); // a new container resets quality settings to defaults
  AGraphics.SetPixelOffsetMode(PixelOffsetModeHalf);
  AGraphics.TranslateTransform(LCenter, 0);
  AGraphics.ScaleTransform(-1, 1);
  AGraphics.TranslateTransform(-LCenter, 0);
end;

function TDaisyControl.NewGraphics: TGPGraphics;
begin
  Result := TGPGraphics.Create(Canvas.Handle);
  Result.SetSmoothingMode(SmoothingModeAntiAlias);
  Result.SetPixelOffsetMode(PixelOffsetModeHalf); // keeps 1px strokes on whole pixels instead of straddling two rows
  if IsRTL then
  begin
    Result.TranslateTransform(Width, 0); // x' = Width - x
    Result.ScaleTransform(-1, 1);
  end;
end;

function CreateRoundRectPath(const ARect: TRectF; ARadius: Single;
  ACorners: TDaisyCorners = DaisyAllCorners): TGPGraphicsPath;
var
  LRadius, LDiameter: Single;
begin
  Result := TGPGraphicsPath.Create;
  LRadius := Min(ARadius, Min(ARect.Width, ARect.Height) / 2);
  if LRadius <= 0.5 then
  begin
    Result.AddRectangle(MakeRect(ARect.Left, ARect.Top, ARect.Width, ARect.Height));
    Exit;
  end;
  LDiameter := LRadius * 2;
  if dcTopLeft in ACorners then
    Result.AddArc(ARect.Left, ARect.Top, LDiameter, LDiameter, 180, 90)
  else
    Result.AddLine(ARect.Left, ARect.Top, ARect.Left, ARect.Top);
  if dcTopRight in ACorners then
    Result.AddArc(ARect.Right - LDiameter, ARect.Top, LDiameter, LDiameter, 270, 90)
  else
    Result.AddLine(ARect.Right, ARect.Top, ARect.Right, ARect.Top);
  if dcBottomRight in ACorners then
    Result.AddArc(ARect.Right - LDiameter, ARect.Bottom - LDiameter, LDiameter, LDiameter, 0, 90)
  else
    Result.AddLine(ARect.Right, ARect.Bottom, ARect.Right, ARect.Bottom);
  if dcBottomLeft in ACorners then
    Result.AddArc(ARect.Left, ARect.Bottom - LDiameter, LDiameter, LDiameter, 90, 90)
  else
    Result.AddLine(ARect.Left, ARect.Bottom, ARect.Left, ARect.Bottom);
  Result.CloseFigure;
end;

procedure FillRoundRect(AGraphics: TGPGraphics; const ARect: TRectF; ARadius: Single;
  AColor: TAlphaColor; ACorners: TDaisyCorners);
var
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
begin
  LPath := CreateRoundRectPath(ARect, ARadius, ACorners);
  LBrush := TGPSolidBrush.Create(AColor);
  try
    AGraphics.FillPath(LBrush, LPath);
  finally
    LBrush.Free;
    LPath.Free;
  end;
end;

procedure StrokeRoundRect(AGraphics: TGPGraphics; const ARect: TRectF; ARadius: Single;
  AColor: TAlphaColor; AWidth: Single; ADashed: Boolean; ACorners: TDaisyCorners);
var
  LPath: TGPGraphicsPath;
  LPen: TGPPen;
  LRect: TRectF;
begin
  LRect := ARect;
  LRect.Inflate(-AWidth / 2, -AWidth / 2); // strokes are centred on the path
  LPath := CreateRoundRectPath(LRect, Max(0, ARadius - AWidth / 2), ACorners);
  LPen := TGPPen.Create(AColor, AWidth);
  try
    if ADashed then
      LPen.SetDashStyle(DashStyleDash);
    AGraphics.DrawPath(LPen, LPath);
  finally
    LPen.Free;
    LPath.Free;
  end;
end;

procedure TDaisyControl.Paint;
var
  LGraphics: TGPGraphics;
  LColors: TDaisyColors;
  LBody: TRectF;
  LRadius, LShadow, LOffset, I: Integer;
  LLayer: TRectF;
  LBorder: Single;
  LPaintBorder: TAlphaColor;
  LDashed: Boolean;
begin
  LColors := ResolveColors;
  LRadius := ResolvedCornerRadius;
  LShadow := ResolvedShadowSize;
  LOffset := LShadow div 2;
  LBody := RectF(BodyRect.Left, BodyRect.Top, BodyRect.Right, BodyRect.Bottom);
  LBorder := ScaleValue(Theme.BorderWidth);
  LPaintBorder := LColors.Border;
  LDashed := LColors.Dashed;
  if FShowFocus and Focused and DrawsFocusRing then
  begin
    LPaintBorder := LColors.Text;
    if TAlphaColorRec(LPaintBorder).A = 0 then
      LPaintBorder := Theme.BaseContent;
    LBorder := Max(LBorder, ScaleValue(2));
    LDashed := False;
  end;

  LGraphics := NewGraphics;
  try
    if FAura <> akNone then
      DrawAura(LGraphics);
    // Soft shadow: stacked translucent rounded rects growing outwards
    if (LShadow > 0) and (TAlphaColorRec(LColors.Background).A = 255) then
      for I := LShadow downto 1 do
      begin
        LLayer := LBody;
        LLayer.Offset(0, LOffset);
        LLayer.Inflate(I, I);
        FillRoundRect(LGraphics, LLayer, LRadius + I,
          TAlphaColor(MakeColor(Max(1, Round(46 / LShadow)), 0, 0, 0)));
      end;

    if TAlphaColorRec(LColors.Background).A > 0 then
      FillRoundRect(LGraphics, LBody, LRadius, LColors.Background, FJoinCorners);
    if (TAlphaColorRec(LPaintBorder).A > 0) and (LBorder > 0) then
      StrokeRoundRect(LGraphics, LBody, LRadius, LPaintBorder, LBorder, LDashed, FJoinCorners);
  finally
    LGraphics.Free; // flushes the GDI+ batch before any GDI text is drawn
  end;

  DrawContent(LColors, ContentRect);
end;

procedure TDaisyControl.SetJoinAppearance(ACorners: TDaisyCorners; ASelected: Boolean;
  const AClick: TNotifyEvent);
begin
  FJoinClick := AClick;
  if (FJoinCorners <> ACorners) or (FJoinSelected <> ASelected) then
  begin
    FJoinCorners := ACorners;
    FJoinSelected := ASelected;
    Invalidate;
  end;
end;

procedure TDaisyControl.Click;
begin
  if Assigned(FJoinClick) then
    FJoinClick(Self);
  inherited;
end;

procedure TDaisyControl.SetWordWrap(const Value: Boolean);
begin
  if FWordWrap <> Value then
  begin
    FWordWrap := Value;
    Invalidate;
  end;
end;

procedure TDaisyControl.SetCaptionAlignment(const Value: TDaisyCaptionAlignment);
begin
  if FCaptionAlignment <> Value then
  begin
    FCaptionAlignment := Value;
    Invalidate;
  end;
end;

function TDaisyControl.CaptionGroupLeft(const ARect: TRect; AWidth: Integer): Integer;
begin
  Result := ARect.Left;
  case FCaptionAlignment of
    caCentreAligned: Inc(Result, Max(0, (ARect.Width - AWidth) div 2));
    caRightAligned: Inc(Result, Max(0, ARect.Width - AWidth));
  end;
end;

function TDaisyControl.CaptionTextWidth(const AText: string; AAvailableWidth: Integer): Integer;
begin
  if AText = '' then
    Exit(0);
  if FWordWrap then
    Result := Max(0, AAvailableWidth)
  else
    Result := Min(MeasureTextWidth(AText, DaisyFontSize(SizeKind), False),
      Max(0, AAvailableWidth));
end;

procedure TDaisyControl.DrawCaptionText(const AText: string; const ARect: TRect;
  AColor: TAlphaColor);
const
  Alignments: array[TDaisyCaptionAlignment] of Cardinal = (DT_LEFT, DT_CENTER, DT_RIGHT);
var
  LRect: TRect;
  LFlags: Cardinal;
  LHeight: Integer;
begin
  if (AText = '') or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LRect := ARect;
  LFlags := Alignments[FCaptionAlignment] or DT_END_ELLIPSIS;
  if FWordWrap then
  begin
    LFlags := LFlags or DT_WORDBREAK;
    LHeight := MeasureTextHeight(AText, LRect.Width, DaisyFontSize(SizeKind), False);
    if LHeight < LRect.Height then
    begin
      Inc(LRect.Top, (LRect.Height - LHeight) div 2);
      LRect.Bottom := LRect.Top + LHeight;
    end;
  end
  else
    LFlags := LFlags or DT_SINGLELINE or DT_VCENTER;
  DrawRichText(AText, LRect, AColor, DaisyFontSize(SizeKind), False, LFlags);
end;

procedure TDaisyControl.DrawText(const AText: string; const ARect: TRect; AColor: TAlphaColor;
  AFontSize: Integer; ABold: Boolean; AFlags: Cardinal);
var
  LRect: TRect;
  LColor: TAlphaColor;
  LRec: TAlphaColorRec;
begin
  if AText = '' then
    Exit;
  LColor := AColor;
  if TAlphaColorRec(LColor).A < 255 then // GDI text has no alpha: flatten on the page colour
    LColor := DaisyMix(Theme.Base100, LColor or $FF000000, TAlphaColorRec(LColor).A / 255);
  LRec := TAlphaColorRec(LColor);

  Canvas.Font.Assign(Font);
  Canvas.Font.Height := -ScaleValue(AFontSize);
  Canvas.Font.Color := TColor(RGB(LRec.R, LRec.G, LRec.B));
  if ABold then
    Canvas.Font.Style := Canvas.Font.Style + [fsBold]
  else
    Canvas.Font.Style := Canvas.Font.Style - [fsBold];
  Canvas.Brush.Style := bsClear;

  LRect := MirrorRect(ARect);
  if IsRTL and (AFlags and DT_CENTER = 0) then
    AFlags := AFlags xor DT_RIGHT; // DT_LEFT is 0, so toggling DT_RIGHT swaps the alignment
  if IsRTLReading then
    AFlags := AFlags or DT_RTLREADING;
  SetBkMode(Canvas.Handle, Winapi.Windows.TRANSPARENT);
  Winapi.Windows.DrawText(Canvas.Handle, PChar(AText), Length(AText), LRect,
    AFlags or DT_NOPREFIX);
end;

function TDaisyControl.MeasureTextHeight(const AText: string; AWidth, AFontSize: Integer;
  ABold: Boolean): Integer;
var
  LRect: TRect;
  LBitmap: TBitmap;
begin
  LBitmap := TBitmap.Create; // no window handle needed, so this also works while loading
  try
    LBitmap.Canvas.Font.Assign(Font);
    LBitmap.Canvas.Font.Height := -ScaleValue(AFontSize);
    if ABold then
      LBitmap.Canvas.Font.Style := LBitmap.Canvas.Font.Style + [fsBold]
    else
      LBitmap.Canvas.Font.Style := LBitmap.Canvas.Font.Style - [fsBold];
    LRect := Rect(0, 0, Max(1, AWidth), 0);
    Winapi.Windows.DrawText(LBitmap.Canvas.Handle, PChar(AText), Length(AText), LRect,
      DT_CALCRECT or DT_WORDBREAK or DT_NOPREFIX);
    Result := LRect.Bottom;
  finally
    LBitmap.Free;
  end;
end;

procedure TDaisyControl.DrawRichText(const AText: string; const ARect: TRect;
  AColor: TAlphaColor; AFontSize: Integer; ABold: Boolean; AFlags: Cardinal);
var
  LD2D: TDirect2DCanvas;
  LRect: TRect;
  LText: string;
  LFormats: TTextFormat;
  LColor: TAlphaColor;
begin
  if AText = '' then
    Exit;
  if (not DaisyHasEmoji(AText)) or (not TDirect2DCanvas.Supported) then
  begin
    DrawText(AText, ARect, AColor, AFontSize, ABold, AFlags);
    Exit;
  end;
  LColor := AColor;
  if TAlphaColorRec(LColor).A < 255 then
    LColor := DaisyMix(Theme.Base100, LColor or $FF000000, TAlphaColorRec(LColor).A / 255);
  LFormats := [];
  if AFlags and DT_CENTER <> 0 then
    Include(LFormats, tfCenter)
  else if (AFlags and DT_RIGHT <> 0) <> IsRTL then
    Include(LFormats, tfRight);
  if IsRTLReading then
    Include(LFormats, tfRtlReading);
  if AFlags and DT_VCENTER <> 0 then
    Include(LFormats, tfVerticalCenter)
  else if AFlags and DT_BOTTOM <> 0 then
    Include(LFormats, tfBottom);
  if AFlags and DT_SINGLELINE <> 0 then
    Include(LFormats, tfSingleLine)
  else if AFlags and DT_WORDBREAK <> 0 then
    Include(LFormats, tfWordBreak);
  LRect := MirrorRect(ARect);
  LText := AText;
  LD2D := TDirect2DCanvas.Create(Canvas, ClientRect);
  try
    LD2D.BeginDraw;
    try
      LD2D.Font.Name := Font.Name;
      LD2D.Font.Height := -ScaleValue(AFontSize);
      if ABold then
        LD2D.Font.Style := [fsBold]
      else
        LD2D.Font.Style := [];
      LD2D.Font.Color := DaisyToColor(LColor);
      LD2D.Brush.Style := bsClear;
      LD2D.TextRect(LRect, LText, LFormats);
    finally
      LD2D.EndDraw;
    end;
  finally
    LD2D.Free;
  end;
end;

procedure TDaisyControl.DrawGlyph(const AIcon: TDaisyIconSource; const ABox: TRect;
  AColor: TAlphaColor);
begin
  if (AIcon = nil) or AIcon.IsEmpty then
    Exit;
  if AIcon.IconPath <> '' then
    DrawIconPath(AIcon.IconPath, TRectF.Create(ABox), AColor)
  else
    // 80% of the box makes the emoji ink about as large as an SVG icon in the same box
    DrawEmoji(AIcon.Emoji, ABox, AColor, Round(ABox.Height * 80 / Max(1, ScaleValue(100))));
end;

procedure TDaisyControl.DrawPolylines(AGraphics: TGPGraphics; const APaths: TDaisyIconPaths;
  const ABounds: TRectF; AColor: TAlphaColor; AStrokeWidth: Single);
var
  LPen: TGPPen;
  LPath: TDaisyPolyline;
  LFrom, LTo: TGPPointF;
  LScale: Single;
  LFlipped: Boolean;
  LState: GraphicsContainer;
  I: Integer;
begin
  LScale := ABounds.Width / 24; // icon geometry lives in a 24 x 24 box
  LFlipped := BeginGlyphFlip(AGraphics, ABounds, LState);
  LPen := TGPPen.Create(AColor, AStrokeWidth * LScale);
  try
    LPen.SetLineCap(LineCapRound, LineCapRound, DashCapRound);
    LPen.SetLineJoin(LineJoinRound);
    for LPath in APaths do
      for I := 1 to High(LPath) do
      begin
        LFrom := MakePoint(ABounds.Left + LPath[I - 1].X * LScale, ABounds.Top + LPath[I - 1].Y * LScale);
        LTo := MakePoint(ABounds.Left + LPath[I].X * LScale, ABounds.Top + LPath[I].Y * LScale);
        AGraphics.DrawLine(LPen, LFrom, LTo); // round caps make the joins round
      end;
  finally
    LPen.Free;
    if LFlipped then
      AGraphics.EndContainer(LState);
  end;
end;

{ Badge helpers }

procedure TDaisyControl.DrawIconPath(const AData: string; const ABox: TRectF; AColor: TAlphaColor);
var
  LGraphics: TGPGraphics;
  LPaths: TDaisyIconPaths;
  LFilled: Boolean;
  LPath: TGPGraphicsPath;
  LBrush: TGPSolidBrush;
  LPoints: array of TGPPointF;
  LScale: Single;
  LFlipped: Boolean;
  LState: GraphicsContainer;
  I, J: Integer;
begin
  LPaths := TDaisySVG.ToPaths(AData, LFilled);
  if Length(LPaths) = 0 then
    Exit;
  LGraphics := NewGraphics;
  try
    if not LFilled then
      DrawPolylines(LGraphics, LPaths, ABox, AColor, 2)
    else
    begin
      LScale := ABox.Width / 24;
      LFlipped := BeginGlyphFlip(LGraphics, ABox, LState);
      LPath := TGPGraphicsPath.Create(FillModeWinding);
      LBrush := TGPSolidBrush.Create(AColor);
      try
        for I := 0 to High(LPaths) do
        begin
          SetLength(LPoints, Length(LPaths[I]));
          for J := 0 to High(LPaths[I]) do
            LPoints[J] := MakePoint(ABox.Left + LPaths[I][J].X * LScale,
              ABox.Top + LPaths[I][J].Y * LScale);
          LPath.StartFigure;
          LPath.AddPolygon(PGPPointF(@LPoints[0]), Length(LPoints));
        end;
        LGraphics.FillPath(LBrush, LPath);
      finally
        LBrush.Free;
        LPath.Free;
        if LFlipped then
          LGraphics.EndContainer(LState);
      end;
    end;
  finally
    LGraphics.Free; // flush before any GDI text
  end;
end;

procedure TDaisyControl.DrawSVGLayers(const ALayers: TDaisySVGLayers; const ABox: TRectF;
  AColor: TAlphaColor);
var
  LGraphics: TGPGraphics;
  LFlipped: Boolean;
  LState: GraphicsContainer;
begin
  if (Length(ALayers) = 0) or (ABox.Width <= 0) then
    Exit;
  LGraphics := NewGraphics;
  LFlipped := BeginGlyphFlip(LGraphics, ABox, LState);
  try
    DaisyDrawSVGLayers(LGraphics, ALayers, ABox, AColor);
  finally
    if LFlipped then
      LGraphics.EndContainer(LState);
    LGraphics.Free; // flush before any GDI text
  end;
end;

function TDaisyControl.MeasureTextWidth(const AText: string; AFontSize: Integer;
  ABold: Boolean): Integer;
var
  LBitmap: TBitmap;
begin
  if AText = '' then
    Exit(0);
  LBitmap := TBitmap.Create; // measuring needs no window handle, so it works at design time too
  try
    LBitmap.Canvas.Font.Assign(Font);
    LBitmap.Canvas.Font.Height := -ScaleValue(AFontSize);
    if ABold then
      LBitmap.Canvas.Font.Style := LBitmap.Canvas.Font.Style + [fsBold]
    else
      LBitmap.Canvas.Font.Style := LBitmap.Canvas.Font.Style - [fsBold];
    Result := LBitmap.Canvas.TextWidth(AText);
  finally
    LBitmap.Free;
  end;
end;

function TDaisyControl.BadgeWidth(const AText: string; ASize: TDaisySize;
  AIcon: TDaisyIconKind; const AIconPath: string): Integer;
var
  LFont, LIconW, LTextW: Integer;
begin
  LFont := DaisyBadgeFontSize(ASize);
  LTextW := MeasureTextWidth(AText, LFont, False);
  LIconW := 0;
  if (AIconPath <> '') or not (AIcon in [diAuto, diNone]) then
    LIconW := ScaleValue(LFont - 2);
  Result := ScaleValue(DaisyBadgeHeight(ASize)) + LIconW + LTextW;
  if (LIconW > 0) and (LTextW > 0) then
    Inc(Result, ScaleValue(LFont div 2));
end;

procedure TDaisyControl.DrawBadgeShape(const ARect: TRect; const AColors: TDaisyColors;
  ARadius: Integer);
var
  LGraphics: TGPGraphics;
  LRect: TRectF;
  LBorder: Single;
begin
  LBorder := ScaleValue(Theme.BorderWidth);
  LRect := RectF(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  LGraphics := NewGraphics;
  try
    if TAlphaColorRec(AColors.Background).A > 0 then
      FillRoundRect(LGraphics, LRect, ARadius, AColors.Background);
    if (TAlphaColorRec(AColors.Border).A > 0) and (LBorder > 0) then
      StrokeRoundRect(LGraphics, LRect, ARadius, AColors.Border, LBorder, AColors.Dashed);
  finally
    LGraphics.Free;
  end;
end;

procedure TDaisyControl.DrawBadgeContent(const ARect: TRect; const AText: string;
  AColor: TAlphaColor; ASize: TDaisySize; AIcon: TDaisyIconKind;
  AIconPos: TDaisyBadgeIconPosition; const AIconPath: string);
var
  LFont, LIconSize, LGap, LTextW, LTotal, LX, LIconX, LTextX: Integer;
  LHasIcon: Boolean;
  LGraphics: TGPGraphics;
  LIconTop: Single;
begin
  LFont := DaisyBadgeFontSize(ASize);
  LHasIcon := (AIconPath <> '') or not (AIcon in [diAuto, diNone]);
  LIconSize := 0;
  LGap := 0;
  if LHasIcon then
    LIconSize := ScaleValue(LFont - 2);
  LTextW := MeasureTextWidth(AText, LFont, False);
  if LHasIcon and (LTextW > 0) then
    LGap := ScaleValue(LFont div 2);

  LTotal := LIconSize + LGap + LTextW;
  LX := ARect.Left + ((ARect.Right - ARect.Left) - LTotal) div 2;
  if (AIconPos = bipLeft) or not LHasIcon then
  begin
    LIconX := LX;
    LTextX := LX + LIconSize + LGap;
  end
  else
  begin
    LTextX := LX;
    LIconX := LX + LTextW + LGap;
  end;

  if LHasIcon then
  begin
    LIconTop := ARect.Top + ((ARect.Bottom - ARect.Top) - LIconSize) / 2;
    if AIconPath <> '' then
      DrawIconPath(AIconPath, RectF(LIconX, LIconTop, LIconX + LIconSize, LIconTop + LIconSize),
        AColor)
    else
    begin
      LGraphics := NewGraphics;
      try
        DrawPolylines(LGraphics, DaisyIconPaths(AIcon),
          RectF(LIconX, LIconTop, LIconX + LIconSize, LIconTop + LIconSize), AColor, 2);
      finally
        LGraphics.Free; // flush before the GDI text below
      end;
    end;
  end;
  DrawText(AText, Rect(LTextX, ARect.Top, LTextX + LTextW + 2, ARect.Bottom), AColor, LFont, False,
    DT_LEFT or DT_VCENTER or DT_SINGLELINE);
end;

{ Events / messages }

procedure TDaisyControl.DrawEmoji(const AText: string; const ARect: TRect; AColor: TAlphaColor;
  AFontSize: Integer);
const
  CEmojiFont = 'Segoe UI Emoji';
var
  LD2D: TDirect2DCanvas;
  LRect: TRect;
  LText: string;
  LColor: TAlphaColor;
begin
  if AText = '' then
    Exit;
  LColor := AColor;
  if TAlphaColorRec(LColor).A < 255 then
    LColor := DaisyMix(Theme.Base100, LColor or $FF000000, TAlphaColorRec(LColor).A / 255);

  if not TDirect2DCanvas.Supported then
  begin
    Canvas.Font.Name := CEmojiFont;
    DrawText(AText, ARect, LColor, AFontSize, False,
      DT_CENTER or DT_VCENTER or DT_SINGLELINE);
    Exit;
  end;

  LRect := MirrorRect(ARect);
  LText := AText;
  LD2D := TDirect2DCanvas.Create(Canvas, ClientRect);
  try
    LD2D.BeginDraw;
    try
      LD2D.Font.Name := CEmojiFont;
      LD2D.Font.Height := -ScaleValue(AFontSize);
      LD2D.Font.Color := DaisyToColor(LColor);
      LD2D.Brush.Style := bsClear;
      LD2D.TextRect(LRect, LText, [tfCenter, tfVerticalCenter, tfSingleLine]);
    finally
      LD2D.EndDraw;
    end;
  finally
    LD2D.Free;
  end;
end;

procedure TDaisyControl.DrawPrims(AGraphics: TGPGraphics; const APrims: TDaisyPrims;
  const ABounds: TRectF; AColor: TAlphaColor);
var
  LPrim: TDaisyPrim;
  LScale, LX, LY, LW, LH: Single;
  LPen: TGPPen;
  LBrush: TGPSolidBrush;
  LColor: TAlphaColor;
begin
  LScale := ABounds.Width / 24; // primitives live in a 24 x 24 box
  for LPrim in APrims do
  begin
    LX := ABounds.Left + LPrim.Bounds.Left * LScale;
    LY := ABounds.Top + LPrim.Bounds.Top * LScale;
    LW := LPrim.Bounds.Width * LScale;
    LH := LPrim.Bounds.Height * LScale;
    LColor := DaisyWithAlpha(AColor, LPrim.Alpha);
    case LPrim.Kind of
      pkArc, pkEllipseStroke:
        begin
          LPen := TGPPen.Create(LColor, LPrim.StrokeWidth * LScale);
          try
            LPen.SetLineCap(LineCapRound, LineCapRound, DashCapRound);
            if LPrim.Kind = pkArc then
              AGraphics.DrawArc(LPen, LX, LY, LW, LH, LPrim.StartAngle, LPrim.SweepAngle)
            else
              AGraphics.DrawEllipse(LPen, LX, LY, LW, LH);
          finally
            LPen.Free;
          end;
        end;
      pkEllipseFill:
        begin
          LBrush := TGPSolidBrush.Create(LColor);
          try
            AGraphics.FillEllipse(LBrush, LX, LY, LW, LH);
          finally
            LBrush.Free;
          end;
        end;
      pkRoundRectFill:
        FillRoundRect(AGraphics, RectF(LX, LY, LX + LW, LY + LH), LW / 2, LColor);
    end;
  end;
end;

{ Events / messages }

procedure TDaisyControl.Resize;
begin
  inherited;
  Invalidate;
end;

procedure TDaisyControl.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Button = mbLeft then
  begin
    FShowFocus := False;
    SetPressed(True);
  end;
end;

procedure TDaisyControl.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if Button = mbLeft then
    SetPressed(False);
end;

// Repaint without erasing on screen: the double buffer already paints the parent
// background into memory, so a screen erase only causes flicker (at design time too).
procedure TDaisyControl.Invalidate;
begin
  if HandleAllocated and Visible then
    InvalidateRect(Handle, nil, False)
  else
    inherited Invalidate;
end;

// Parent surface is painted into our background so rounded corners are transparent.
procedure TDaisyControl.WMEraseBkgnd(var Message: TWMEraseBkgnd);
var
  LSaved: Integer;
  LOrigin: TPoint;
begin
  if Parent <> nil then
  begin
    LSaved := SaveDC(Message.DC);
    try
      GetViewportOrgEx(Message.DC, LOrigin);
      SetViewportOrgEx(Message.DC, LOrigin.X - Left, LOrigin.Y - Top, nil);
      IntersectClipRect(Message.DC, 0, 0, Parent.ClientWidth, Parent.ClientHeight);
      Parent.Perform(WM_ERASEBKGND, WPARAM(Message.DC), 0);
      if (Parent is TCustomControl) and not (csDestroying in Parent.ComponentState) then
        Parent.Perform(WM_PRINTCLIENT, WPARAM(Message.DC), PRF_CLIENT);
    finally
      RestoreDC(Message.DC, LSaved);
    end;
  end
  else
    FillRect(Message.DC, ClientRect, Brush.Handle);
  Message.Result := 1;
end;

procedure TDaisyControl.WMSetFocus(var Message: TWMSetFocus);
begin
  inherited;
  // Only show the focus ring when focus arrived via Tab, not a click or the initial form focus
  FShowFocus := GetKeyState(VK_TAB) < 0;
  Invalidate;
end;

// The VCL turns a fast second click into WM_LBUTTONDBLCLK, which raises OnDblClick but
// never OnClick, so rapid clicks were silently lost. Treat it as a normal click as well.
procedure TDaisyControl.WMLButtonDblClk(var Message: TWMLButtonDblClk);
begin
  inherited;
  if csClickEvents in ControlStyle then
    ControlState := ControlState + [csClicked];
end;

procedure TDaisyControl.WMKillFocus(var Message: TWMKillFocus);
begin
  inherited;
  FShowFocus := False;
  Invalidate;
end;

procedure TDaisyControl.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  SetHot(True);
end;

procedure TDaisyControl.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  SetHot(False);
  SetTrackedItem(-1);
end;

procedure TDaisyControl.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TDaisyControl.CMTextChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TDaisyControl.CMBiDiModeChanged(var Message: TMessage);
begin
  inherited; // TWinControl also propagates CM_PARENTBIDIMODECHANGED to the children
  Invalidate; // the direction does not change a control's size, so SizeChanged must not run
end;

class procedure TDaisyControl.ApplyBiDiMode(AForm: TWinControl; AMode: TBiDiMode; AFlipChildren: Boolean);
begin
  if AForm.BiDiMode = AMode then
    Exit;
  if not AForm.HandleAllocated then
  begin
    AForm.BiDiMode := AMode;
    if AFlipChildren then
      AForm.FlipChildren(True);
    Exit;
  end;
  LockWindowUpdate(AForm.Handle);
  try
    AForm.BiDiMode := AMode;
    if AFlipChildren then
      AForm.FlipChildren(True);
  finally
    LockWindowUpdate(0);
  end;
  RedrawWindow(AForm.Handle, nil, 0, RDW_INVALIDATE or RDW_ERASE or RDW_ALLCHILDREN or RDW_UPDATENOW);
end;

// Painting is mirrored in NewGraphics, so mouse coordinates are mirrored back for hit testing.
procedure TDaisyControl.WndProc(var Message: TMessage);
begin
  if IsRTL and (Message.Msg >= WM_MOUSEFIRST) and (Message.Msg <= WM_MBUTTONDBLCLK)
    and (Message.Msg <> WM_MOUSEWHEEL) then
    TWMMouse(Message).XPos := Width - 1 - TWMMouse(Message).XPos;
  inherited WndProc(Message);
end;

end.
