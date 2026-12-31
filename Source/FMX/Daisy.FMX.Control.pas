unit Daisy.FMX.Control;

{
  TDaisyControl - base class for all DaisyUI FMX components.

  Owns everything the components have in common: theme resolution, variant /
  style / size, spacing, corner radius, shadow, hover / pressed / focus state
  and the drawing helpers. Descendants only describe their own content by
  overriding DrawContent (and a few Default* hooks).
  Mirrors Daisy.VCL.Control so both frameworks share one public API.
}

interface

// TCommonCustomForm.FlipChildren exists from Delphi 12 (CompilerVersion 36.0); Delphi 11 gets
// an equivalent routine. Define DAISY_FMX_OWN_FLIP to force the routine on any version.
{$IF (CompilerVersion >= 36.0) AND NOT DEFINED(DAISY_FMX_OWN_FLIP)}
  {$DEFINE DAISY_FMX_NATIVE_FLIP}
{$IFEND}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math, System.Math.Vectors,
  System.TypInfo,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.TextLayout, Daisy.Theme, Daisy.SVG, Daisy.Animation, Daisy.Widgets,
  Daisy.Tooltips, Daisy.FMX.Hint, Daisy.Containers, Daisy.Aura;

type
{$IF CompilerVersion >= 36.0}
  // Delphi 12+ declares the interface in FMX.Types, so use the native one
  IDaisyContentObserver = IContentObserver;
{$ELSE}
  // Delphi 11 has no FMX.Types.IContentObserver; same GUID, so FMX finds it by GUID if it ever looks
  IDaisyContentObserver = interface
    ['{F75361BC-73E2-4DC1-9BA0-C5FC711E34D2}']
    procedure Changed(const AChild: TFmxObject);
  end;
{$IFEND}

  TDaisyControl = class(TControl)
  strict private
    FThemeKind: TDaisyThemeKind;
    FVariant: TDaisyVariant;
    FStyle: TDaisyStyle;
    FBaseBackground: TDaisyBackground;
    FSurfaceBordered: Boolean;
    FSizeKind: TDaisySize;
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
    FBiDiMode: TBiDiMode;
    FParentBiDiMode: Boolean;
    FFlipGlyphs: Boolean;
    FUprightDepth: Integer;
    FTrackedItem: Integer;
    FHintSVG: TStrings;
    FHintPlacement: TDaisyHintPlacement;
    FHintAlign: TDaisyHintAlign;
    FHintVariant: TDaisyVariant;
    FHintOpen: Boolean;
    FHintData: TDaisyHintData;
    FHintTimer: TTimer;
    FHintCursor: TRectF;
    FOpenTimer: TTimer;
    FOpenBubble: TDaisyHintBubble;
    FOpenSignature: string;
    FAura: TDaisyAuraKind;
    FAuraSize: TDaisyAuraSize;
    FAuraColor: TAlphaColor;
    FAuraBackColor: TAlphaColor;
    FAuraAnimated: Boolean;
    FAuraDuration: Integer;
    FAuraRenderer: TDaisyAuraRenderer;
    FAuraBitmap: TBitmap;
    FAuraTicking: Boolean;
    procedure SetAura(const Value: TDaisyAuraKind);
    procedure SetAuraSize(const Value: TDaisyAuraSize);
    procedure SetAuraColor(const Value: TAlphaColor);
    procedure SetAuraBackColor(const Value: TAlphaColor);
    procedure SetAuraAnimated(const Value: Boolean);
    procedure SetAuraDuration(const Value: Integer);
    procedure AuraTick(Sender: TObject);
    procedure UpdateAuraTicking;
    procedure DrawAura;
    procedure SetHintSVG(const Value: TStrings);
    procedure SetHintPlacement(const Value: TDaisyHintPlacement);
    procedure SetHintAlign(const Value: TDaisyHintAlign);
    procedure SetHintVariant(const Value: TDaisyVariant);
    procedure SetHintOpen(const Value: Boolean);
    procedure HintLookChanged(Sender: TObject);
    function BuildHintData(out ACursorRect: TRectF): TDaisyHintData;
    function HoverHintText(out AText: string): Boolean;
    procedure ArmHint;
    procedure CancelHint;
    procedure HintTimerFired(Sender: TObject);
    procedure SyncOpenHint(Sender: TObject);
    procedure UpdateOpenHint;
    procedure HideOpenHint;
    procedure SetTrackedItem(const Value: Integer);
    function GetBiDiMode: TBiDiMode;
    procedure SetBiDiMode(const Value: TBiDiMode);
    procedure SetParentBiDiMode(const Value: Boolean);
    function IsBiDiModeStored: Boolean;
    procedure BiDiModeChanged;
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
    procedure SetPressed(const Value: Boolean);
    function GetTheme: TDaisyTheme;
    procedure GlobalThemeChanged(Sender: TObject);
    class var FThemedTitleBar: Boolean;
    class procedure SetThemedTitleBar(const Value: Boolean); static;
  protected
    procedure Paint; override;
    procedure Loaded; override;
    procedure DefineProperties(Filer: TFiler); override;
    procedure EnabledChanged; override;
    procedure DoMouseEnter; override;
    procedure DoMouseLeave; override;
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Single); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Single); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;

    { Tooltips: the standard Hint / ShowHint, drawn as a daisyUI tooltip (see TDaisyHintBubble).
      The native Windows hint is turned off for Daisy controls. }
    function HasHint: Boolean; override;
    // Describes what the tooltip points at: ATarget (default: the whole control) and its
    // APlacement, in the control's own coordinates. The tooltip goes away once the mouse leaves
    // ACursorRect (default: the whole control). Override for controls made of several items.
    procedure DescribeHint(var ATarget: TRectF; var APlacement: TDaisyHintPlacement;
      var ACursorRect: TRectF); virtual;
    // The tooltip changed (another item under the mouse, another text): wait for it again
    procedure RestartHint;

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
    // Null = the variant colour (the text colour for the default variant)
    property AuraColor: TAlphaColor read FAuraColor write SetAuraColor default TAlphaColors.Null;
    // Null = no colour behind the light (aura-bg-*)
    property AuraBackColor: TAlphaColor read FAuraBackColor write SetAuraBackColor default TAlphaColors.Null;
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
    function RenderCorners(ACorners: TDaisyCorners): TCorners;
    procedure FillRound(const ARect: TRectF; ARadius: Single; AColor: TAlphaColor;
      ACorners: TDaisyCorners = DaisyAllCorners);
    procedure StrokeRound(const ARect: TRectF; ARadius: Single; AColor: TAlphaColor;
      AWidth: Single; ADashed: Boolean; ACorners: TDaisyCorners = DaisyAllCorners);
    function DefaultCornerRadius: Integer; virtual;
    function DefaultShadowSize: Integer; virtual;
    // The theme colour picked by Background; fields, boxes and switches paint their surface with it
    function BaseSurface: TAlphaColor;
    function DefaultContentPadding: Integer; virtual;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; virtual;
    procedure SizeChanged; virtual;
    procedure SurfaceChanged; virtual;

    { Right-to-left support: components lay out in left-to-right coordinates and
      the canvas and mouse are mirrored when RTL }
    function IsRTL: Boolean;        // layout and alignment are mirrored
    function IsRTLReading: Boolean; // text reads right to left
    function MirrorMatrix: TMatrix;
    // Mirrors the canvas; call first in a Paint override that does not call inherited
    procedure ApplyRTLMatrix;
    // Draws upright (not mirrored) inside ABox while the canvas is mirrored
    function BeginUpright(var ABox: TRectF; AGlyph: Boolean = False): Boolean;
    procedure EndUpright(AActive: Boolean);
    function MirrorX(AX: Single): Single;
    // Mouse coordinates are physical; hit testing works in the logical (unmirrored) layout
    function MirrorPoint(const APoint: TPointF): TPointF;
    function LocalToAbsoluteRect(const ARect: TRectF): TRectF;
    procedure ParentChanged; override;
    // Directional glyphs (arrows, chevrons) stay mirrored when this is True
    property FlipGlyphs: Boolean read FFlipGlyphs write FFlipGlyphs;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRectF); virtual;

    { State and metrics }
    function ResolvedThemeKind: TDaisyThemeKind;
    function DesignFormStyler: TComponent;
    function GetState: TDaisyState; virtual;
    function ResolveColors: TDaisyColors;
    function ResolvedCornerRadius: Single;
    function ResolvedShadowSize: Integer;
    function ResolvedContentPadding: Single;
    function BodyRect: TRectF;
    function ContentRect: TRectF;
    property Hot: Boolean read FHot;
    property Pressed: Boolean read FPressed write SetPressed;

    { Item tracking for components made of several clickable items (the navigation components).
      Descendants return the item under a point (left-to-right layout coordinates, -1 for none)
      from TrackedItemAt; the base keeps TrackedItem on the item under the mouse. }
    function TrackedItemAt(const APoint: TPointF): Integer; virtual;
    procedure TrackedItemChanged; virtual;
    property TrackedItem: Integer read FTrackedItem;
    // Hand cursor while the mouse is over a clickable item, the default cursor otherwise
    procedure SetItemCursor(AHand: Boolean);
    // The keyboard focus outline drawn around one item
    procedure DrawItemFocus(const ARect: TRectF; ARadius: Single);

    { Drawing helpers }
    function CaptionGroupLeft(const ARect: TRectF; AWidth: Single): Single;
    function CaptionTextWidth(const AText: string; AAvailableWidth: Single): Single;
    procedure DrawCaptionText(const AText: string; const ARect: TRectF; AColor: TAlphaColor);
    procedure DrawText(const AText: string; const ARect: TRectF; AColor: TAlphaColor;
      AFontSize: Integer; ABold: Boolean; AHorzAlign, AVertAlign: TTextAlign;
      AWordWrap: Boolean);
    function MeasureTextHeight(const AText: string; AWidth: Single; AFontSize: Integer;
      ABold: Boolean): Single;
    procedure DrawPolylines(const APaths: TDaisyIconPaths; const ABounds: TRectF;
      AColor: TAlphaColor; AStrokeWidth: Single);
    // Text in the platform colour-emoji font
    procedure DrawEmoji(const AText: string; const ARect: TRectF; AColor: TAlphaColor;
      AFontSize: Integer);
    // Draws the SVG icon if there is one, otherwise the emoji, centred in ABox
    procedure DrawGlyph(const AIcon: TDaisyIconSource; const ABox: TRectF; AColor: TAlphaColor);
    // Draws the shared animation primitives scaled into ABounds
    procedure DrawPrims(const APrims: TDaisyPrims; const ABounds: TRectF; AColor: TAlphaColor);
    function MeasureTextWidth(const AText: string; AFontSize: Integer; ABold: Boolean): Single;
    // Strokes SVG path data (24 x 24 viewBox) into ABox
    procedure DrawIconPath(const AData: string; const ABox: TRectF; AColor: TAlphaColor);
    // Draws coloured SVG layers (TDaisySVG.Layers) into ABox; AColor is used for currentColor
    procedure DrawSVGLayers(const ALayers: TDaisySVGLayers; const ABox: TRectF; AColor: TAlphaColor);
    // Badge pieces shared by TDaisyFmxBadge and badge-carrying controls.
    // A non-empty AIconPath replaces AIcon.
    function BadgeWidth(const AText: string; ASize: TDaisySize; AIcon: TDaisyIconKind;
      const AIconPath: string = ''): Single;
    procedure DrawBadgeShape(const ARect: TRectF; const AColors: TDaisyColors; ARadius: Single);
    procedure DrawBadgeContent(const ARect: TRectF; const AText: string; AColor: TAlphaColor;
      ASize: TDaisySize; AIcon: TDaisyIconKind; AIconPos: TDaisyBadgeIconPosition;
      const AIconPath: string = '');
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Click; override;
    procedure SetJoinAppearance(ACorners: TDaisyCorners; ASelected: Boolean;
      const AClick: TNotifyEvent);
    property JoinCorners: TDaisyCorners read FJoinCorners;
    function AbsoluteToLocal(const APoint: TPointF): TPointF; override;
    function LocalToAbsolute(const APoint: TPointF): TPointF; override;
    // Re-colours the caption of every visible form from the current theme (Windows only)
    class procedure ApplyTitleBars;
    class function TitleBarBackground(AForm: TCommonCustomForm; const ATheme: TDaisyTheme): TAlphaColor; static;
    // Called at the end of ApplyTitleBars (the theme changed or ThemedTitleBar was switched), so
    // title bar controls can restyle themselves
    class procedure AddTitleBarListener(AListener: TNotifyEvent);
    class procedure RemoveTitleBarListener(AListener: TNotifyEvent);
    // Sets the form's BiDiMode (and optionally flips its child controls) and refreshes every Daisy control
    class procedure ApplyBiDiMode(AForm: TCommonCustomForm; AMode: TBiDiMode;
      AFlipChildren: Boolean = True);
    // When True, form title bars (Windows 11+) follow the current Daisy theme
    class property ThemedTitleBar: Boolean read FThemedTitleBar write SetThemedTitleBar;
    property Theme: TDaisyTheme read GetTheme;
    // The text colour this control resolves for itself (used by child labels)
    function ResolvedTextColor: TAlphaColor;
  published
    property ThemeKind: TDaisyThemeKind read FThemeKind write SetThemeKind default dtInherit;
    property Variant: TDaisyVariant read FVariant write SetVariant default dvDefault;
    property SizeKind: TDaisySize read FSizeKind write SetSizeKind default dzMD;
    // -1 = use the value defined by the component / theme
    property ContentPadding: Integer read FContentPadding write SetContentPadding default -1;
    property CornerRadius: Integer read FCornerRadius write SetCornerRadius default -1;
    property ShadowSize: Integer read FShadowSize write SetShadowSize default -1;
    // Right-to-left: mirrors the layout and drawing; children inherit when ParentBiDiMode
    property BiDiMode: TBiDiMode read GetBiDiMode write SetBiDiMode stored IsBiDiModeStored;
    property ParentBiDiMode: Boolean read FParentBiDiMode write SetParentBiDiMode default True;

    property Align;
    property Anchors;
    // Needed on a container that holds a TDaisyFmxDrawer so the sliding drawer is not drawn outside it
    property ClipChildren;
    property Cursor;
    property Enabled;
    property Height;
    property Hint;
    // SVG markup (static or animated) shown in the tooltip, above the Hint text
    property HintSVG: TStrings read FHintSVG write SetHintSVG;
    // The side of the control the tooltip sits on (tooltip-top / -bottom / -left / -right)
    property HintPlacement: TDaisyHintPlacement read FHintPlacement write SetHintPlacement
      default dhpTop;
    // Where along that side it lines up (tooltip-start / -center / -end)
    property HintAlign: TDaisyHintAlign read FHintAlign write SetHintAlign default dhaCenter;
    // The tooltip colour (dvDefault = neutral)
    property HintVariant: TDaisyVariant read FHintVariant write SetHintVariant default dvDefault;
    // The tooltip stays visible while the control is (tooltip-open); ignores ShowHint
    property HintOpen: Boolean read FHintOpen write SetHintOpen default False;
    property HitTest default True;
    property Margins;
    property Opacity;
    property Position;
    property Size;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible default True;
    property Width;
    property OnClick;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
  end;

