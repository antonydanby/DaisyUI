unit Daisy.VCL.Button;

interface

uses
  Winapi.Windows, Winapi.Messages, System.Classes, System.Types, System.UITypes, System.Math,
  Vcl.Controls, Vcl.Forms, Daisy.Theme, Daisy.SVG, Daisy.VCL.Control;

type
  TDaisyButton = class(TDaisyControl)
  strict private
    FModalResult: TModalResult;
    FKeyPressed: Boolean;
    FIconPath: string;
    FSVG: TStrings;
    FIconPosition: TDaisyBadgeIconPosition;
    function GetCaption: string;
    procedure SetCaption(const Value: string);
    procedure SetSVG(const Value: TStrings);
    procedure SVGChanged(Sender: TObject);
    procedure SetIconPath(const Value: string);
    procedure SetIconPosition(const Value: TDaisyBadgeIconPosition);
  protected
    function IsInteractive: Boolean; override;
    function DrawsFocusRing: Boolean; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    function GetState: TDaisyState; override;
    procedure SizeChanged; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
    // Size of the SVG icon box and the gap to the caption (0 when there is no IconPath)
    function IconExtent: Integer;
    function IconGapExtent: Integer;
    // Draws the SVG icon with its left edge at ALeft, centred vertically in ARect
    procedure DrawButtonIcon(ALeft: Integer; const ARect: TRect; AColor: TAlphaColor);
    // Normalised icon data derived from SVG (see TDaisySVG)
    property IconPath: string read FIconPath;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Click; override;
  published
    property Style;
    property Action;
    property Caption: string read GetCaption write SetCaption;
    property WordWrap;
    property CaptionAlignment;
    property Aura;
    property AuraSize;
    property AuraColor;
    property AuraBackColor;
    property AuraAnimated;
    property AuraDuration;
    // Paste SVG markup or load an .svg file; the icon is drawn next to the caption
    property SVG: TStrings read FSVG write SetSVG;
    property IconPosition: TDaisyBadgeIconPosition read FIconPosition write SetIconPosition
      default bipLeft;
    property ModalResult: TModalResult read FModalResult write FModalResult default 0;
  end;

implementation

{ TDaisyButton }

constructor TDaisyButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  TabStop := True;
  Cursor := crHandPoint;
  FIconPosition := bipLeft;
  FSVG := TStringList.Create;
  TStringList(FSVG).OnChange := SVGChanged;
  SetBounds(Left, Top, 96, ScaleValue(DaisyFieldHeight(dzMD)));
  Caption := 'Button';
end;

destructor TDaisyButton.Destroy;
begin
  FSVG.Free;
  inherited Destroy;
end;

procedure TDaisyButton.SetSVG(const Value: TStrings);
begin
  FSVG.Assign(Value);
end;

procedure TDaisyButton.SVGChanged(Sender: TObject);
begin
  SetIconPath(TDaisySVG.IconPath(FSVG.Text));
end;

function TDaisyButton.GetCaption: string;
begin
  Result := inherited Caption;
end;

procedure TDaisyButton.SetCaption(const Value: string);
begin
  inherited Caption := Value;
end;

function TDaisyButton.IsInteractive: Boolean;
begin
  Result := True;
end;

function TDaisyButton.DrawsFocusRing: Boolean;
begin
  Result := inherited DrawsFocusRing and not ((Variant = dvDefault) and (Style = dsSolid));
end;

function TDaisyButton.DefaultCornerRadius: Integer;
begin
  Result := Theme.RadiusField;
end;

function TDaisyButton.DefaultContentPadding: Integer;
begin
  Result := DaisyFieldPaddingX(SizeKind);
end;

function TDaisyButton.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
var
  Palette: TDaisyPalette;
begin
  Result := inherited DefaultStyleColors(AState);
  Result := DaisyPastelButtonColors(Theme, Variant, Style, AState, Result);
  if ((Theme.Name = 'silk') or (Theme.Name = 'lofi')) and (Style = dsSolid) and
    (Variant in [dvPrimary, dvSecondary, dvAccent, dvNeutral]) and
    (AState in [dstHover, dstPressed]) then
  begin
    Palette := DaisyVariantPalette(Theme, Variant);
    if AState = dstHover then
      Result.Background := DaisyMix(Palette.Fill, Theme.Base100, 0.1)
    else
    begin
      Result.Background := DaisyMix(Palette.Fill, Theme.Base100, 0.2);
      if (Theme.Name = 'silk') and (Variant = dvSecondary) then
        Result.Text := DaisyMix(Palette.Content, Theme.Base100, 0.4);
    end;
    Result.Border := DaisyMix(Result.Background, $FF000000, 0.05);
  end;
  // A darkened fill is not a visible boundary on a Base-200 canvas.
  if (Variant = dvDefault) and (Style = dsSolid) and (AState <> dstDisabled) then
  begin
    if Theme.IsDark then
      case AState of
        dstHover: Result.Background := DaisyMix(Theme.Base200, Theme.BaseContent, 0.1);
        dstPressed: Result.Background := DaisyMix(Theme.Base200, Theme.BaseContent, 0.18);
      end;
    if Focused and ShowFocusCue then
      Result.Border := Theme.BaseContent
    else
    begin
      Result.Border := Theme.BorderColor;
      if ResolvedThemeKind in [dtLight, dtCupcake, dtWireframe, dtCmyk, dtWinter, dtNord, dtSilk, dtBumblebee, dtLofi] then
        Result.Border := DaisyMix(Theme.Base100, Theme.BaseContent, 0.2);
    end;
  end;