implementation

uses
{$IFDEF MSWINDOWS}
  FMX.Platform.Win,
{$ENDIF}
  FMX.Utils, Daisy.FMX.FormStyler;

const
  // The mouse rests this long before a tooltip shows, much shorter right after another one
  CHintDelay = 500;
  CHintReshowDelay = 50;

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

class function TDaisyControl.TitleBarBackground(AForm: TCommonCustomForm;
  const ATheme: TDaisyTheme): TAlphaColor;
var
  I: Integer;
  LStyler: TDaisyFmxFormStyler;
begin
  Result := ATheme.Base100;
  if AForm = nil then Exit;
  for I := 0 to AForm.ComponentCount - 1 do
    if AForm.Components[I] is TDaisyFmxFormStyler then
    begin
      LStyler := TDaisyFmxFormStyler(AForm.Components[I]);
      if LStyler.StyleForm then
        Result := ATheme.Base200;
    end;
end;

class procedure TDaisyControl.ApplyTitleBars;
var
  I: Integer;
  LListeners: TArray<TNotifyEvent>;
{$IFDEF MSWINDOWS}
  LTheme: TDaisyTheme;
  LForm: TCommonCustomForm;
{$ENDIF}
begin
{$IFDEF MSWINDOWS}
  LTheme := DaisyGetTheme(dtInherit);
  for I := 0 to Screen.FormCount - 1 do
  begin
    LForm := Screen.Forms[I];
    if LForm.Visible then
      DaisySetTitleBarColors(NativeUInt(FormToHWND(LForm)), FThemedTitleBar, LTheme,
        TitleBarBackground(LForm, LTheme));
  end;
{$ENDIF}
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

{ TDaisyControl }

constructor TDaisyControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FThemeKind := dtInherit;
  FVariant := dvDefault;
  FStyle := dsSolid;
  FSurfaceBordered := True;
  FSizeKind := dzMD;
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
  FAuraAnimated := True;
  FBiDiMode := bdLeftToRight;
  FParentBiDiMode := True;
  AutoCapture := True; // keeps the pressed state correct when the mouse leaves
  DaisyThemes.AddListener(GlobalThemeChanged);
end;

destructor TDaisyControl.Destroy;
begin
  DaisyRemoveThemeListener(GlobalThemeChanged);
  if FAuraTicking then
    DaisyAnimationClock.RemoveListener(AuraTick);
  FAuraRenderer.Free;
  FAuraBitmap.Free;
  if FHintTimer <> nil then
    FHintTimer.Enabled := False;
  if FOpenTimer <> nil then
    FOpenTimer.Enabled := False;
  TDaisyHintBubble.HideHover(Self);
  if FOpenBubble <> nil then
  begin
    FOpenBubble.RemoveFreeNotification(Self);
    FreeAndNil(FOpenBubble);
  end;
  FHintSVG.Free;
  FHintData.Free;
  inherited;
end;

procedure TDaisyControl.Loaded;
begin
  inherited;
  if FThemedTitleBar then
    TThread.ForceQueue(nil, ApplyTitleBars); // the form window exists only after it is shown
  UpdateAuraTicking;
  UpdateOpenHint;
  Repaint;
end;

procedure TDaisyControl.GlobalThemeChanged(Sender: TObject);
begin
  FOpenSignature := ''; // forces the open tooltip to be drawn again
  if FThemeKind = dtInherit then
    Repaint;
end;

procedure TDaisyControl.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (AComponent <> nil) and (AComponent = FOpenBubble) then
    FOpenBubble := nil;
end;

{ Tooltips }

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
  Repaint;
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
  FOpenSignature := '';
  if FHintOpen and (FOpenTimer <> nil) and FOpenTimer.Enabled then
    SyncOpenHint(nil);
end;

procedure TDaisyControl.DescribeHint(var ATarget: TRectF; var APlacement: TDaisyHintPlacement;
  var ACursorRect: TRectF);
begin
  // The whole control, with the placement chosen by HintPlacement
end;

function TDaisyControl.HasHint: Boolean;
begin
  inherited HasHint; // keeps the hint text of an action current
  Result := False;
end;

function TDaisyControl.BuildHintData(out ACursorRect: TRectF): TDaisyHintData;
var
  LTarget: TRectF;
  LPlacement: TDaisyHintPlacement;
begin
  if FHintData = nil then
    FHintData := TDaisyHintData.Create;
  Result := FHintData;
  LTarget := LocalRect;
  ACursorRect := LocalRect;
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
  Result.Target := LocalToAbsoluteRect(LTarget);
  Result.RTL := IsRTL;
  Result.RTLReading := IsRTLReading;
end;

// The text of the tooltip the mouse waits for; an SVG alone is a tooltip as well
function TDaisyControl.HoverHintText(out AText: string): Boolean;
begin
  AText := '';
  Result := False;
  if (csDesigning in ComponentState) or FHintOpen or not Application.ShowHint then
    Exit;
  HasHint;
  if not CanShowHint then
    Exit;
  AText := Trim(GetShortHint(GetHintString));
  Result := (AText <> '') or (Trim(FHintSVG.Text) <> '');
end;

procedure TDaisyControl.CancelHint;
begin
  if FHintTimer <> nil then
    FHintTimer.Enabled := False;
  TDaisyHintBubble.HideHover(Self);
end;

procedure TDaisyControl.ArmHint;
var
  LText: string;
begin
  CancelHint;
  if not HoverHintText(LText) then
    Exit;
  if FHintTimer = nil then
  begin
    FHintTimer := TTimer.Create(Self);
    FHintTimer.Enabled := False;
    FHintTimer.OnTimer := HintTimerFired;
  end;
  if TDaisyHintBubble.RecentlyHidden then
    FHintTimer.Interval := CHintReshowDelay
  else
    FHintTimer.Interval := CHintDelay;
  FHintTimer.Enabled := True;
end;

procedure TDaisyControl.RestartHint;
begin
  if FHot then
    ArmHint
  else
    CancelHint;
end;

procedure TDaisyControl.HintTimerFired(Sender: TObject);
var
  LText: string;
begin
  FHintTimer.Enabled := False;
  if not (FHot and ParentedVisible and HoverHintText(LText)) then
    Exit;
  TDaisyHintBubble.ShowHover(Self, LText, BuildHintData(FHintCursor));
end;

procedure TDaisyControl.UpdateOpenHint;
begin
  if (csLoading in ComponentState) or (csDesigning in ComponentState) then
    Exit;
  if FHintOpen then
  begin
    CancelHint;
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
  if FOpenBubble <> nil then
    FOpenBubble.Dismiss;
  FOpenSignature := '';
end;

procedure TDaisyControl.SyncOpenHint(Sender: TObject);
var
  LData: TDaisyHintData;
  LCursor: TRectF;
  LText, LSignature: string;
  LForm: TCommonCustomForm;
begin
  LText := GetShortHint(Hint);
  LForm := DaisyHintForm(Self);
  if (csDestroying in ComponentState) or not FHintOpen or (LForm = nil) or not ParentedVisible or
    not LForm.Visible or (LForm.WindowState = TWindowState.wsMinimized) or
    ((LText = '') and (Trim(FHintSVG.Text) = '')) then
  begin
    HideOpenHint;
    Exit;
  end;
  LData := BuildHintData(LCursor);
  LSignature := Format('%s|%.1f,%.1f,%.1f,%.1f|%d|%d|%d|%d|%d', [LText, LData.Target.Left,
    LData.Target.Top, LData.Target.Right, LData.Target.Bottom, Ord(LData.Variant),
    Ord(LData.Placement), Ord(LData.Align), Ord(LData.ThemeKind), Ord(LData.RTL)]);
  if (LSignature = FOpenSignature) and (FOpenBubble <> nil) and FOpenBubble.Showing then
    Exit;
  if FOpenBubble = nil then
  begin
    FOpenBubble := TDaisyHintBubble.Create(LForm);
    FOpenBubble.FreeNotification(Self);
  end;
  FOpenBubble.ShowPinned(Self, LText, LData);
  FOpenSignature := LSignature;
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
    Repaint;
  end;