end;

function TDaisyButton.GetState: TDaisyState;
begin
  Result := inherited GetState;
  if FKeyPressed and (Result in [dstNormal, dstHover]) then
    Result := dstPressed;
end;

procedure TDaisyButton.SizeChanged;
begin
  // WordWrap can be streamed after SizeKind; keep the persisted multiline bounds.
  if not WordWrap and not IsUserSized and not (csLoading in ComponentState) then
    Height := ScaleValue(DaisyFieldHeight(SizeKind)) + 2 * AuraMargin;
end;

procedure TDaisyButton.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
var
  LRect: TRect;
  LIcon, LGap, LTextW, LTotal, LLeft, LTextLeft, LIconLeft: Integer;
begin
  LRect := BodyRect;
  InflateRect(LRect, -ResolvedContentPadding, 0);
  LIcon := IconExtent;
  if LIcon = 0 then
  begin
    DrawCaptionText(Caption, LRect, AColors.Text);
    Exit;
  end;

  LGap := 0;
  if Caption <> '' then
    LGap := IconGapExtent;
  LTextW := CaptionTextWidth(Caption, LRect.Width - LIcon - LGap);
  LTotal := LIcon + LGap + LTextW;
  LLeft := CaptionGroupLeft(LRect, LTotal);
  if FIconPosition = bipLeft then
  begin
    LIconLeft := LLeft;
    LTextLeft := LLeft + LIcon + LGap;
  end
  else
  begin
    LTextLeft := LLeft;
    LIconLeft := LLeft + LTextW + LGap;
  end;
  DrawButtonIcon(LIconLeft, LRect, AColors.Text); // GDI+ first, then GDI text
  if LTextW > 0 then
    DrawCaptionText(Caption, Rect(LTextLeft, LRect.Top, LTextLeft + LTextW, LRect.Bottom),
      AColors.Text);
end;

procedure TDaisyButton.SetIconPath(const Value: string);
begin
  if FIconPath <> Value then
  begin
    FIconPath := Value;
    Invalidate;
  end;
end;

procedure TDaisyButton.SetIconPosition(const Value: TDaisyBadgeIconPosition);
begin
  if FIconPosition <> Value then
  begin
    FIconPosition := Value;
    Invalidate;
  end;
end;

function TDaisyButton.IconExtent: Integer;
begin
  if FIconPath = '' then
    Result := 0
  else
    Result := ScaleValue(DaisyFontSize(SizeKind) + 4);
end;

function TDaisyButton.IconGapExtent: Integer;
begin
  Result := ScaleValue(8);
end;

procedure TDaisyButton.DrawButtonIcon(ALeft: Integer; const ARect: TRect; AColor: TAlphaColor);
var
  LSize: Integer;
  LTop: Single;
begin
  LSize := IconExtent;
  if LSize = 0 then
    Exit;
  LTop := ARect.Top + ((ARect.Bottom - ARect.Top) - LSize) / 2;
  DrawIconPath(FIconPath, RectF(ALeft, LTop, ALeft + LSize, LTop + LSize), AColor);
end;

procedure TDaisyButton.Click;
var
  LForm: TCustomForm;
begin
  inherited Click;
  if FModalResult <> 0 then
  begin
    LForm := GetParentForm(Self);
    if LForm <> nil then
      LForm.ModalResult := FModalResult;
  end;
end;

procedure TDaisyButton.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_SPACE) and (Shift = []) then
  begin
    FKeyPressed := True;
    Invalidate;
  end;
end;

procedure TDaisyButton.KeyUp(var Key: Word; Shift: TShiftState);
var
  LWasPressed: Boolean;
begin
  inherited KeyUp(Key, Shift);
  if (Key = VK_SPACE) and FKeyPressed then
  begin
    LWasPressed := FKeyPressed;
    FKeyPressed := False;
    Invalidate;
    if LWasPressed then
      Click;
  end;
end;

procedure TDaisyButton.WMKillFocus(var Message: TWMKillFocus);
begin
  inherited;
  FKeyPressed := False;
end;

end.