end;

procedure TDaisyControl.SetStyle(const Value: TDaisyStyle);
begin
  if FStyle <> Value then
  begin
    FStyle := Value;
    Repaint;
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
  if FSizeKind <> Value then
  begin
    FSizeKind := Value;
    if not (csLoading in ComponentState) then
      SizeChanged;
    Repaint;
  end;
end;

procedure TDaisyControl.SetContentPadding(const Value: Integer);
begin
  if FContentPadding <> Value then
  begin
    FContentPadding := Max(-1, Value);
    Repaint;
  end;
end;

procedure TDaisyControl.SetCornerRadius(const Value: Integer);
begin
  if FCornerRadius <> Value then
  begin
    FCornerRadius := Max(-1, Value);
    Repaint;
  end;
end;

procedure TDaisyControl.SetShadowSize(const Value: Integer);
begin
  if FShadowSize <> Value then
  begin
    FShadowSize := Max(-1, Value);
    Repaint;
  end;
end;

procedure TDaisyControl.SetPressed(const Value: Boolean);
begin
  if FPressed <> Value then
  begin
    FPressed := Value;
    if IsInteractive then
      Repaint;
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
    Result := DaisyGetTheme(TDaisyFmxFormStyler(LStyler).Theme, TDaisyFmxFormStyler(LStyler).Background)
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
  LForm := nil;
  if (Root <> nil) and (Root.GetObject is TCustomForm) then
    LForm := TCustomForm(Root.GetObject);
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
      if LForm.Components[I] is TDaisyFmxFormStyler then
        Exit(TDaisyFmxFormStyler(LForm.Components[I]));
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
      Result := TDaisyFmxFormStyler(LStyler).Theme;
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

function TDaisyControl.RenderCorners(ACorners: TDaisyCorners): TCorners;
begin
  Result := [];
  if dcTopLeft in ACorners then Include(Result, TCorner.TopLeft);
  if dcTopRight in ACorners then Include(Result, TCorner.TopRight);
  if dcBottomLeft in ACorners then Include(Result, TCorner.BottomLeft);
  if dcBottomRight in ACorners then Include(Result, TCorner.BottomRight);
end;

procedure TDaisyControl.SetJoinAppearance(ACorners: TDaisyCorners; ASelected: Boolean;
  const AClick: TNotifyEvent);
begin
  FJoinClick := AClick;
  if (FJoinCorners <> ACorners) or (FJoinSelected <> ASelected) then
  begin
    FJoinCorners := ACorners;
    FJoinSelected := ASelected;
    Repaint;
  end;
end;

procedure TDaisyControl.Click;
begin
  if Assigned(FJoinClick) then
    FJoinClick(Self);
  inherited;
end;

procedure TDaisyControl.FillRound(const ARect: TRectF; ARadius: Single; AColor: TAlphaColor;
  ACorners: TDaisyCorners);
begin
  if TAlphaColorRec(AColor).A = 0 then
    Exit;
  Canvas.Fill.Kind := TBrushKind.Solid;
  Canvas.Fill.Color := AColor;
  Canvas.FillRect(ARect, ARadius, ARadius, RenderCorners(ACorners), AbsoluteOpacity);
end;

procedure TDaisyControl.StrokeRound(const ARect: TRectF; ARadius: Single; AColor: TAlphaColor;
  AWidth: Single; ADashed: Boolean; ACorners: TDaisyCorners);
var
  LRect: TRectF;
begin
  if (TAlphaColorRec(AColor).A = 0) or (AWidth <= 0) then
    Exit;
  LRect := ARect;
  LRect.Inflate(-AWidth / 2, -AWidth / 2);
  Canvas.Stroke.Kind := TBrushKind.Solid;
  Canvas.Stroke.Color := AColor;
  Canvas.Stroke.Thickness := AWidth;
  if ADashed then
    Canvas.Stroke.Dash := TStrokeDash.Dash
  else
    Canvas.Stroke.Dash := TStrokeDash.Solid;
  Canvas.DrawRect(LRect, Max(0, ARadius - AWidth / 2), Max(0, ARadius - AWidth / 2),
    RenderCorners(ACorners), AbsoluteOpacity);
  Canvas.Stroke.Dash := TStrokeDash.Solid;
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
  Result := DaisyCardPadding(FSizeKind);
end;

function TDaisyControl.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := DaisyResolveColors(Theme, FVariant, FStyle, AState);
end;

procedure TDaisyControl.SizeChanged;
begin
end;

procedure TDaisyControl.DrawContent(const AColors: TDaisyColors; const ARect: TRectF);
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

function TDaisyControl.ResolvedTextColor: TAlphaColor;
begin
  Result := ResolveColors.Text;
end;

function TDaisyControl.ResolveColors: TDaisyColors;
begin
  Result := DefaultStyleColors(GetState);
end;

function TDaisyControl.ResolvedCornerRadius: Single;
begin
  if FCornerRadius >= 0 then
    Result := FCornerRadius
  else
    Result := DefaultCornerRadius;
  Result := Min(Result, Min(Width, Height) / 2);
end;

function TDaisyControl.ResolvedShadowSize: Integer;
begin
  if FShadowSize >= 0 then
    Result := FShadowSize
  else
    Result := DefaultShadowSize;
end;

function TDaisyControl.ResolvedContentPadding: Single;
begin
  if FContentPadding >= 0 then
    Result := FContentPadding
  else
    Result := DefaultContentPadding;
end;

// The visible shape. The control area is reduced so the shadow is never clipped.
function TDaisyControl.BodyRect: TRectF;
var
  LMargin, LOffset: Integer;
begin
  LMargin := ResolvedShadowSize;
  LOffset := LMargin div 2;
  Result := RectF(LMargin, LMargin - LOffset, Width - LMargin, Height - LMargin - LOffset);
  if FAura <> akNone then
    Result.Inflate(-AuraMargin, -AuraMargin); // the aura sits between the body and the edge of the control
end;

{ Aura }

function TDaisyControl.IsUserSized: Boolean;
begin
  Result := FSizeKind = dzUserDefined;
end;

function TDaisyControl.AuraMargin: Integer;
begin
  Result := DaisyAuraMargin(FAura, FAuraSize);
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
    LGrow := DaisyAuraMargin(akDefault, FAuraSize);
    if Value = akNone then
      LGrow := -LGrow;
    FAura := Value;
    SetBounds(Position.X - LGrow, Position.Y - LGrow, Width + 2 * LGrow, Height + 2 * LGrow);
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

procedure TDaisyControl.SetAuraColor(const Value: TAlphaColor);
begin
  if FAuraColor <> Value then
  begin
    FAuraColor := Value;
    Repaint;
  end;
end;

procedure TDaisyControl.SetAuraBackColor(const Value: TAlphaColor);
begin
  if FAuraBackColor <> Value then
  begin
    FAuraBackColor := Value;
    Repaint;
  end;
end;

procedure TDaisyControl.SetAuraAnimated(const Value: Boolean);
begin
  if FAuraAnimated <> Value then
  begin
    FAuraAnimated := Value;
    UpdateAuraTicking;
    Repaint;
  end;
end;

procedure TDaisyControl.SetAuraDuration(const Value: Integer);
begin
  if (FAuraDuration <> Value) and (Value >= 0) then
  begin
    FAuraDuration := Value;
    Repaint;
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
  if Visible and (Scene <> nil) then
    Repaint;
end;

procedure TDaisyControl.DrawAura;
var
  LScale: Single;
  LWidth, LHeight, LRow: Integer;
  LBody: TRectF;
  LColor: TAlphaColor;
  LTime: Double;
  LData: TBitmapData;
  LBits: PByte;
begin
  LScale := Canvas.Scale;
  LWidth := Ceil(Width * LScale);
  LHeight := Ceil(Height * LScale);
  if (LWidth <= 0) or (LHeight <= 0) then
    Exit;
  if FAuraRenderer = nil then
  begin
    FAuraRenderer := TDaisyAuraRenderer.Create;
    FAuraBitmap := TBitmap.Create;
  end;
  if FAuraColor <> TAlphaColors.Null then
    LColor := FAuraColor
  else
    LColor := DaisyLoadingTint(Theme, Variant);
  if FAuraAnimated then
    LTime := DaisyAnimationClock.Time
  else
    LTime := 0;
  LBody := BodyRect;
  FAuraRenderer.Render(LWidth, LHeight, RectF(LBody.Left * LScale, LBody.Top * LScale,
    LBody.Right * LScale, LBody.Bottom * LScale), ResolvedCornerRadius * LScale,
    DaisyAuraPad(FAuraSize) * LScale, CAuraGlowExtent * LScale, LScale, FAura, LColor, FAuraBackColor,
    LTime, FAuraDuration / 1000);
  if (FAuraBitmap.Width <> LWidth) or (FAuraBitmap.Height <> LHeight) then
    FAuraBitmap.SetSize(LWidth, LHeight);
  if FAuraBitmap.Map(TMapAccess.Write, LData) then
    try
      LBits := FAuraRenderer.Bits;
      for LRow := 0 to LHeight - 1 do
        System.Move(LBits[LRow * LWidth * 4], PByte(LData.Data)[LRow * LData.Pitch], LWidth * 4);
    finally
      FAuraBitmap.Unmap(LData);
    end;
  Canvas.DrawBitmap(FAuraBitmap, RectF(0, 0, LWidth, LHeight), RectF(0, 0, Width, Height), AbsoluteOpacity, True);
end;

function TDaisyControl.ContentRect: TRectF;
var
  LPadding: Single;
begin
  LPadding := ResolvedContentPadding;
  Result := BodyRect;
  Result.Inflate(-LPadding, -LPadding);
end;

{ Right-to-left }

function TDaisyControl.GetBiDiMode: TBiDiMode;
var
  LParent: TFmxObject;
begin
  if not FParentBiDiMode then
    Exit(FBiDiMode);
  LParent := Parent;
  while (LParent <> nil) and not (LParent is TDaisyControl) do
    LParent := LParent.Parent;
  if LParent <> nil then
    Result := TDaisyControl(LParent).BiDiMode
  else if Root <> nil then
    Result := Root.BiDiMode
  else
    Result := FBiDiMode;
end;

function TDaisyControl.IsBiDiModeStored: Boolean;
begin
  Result := not FParentBiDiMode;
end;

procedure TDaisyControl.SetBiDiMode(const Value: TBiDiMode);
begin
  if (FBiDiMode = Value) and not FParentBiDiMode then
    Exit;
  FBiDiMode := Value;
  FParentBiDiMode := False;
  BiDiModeChanged;
end;

procedure TDaisyControl.SetParentBiDiMode(const Value: Boolean);
begin
  if FParentBiDiMode = Value then
    Exit;
  FParentBiDiMode := Value;
  BiDiModeChanged;
end;

procedure TDaisyControl.BiDiModeChanged;

  procedure Notify(AParent: TFmxObject);
  var
    I: Integer;
    LChild: TFmxObject;
  begin
    if AParent.Children = nil then
      Exit;
    for I := 0 to AParent.Children.Count - 1 do
    begin
      LChild := AParent.Children[I];
      if LChild is TDaisyControl then
      begin
        if TDaisyControl(LChild).FParentBiDiMode then
          TDaisyControl(LChild).BiDiModeChanged;
      end
      else
        Notify(LChild);
    end;
  end;

begin
  Notify(Self);
  Repaint; // the direction does not change a control's size, so SizeChanged must not run
end;

class procedure TDaisyControl.ApplyBiDiMode(AForm: TCommonCustomForm; AMode: TBiDiMode;
  AFlipChildren: Boolean);

  procedure Notify(AParent: TFmxObject);
  var
    I: Integer;
    LChild: TFmxObject;
  begin
    if AParent.Children = nil then
      Exit;
    for I := 0 to AParent.Children.Count - 1 do
    begin
      LChild := AParent.Children[I];
      if LChild is TDaisyControl then
      begin
        if TDaisyControl(LChild).FParentBiDiMode then
          TDaisyControl(LChild).BiDiModeChanged;
      end
      else
        Notify(LChild);
    end;
  end;

{$IFNDEF DAISY_FMX_NATIVE_FLIP}
  // The horizontally mirrored alignment ('LeftTop' -> 'RightTop'); False when it has none.
  // Looked up by name because older Delphi versions lack some TAlignLayout members.
  function MirroredAlign(AAlign: TAlignLayout; out AMirror: TAlignLayout): Boolean;
  var
    LName: string;
    LValue: Integer;
  begin
    LName := GetEnumName(TypeInfo(TAlignLayout), Ord(AAlign));
    if LName.Contains('Left') then
      LName := LName.Replace('Left', 'Right')
    else if LName.Contains('Right') then
      LName := LName.Replace('Right', 'Left')
    else
      Exit(False);
    LValue := GetEnumValue(TypeInfo(TAlignLayout), LName);
    Result := LValue >= 0;
    if Result then
      AMirror := TAlignLayout(LValue);
  end;

  // Mirrors every level of controls under AParent, as FlipChildren does
  procedure Flip(AParent: TFmxObject; AParentWidth: Single);
  var
    I: Integer;
    LControl: TControl;
    LMirror: TAlignLayout;
  begin
    if AParent.Children = nil then
      Exit;
    for I := 0 to AParent.Children.Count - 1 do
      if AParent.Children[I] is TControl then
      begin
        LControl := TControl(AParent.Children[I]);
        LControl.Position.X := AParentWidth - LControl.Width - LControl.Position.X;
        if MirroredAlign(LControl.Align, LMirror) then
          LControl.Align := LMirror;
        Flip(LControl, LControl.Width);
      end;
  end;
{$ENDIF}

begin
  if AForm.BiDiMode = AMode then
    Exit;
  AForm.BeginUpdate;
  try
    AForm.BiDiMode := AMode;
    if AFlipChildren then
{$IFDEF DAISY_FMX_NATIVE_FLIP}
      AForm.FlipChildren(True);
{$ELSE}
      Flip(AForm, AForm.ClientWidth);
{$ENDIF}
    Notify(AForm);
  finally
    AForm.EndUpdate;
  end;
  AForm.Invalidate;
end;

procedure TDaisyControl.ParentChanged;
begin
  inherited;
  if FParentBiDiMode then
    Repaint;
end;

function TDaisyControl.IsRTL: Boolean;
begin
  Result := BiDiMode = bdRightToLeft;
end;

function TDaisyControl.IsRTLReading: Boolean;
begin
  Result := BiDiMode <> bdLeftToRight;
end;

function TDaisyControl.MirrorX(AX: Single): Single;
begin
  Result := Width - AX;
end;

function TDaisyControl.MirrorPoint(const APoint: TPointF): TPointF;
begin
  Result := APoint;
  if IsRTL then
    Result.X := Width - APoint.X;
end;

function TDaisyControl.MirrorMatrix: TMatrix;
begin
  Result := TMatrix.Identity;
  Result.m11 := -1;
  Result.m31 := Width;
end;

procedure TDaisyControl.ApplyRTLMatrix;
begin
  if IsRTL then
    Canvas.SetMatrix(MirrorMatrix * AbsoluteMatrix);
end;

function TDaisyControl.BeginUpright(var ABox: TRectF; AGlyph: Boolean): Boolean;
var
  LLeft: Single;
begin
  Result := IsRTL and (FUprightDepth = 0) and not (AGlyph and FFlipGlyphs);
  if Result then
  begin
    FUprightDepth := 1;
    Canvas.SetMatrix(AbsoluteMatrix);
    LLeft := Width - ABox.Right;
    ABox.Right := Width - ABox.Left;
    ABox.Left := LLeft;
  end;
end;

procedure TDaisyControl.EndUpright(AActive: Boolean);
begin
  if AActive then
  begin
    FUprightDepth := 0;
    Canvas.SetMatrix(MirrorMatrix * AbsoluteMatrix);
  end;
end;

function TDaisyControl.AbsoluteToLocal(const APoint: TPointF): TPointF;
begin
  Result := inherited AbsoluteToLocal(APoint);
  if IsRTL then
    Result.X := Width - Result.X;
end;

function TDaisyControl.LocalToAbsolute(const APoint: TPointF): TPointF;
var
  LPoint: TPointF;
begin
  LPoint := APoint;
  if IsRTL then
    LPoint.X := Width - LPoint.X;
  Result := inherited LocalToAbsolute(LPoint);
end;

function TDaisyControl.LocalToAbsoluteRect(const ARect: TRectF): TRectF;
var
  LTopLeft, LBottomRight: TPointF;
begin
  LTopLeft := LocalToAbsolute(ARect.TopLeft);
  LBottomRight := LocalToAbsolute(ARect.BottomRight);
  Result := RectF(Min(LTopLeft.X, LBottomRight.X), Min(LTopLeft.Y, LBottomRight.Y),
    Max(LTopLeft.X, LBottomRight.X), Max(LTopLeft.Y, LBottomRight.Y));
end;

{ Painting }

procedure TDaisyControl.Paint;
var
  LColors: TDaisyColors;
  LBody, LLayer: TRectF;
  LRadius: Single;
  LShadow, LOffset, I: Integer;
  LBorder: Single;
  LPaintBorder: TAlphaColor;
  LDashed: Boolean;
begin
  LColors := ResolveColors;
  LRadius := ResolvedCornerRadius;
  LShadow := ResolvedShadowSize;
  LOffset := LShadow div 2;
  LBody := BodyRect;
  LBorder := Theme.BorderWidth;
  LPaintBorder := LColors.Border;
  LDashed := LColors.Dashed;
  if FShowFocus and IsFocused and DrawsFocusRing then
  begin
    LPaintBorder := LColors.Text;
    if TAlphaColorRec(LPaintBorder).A = 0 then
      LPaintBorder := Theme.BaseContent;
    LBorder := Max(LBorder, 2);
    LDashed := False;
  end;

  ApplyRTLMatrix;
  Canvas.Fill.Kind := TBrushKind.Solid;
  if FAura <> akNone then
    DrawAura;

  // Soft shadow: stacked translucent rounded rects growing outwards
  if (LShadow > 0) and (TAlphaColorRec(LColors.Background).A = 255) then
    for I := LShadow downto 1 do
    begin
      LLayer := LBody;
      LLayer.Offset(0, LOffset);
      LLayer.Inflate(I, I);
      Canvas.Fill.Color := TAlphaColor(Max(1, Round(46 / LShadow))) shl 24;
      Canvas.FillRect(LLayer, LRadius + I, LRadius + I, AllCorners, AbsoluteOpacity);
    end;

  if TAlphaColorRec(LColors.Background).A > 0 then
  begin
    Canvas.Fill.Color := LColors.Background;
    Canvas.FillRect(LBody, LRadius, LRadius, RenderCorners(FJoinCorners), AbsoluteOpacity);
  end;

  if (TAlphaColorRec(LPaintBorder).A > 0) and (LBorder > 0) then
  begin
    LLayer := LBody;
    LLayer.Inflate(-LBorder / 2, -LBorder / 2); // strokes are centred on the path
    Canvas.Stroke.Kind := TBrushKind.Solid;
    Canvas.Stroke.Color := LPaintBorder;
    Canvas.Stroke.Thickness := LBorder;
    if LDashed then
      Canvas.Stroke.Dash := TStrokeDash.Dash
    else
      Canvas.Stroke.Dash := TStrokeDash.Solid;
    Canvas.DrawRect(LLayer, Max(0, LRadius - LBorder / 2), Max(0, LRadius - LBorder / 2),
      RenderCorners(FJoinCorners), AbsoluteOpacity);
    Canvas.Stroke.Dash := TStrokeDash.Solid;
  end;

  DrawContent(LColors, ContentRect);
end;

procedure TDaisyControl.SetWordWrap(const Value: Boolean);
begin
  if FWordWrap <> Value then
  begin
    FWordWrap := Value;
    Repaint;
  end;
end;

procedure TDaisyControl.SetCaptionAlignment(const Value: TDaisyCaptionAlignment);
begin
  if FCaptionAlignment <> Value then
  begin
    FCaptionAlignment := Value;
    Repaint;
  end;
end;

function TDaisyControl.CaptionGroupLeft(const ARect: TRectF; AWidth: Single): Single;
begin
  Result := ARect.Left;
  case FCaptionAlignment of
    caCentreAligned: Result := Result + Max(0, (ARect.Width - AWidth) / 2);
    caRightAligned: Result := Result + Max(0, ARect.Width - AWidth);
  end;
end;

function TDaisyControl.CaptionTextWidth(const AText: string; AAvailableWidth: Single): Single;
begin
  if AText = '' then
    Exit(0);
  if FWordWrap then
    Result := Max(0, AAvailableWidth)
  else
    Result := Min(MeasureTextWidth(AText, DaisyFontSize(SizeKind), False),
      Max(0, AAvailableWidth));
end;

procedure TDaisyControl.DrawCaptionText(const AText: string; const ARect: TRectF;
  AColor: TAlphaColor);
const
  Alignments: array[TDaisyCaptionAlignment] of TTextAlign =
    (TTextAlign.Leading, TTextAlign.Center, TTextAlign.Trailing);
begin
  DrawText(AText, ARect, AColor, DaisyFontSize(SizeKind), False,
    Alignments[FCaptionAlignment], TTextAlign.Center, FWordWrap);
end;

procedure TDaisyControl.DrawText(const AText: string; const ARect: TRectF; AColor: TAlphaColor;
  AFontSize: Integer; ABold: Boolean; AHorzAlign, AVertAlign: TTextAlign; AWordWrap: Boolean);
var
  LLayout: TTextLayout;
  LBox: TRectF;
  LUpright: Boolean;
begin
  if (AText = '') or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LBox := ARect;
  LUpright := BeginUpright(LBox);
  // Wanted alignment is mirrored when upright; the layout flips Leading/Trailing itself when RightToLeft.
  if LUpright <> IsRTLReading then
    case AHorzAlign of
      TTextAlign.Leading: AHorzAlign := TTextAlign.Trailing;
      TTextAlign.Trailing: AHorzAlign := TTextAlign.Leading;
    end;
  LLayout := TTextLayoutManager.DefaultTextLayout.Create;
  try
    LLayout.BeginUpdate;
    try
      LLayout.Text := AText;
      LLayout.Font.Size := AFontSize;
      if ABold then
        LLayout.Font.Style := [TFontStyle.fsBold]
      else
        LLayout.Font.Style := [];
      LLayout.Color := AColor;
      LLayout.Opacity := AbsoluteOpacity;
      LLayout.TopLeft := LBox.TopLeft;
      LLayout.MaxSize := PointF(LBox.Width, LBox.Height);
      LLayout.HorizontalAlign := AHorzAlign;
      LLayout.VerticalAlign := AVertAlign;
      LLayout.WordWrap := AWordWrap;
      LLayout.Trimming := TTextTrimming.Character;
      LLayout.RightToLeft := IsRTLReading;
    finally
      LLayout.EndUpdate;
    end;
    LLayout.RenderLayout(Canvas);
  finally
    LLayout.Free;
    EndUpright(LUpright);
  end;
end;

function TDaisyControl.MeasureTextHeight(const AText: string; AWidth: Single;
  AFontSize: Integer; ABold: Boolean): Single;
var
  LLayout: TTextLayout;
begin
  LLayout := TTextLayoutManager.DefaultTextLayout.Create;
  try
    LLayout.BeginUpdate;
    try
      LLayout.Text := AText;
      LLayout.Font.Size := AFontSize;
      if ABold then
        LLayout.Font.Style := [TFontStyle.fsBold];
      LLayout.MaxSize := PointF(Max(1, AWidth), 10000);
      LLayout.WordWrap := True;
    finally
      LLayout.EndUpdate;
    end;
    Result := LLayout.TextHeight;
  finally
    LLayout.Free;
  end;
end;

procedure TDaisyControl.DrawPolylines(const APaths: TDaisyIconPaths; const ABounds: TRectF;
  AColor: TAlphaColor; AStrokeWidth: Single);
var
  LPath: TDaisyPolyline;
  LData: TPathData;
  LScale: Single;
  I: Integer;
  LPoint: TPointF;
  LBox: TRectF;
  LUpright: Boolean;
begin
  LBox := ABounds;
  LUpright := BeginUpright(LBox, True);
  try
    LScale := LBox.Width / 24; // icon geometry lives in a 24 x 24 box
    Canvas.Stroke.Kind := TBrushKind.Solid;
    Canvas.Stroke.Color := AColor;
    Canvas.Stroke.Thickness := AStrokeWidth * LScale;
    Canvas.Stroke.Cap := TStrokeCap.Round;
    Canvas.Stroke.Join := TStrokeJoin.Round;
    Canvas.Stroke.Dash := TStrokeDash.Solid;
    LData := TPathData.Create;
    try
      for LPath in APaths do
        for I := 0 to High(LPath) do
        begin
          LPoint := PointF(LBox.Left + LPath[I].X * LScale, LBox.Top + LPath[I].Y * LScale);
          if I = 0 then
            LData.MoveTo(LPoint)
          else
            LData.LineTo(LPoint);
        end;
      Canvas.DrawPath(LData, AbsoluteOpacity);
    finally
      LData.Free;
    end;
  finally
    EndUpright(LUpright);
  end;
end;

{ Badge helpers }

procedure TDaisyControl.DrawIconPath(const AData: string; const ABox: TRectF; AColor: TAlphaColor);
var
  LPaths: TDaisyIconPaths;
  LFilled: Boolean;
  LData: TPathData;
  LScale: Single;
  I, J: Integer;
  LPoint: TPointF;
  LBox: TRectF;
  LUpright: Boolean;
begin
  LPaths := TDaisySVG.ToPaths(AData, LFilled);
  if Length(LPaths) = 0 then
    Exit;
  if not LFilled then
  begin
    DrawPolylines(LPaths, ABox, AColor, 2);
    Exit;
  end;
  LBox := ABox;
  LUpright := BeginUpright(LBox, True);
  try
    LScale := LBox.Width / 24;
    Canvas.Fill.Kind := TBrushKind.Solid;
    Canvas.Fill.Color := AColor;
    LData := TPathData.Create;
    try
      for I := 0 to High(LPaths) do
      begin
        for J := 0 to High(LPaths[I]) do
        begin
          LPoint := PointF(LBox.Left + LPaths[I][J].X * LScale, LBox.Top + LPaths[I][J].Y * LScale);
          if J = 0 then
            LData.MoveTo(LPoint)
          else
            LData.LineTo(LPoint);
        end;
        LData.ClosePath;
      end;
      Canvas.FillPath(LData, AbsoluteOpacity);
    finally
      LData.Free;
    end;
  finally
    EndUpright(LUpright);
  end;
end;

procedure TDaisyControl.DrawSVGLayers(const ALayers: TDaisySVGLayers; const ABox: TRectF;
  AColor: TAlphaColor);
var
  LBox: TRectF;
  LUpright: Boolean;
begin
  if (Length(ALayers) = 0) or (ABox.Width <= 0) then
    Exit;
  LBox := ABox;
  LUpright := BeginUpright(LBox, True);
  try
    DaisyDrawSVGLayers(Canvas, ALayers, LBox, AColor, AbsoluteOpacity);
  finally
    EndUpright(LUpright);
  end;
end;

function TDaisyControl.MeasureTextWidth(const AText: string; AFontSize: Integer;
  ABold: Boolean): Single;
var
  LLayout: TTextLayout;
begin
  if AText = '' then
    Exit(0);
  LLayout := TTextLayoutManager.DefaultTextLayout.Create;
  try
    LLayout.BeginUpdate;
    try
      LLayout.Text := AText;
      LLayout.Font.Size := AFontSize;
      if ABold then
        LLayout.Font.Style := [TFontStyle.fsBold];
      LLayout.MaxSize := PointF(10000, 10000);
      LLayout.WordWrap := False;
    finally
      LLayout.EndUpdate;
    end;
    Result := Ceil(LLayout.TextWidth);
  finally
    LLayout.Free;
  end;
end;

function TDaisyControl.BadgeWidth(const AText: string; ASize: TDaisySize;
  AIcon: TDaisyIconKind; const AIconPath: string): Single;
var
  LFont: Integer;
  LIconW, LTextW: Single;
begin
  LFont := DaisyBadgeFontSize(ASize);
  LTextW := MeasureTextWidth(AText, LFont, False);
  LIconW := 0;
  if (AIconPath <> '') or not (AIcon in [diAuto, diNone]) then
    LIconW := LFont - 2;
  Result := DaisyBadgeHeight(ASize) + LIconW + LTextW;
  if (LIconW > 0) and (LTextW > 0) then
    Result := Result + LFont div 2;
end;

procedure TDaisyControl.DrawBadgeShape(const ARect: TRectF; const AColors: TDaisyColors;
  ARadius: Single);
var
  LRect: TRectF;
  LBorder: Single;
begin
  LBorder := Theme.BorderWidth;
  Canvas.Fill.Kind := TBrushKind.Solid;
  if TAlphaColorRec(AColors.Background).A > 0 then
  begin
    Canvas.Fill.Color := AColors.Background;
    Canvas.FillRect(ARect, ARadius, ARadius, AllCorners, AbsoluteOpacity);
  end;
  if (TAlphaColorRec(AColors.Border).A > 0) and (LBorder > 0) then
  begin
    LRect := ARect;
    LRect.Inflate(-LBorder / 2, -LBorder / 2);
    Canvas.Stroke.Kind := TBrushKind.Solid;
    Canvas.Stroke.Color := AColors.Border;
    Canvas.Stroke.Thickness := LBorder;
    if AColors.Dashed then
      Canvas.Stroke.Dash := TStrokeDash.Dash
    else
      Canvas.Stroke.Dash := TStrokeDash.Solid;
    Canvas.DrawRect(LRect, Max(0, ARadius - LBorder / 2), Max(0, ARadius - LBorder / 2),
      AllCorners, AbsoluteOpacity);
    Canvas.Stroke.Dash := TStrokeDash.Solid;
  end;
end;

procedure TDaisyControl.DrawBadgeContent(const ARect: TRectF; const AText: string;
  AColor: TAlphaColor; ASize: TDaisySize; AIcon: TDaisyIconKind;
  AIconPos: TDaisyBadgeIconPosition; const AIconPath: string);
var
  LFont: Integer;
  LIconSize, LGap, LTextW, LTotal, LX, LIconX, LTextX, LIconTop: Single;
  LHasIcon: Boolean;
begin
  LFont := DaisyBadgeFontSize(ASize);
  LHasIcon := (AIconPath <> '') or not (AIcon in [diAuto, diNone]);
  LIconSize := 0;
  LGap := 0;
  if LHasIcon then
    LIconSize := LFont - 2;
  LTextW := MeasureTextWidth(AText, LFont, False);
  if LHasIcon and (LTextW > 0) then
    LGap := LFont div 2;

  LTotal := LIconSize + LGap + LTextW;
  LX := ARect.Left + (ARect.Width - LTotal) / 2;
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
    LIconTop := ARect.Top + (ARect.Height - LIconSize) / 2;
    if AIconPath <> '' then
      DrawIconPath(AIconPath, RectF(LIconX, LIconTop, LIconX + LIconSize, LIconTop + LIconSize),
        AColor)
    else
      DrawPolylines(DaisyIconPaths(AIcon),
        RectF(LIconX, LIconTop, LIconX + LIconSize, LIconTop + LIconSize), AColor, 2);
  end;
  DrawText(AText, RectF(LTextX, ARect.Top, LTextX + LTextW + 2, ARect.Bottom), AColor, LFont, False,
    TTextAlign.Leading, TTextAlign.Center, False);
end;

{ Events }

procedure TDaisyControl.DrawEmoji(const AText: string; const ARect: TRectF; AColor: TAlphaColor;
  AFontSize: Integer);
var
  LLayout: TTextLayout;
  LBox: TRectF;
  LUpright: Boolean;
begin
  if (AText = '') or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LBox := ARect;
  LUpright := BeginUpright(LBox);
  LLayout := TTextLayoutManager.DefaultTextLayout.Create;
  try
    LLayout.BeginUpdate;
    try
      LLayout.Text := AText;
      {$IF DEFINED(MSWINDOWS)}
      LLayout.Font.Family := 'Segoe UI Emoji';
      {$ELSEIF DEFINED(MACOS) OR DEFINED(IOS)}
      LLayout.Font.Family := 'Apple Color Emoji';
      {$ELSEIF DEFINED(ANDROID)}
      LLayout.Font.Family := 'Noto Color Emoji';
      {$ENDIF}
      LLayout.Font.Size := AFontSize;
      LLayout.Color := AColor;
      LLayout.Opacity := AbsoluteOpacity;
      LLayout.TopLeft := LBox.TopLeft;
      LLayout.MaxSize := PointF(LBox.Width, LBox.Height);
      LLayout.HorizontalAlign := TTextAlign.Center;
      LLayout.VerticalAlign := TTextAlign.Center;
      LLayout.WordWrap := False;
    finally
      LLayout.EndUpdate;
    end;
    LLayout.RenderLayout(Canvas);
  finally
    LLayout.Free;
    EndUpright(LUpright);
  end;
end;

procedure TDaisyControl.DrawGlyph(const AIcon: TDaisyIconSource; const ABox: TRectF;
  AColor: TAlphaColor);
begin
  if (AIcon = nil) or AIcon.IsEmpty then
    Exit;
  if AIcon.IconPath <> '' then
    DrawIconPath(AIcon.IconPath, ABox, AColor)
  else
    // 80% of the box makes the emoji ink about as large as an SVG icon in the same box
    DrawEmoji(AIcon.Emoji, ABox, AColor, Round(ABox.Height * 0.8));
end;

procedure TDaisyControl.DrawPrims(const APrims: TDaisyPrims; const ABounds: TRectF;
  AColor: TAlphaColor);
var
  LPrim: TDaisyPrim;
  LScale: Single;
  LRect: TRectF;
  LColor: TAlphaColor;
  LData: TPathData;
begin
  LScale := ABounds.Width / 24; // primitives live in a 24 x 24 box
  for LPrim in APrims do
  begin
    LRect := RectF(ABounds.Left + LPrim.Bounds.Left * LScale, ABounds.Top + LPrim.Bounds.Top * LScale,
      ABounds.Left + LPrim.Bounds.Right * LScale, ABounds.Top + LPrim.Bounds.Bottom * LScale);
    LColor := DaisyWithAlpha(AColor, LPrim.Alpha);
    Canvas.Stroke.Kind := TBrushKind.Solid;
    Canvas.Stroke.Color := LColor;
    Canvas.Stroke.Thickness := LPrim.StrokeWidth * LScale;
    Canvas.Stroke.Cap := TStrokeCap.Round;
    Canvas.Stroke.Dash := TStrokeDash.Solid;
    Canvas.Fill.Kind := TBrushKind.Solid;
    Canvas.Fill.Color := LColor;
    case LPrim.Kind of
      pkArc:
        begin
          LData := TPathData.Create;
          try
            LData.AddArc(LRect.CenterPoint, PointF(LRect.Width / 2, LRect.Height / 2),
              LPrim.StartAngle, LPrim.SweepAngle);
            Canvas.DrawPath(LData, 1);
          finally
            LData.Free;
          end;
        end;
      pkEllipseStroke:
        begin
          LRect.Inflate(-Canvas.Stroke.Thickness / 2, -Canvas.Stroke.Thickness / 2);
          Canvas.DrawEllipse(LRect, 1);
        end;
      pkEllipseFill:
        Canvas.FillEllipse(LRect, 1);
      pkRoundRectFill:
        Canvas.FillRect(LRect, LRect.Width / 2, LRect.Width / 2, AllCorners, 1);
    end;
  end;
end;

procedure TDaisyControl.EnabledChanged;
begin
  inherited;
  Repaint;
end;

procedure TDaisyControl.DoMouseEnter;
begin
  inherited;
  FHot := True;
  if IsInteractive then
    Repaint;
  ArmHint;
end;

function TDaisyControl.TrackedItemAt(const APoint: TPointF): Integer;
begin
  Result := -1;
end;

procedure TDaisyControl.TrackedItemChanged;
begin
  Repaint;
end;

procedure TDaisyControl.SetItemCursor(AHand: Boolean);
begin
  if AHand then
    Cursor := crHandPoint
  else
    Cursor := crDefault;
end;

procedure TDaisyControl.SetTrackedItem(const Value: Integer);
begin
  if FTrackedItem <> Value then
  begin
    FTrackedItem := Value;
    TrackedItemChanged;
  end;
end;

procedure TDaisyControl.DrawItemFocus(const ARect: TRectF; ARadius: Single);
var
  LRect: TRectF;
begin
  LRect := ARect;
  LRect.Inflate(2, 2);
  StrokeRound(LRect, ARadius + 2, DaisyWithAlpha(Theme.BaseContent, 0.6), 2, False);
end;

procedure TDaisyControl.MouseMove(Shift: TShiftState; X, Y: Single);
begin
  inherited;
  if not (csDesigning in ComponentState) then
  begin
    SetTrackedItem(TrackedItemAt(MirrorPoint(PointF(X, Y))));
    if TDaisyHintBubble.HoverShowing(Self) and not FHintCursor.Contains(PointF(X, Y)) then
      RestartHint;
  end;
end;

procedure TDaisyControl.DoMouseLeave;
begin
  inherited;
  FHot := False;
  CancelHint;
  SetTrackedItem(-1);
  if IsInteractive then
    Repaint;
end;

procedure TDaisyControl.DoEnter;
begin
  inherited;
  FShowFocus := True;
  Repaint;
end;

procedure TDaisyControl.DoExit;
begin
  inherited;
  FShowFocus := False;
  Repaint;
end;

procedure TDaisyControl.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Single);
begin
  CancelHint;
  inherited;
  if Button = TMouseButton.mbLeft then
  begin
    FShowFocus := False; // focus ring is for keyboard focus only
    SetPressed(True);
    // FMX raises only OnDblClick for the second of two fast clicks, so the click was lost
    if (ssDouble in Shift) and AbsoluteEnabled then
      Click;
  end;
end;

procedure TDaisyControl.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Single);
begin
  inherited;
  if Button = TMouseButton.mbLeft then
    SetPressed(False);
end;

end.
