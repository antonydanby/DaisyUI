unit Daisy.VCL.Hero;

{
  TDaisyHero - a daisyUI hero: a large banner that holds a headline, a call to action and any
  other controls. It can show a picture behind them (cover, centred) with an optional dark overlay
  (hero-overlay) so the text stays readable, and it can keep its content centred as it is resized.
}

interface

uses
  Winapi.Windows, Winapi.ActiveX, Winapi.GDIPAPI, Winapi.GDIPOBJ, System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Controls, Vcl.Graphics, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, Daisy.Theme, Daisy.VCL.Control;

type
  TDaisyHero = class(TDaisyControl)
  strict private
    FPicture: TPicture;
    FOverlay: Boolean;
    FCenterContent: Boolean;
    FCentering: Boolean;
    FImage: TGPBitmap;
    FImageData: TMemoryStream;
    FImageStream: IStream;
    procedure SetPicture(const Value: TPicture);
    procedure SetOverlay(const Value: Boolean);
    procedure SetCenterContent(const Value: Boolean);
    procedure PictureChanged(Sender: TObject);
    procedure ReleaseImage;
    function ImageFor: TGPBitmap;
    procedure CenterChildren;
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); override;
    procedure Resize; override;
    procedure Loaded; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Background default dbBase200;
    // Fills the hero (cover, centred) behind the content
    property Picture: TPicture read FPicture write SetPicture;
    // hero-overlay: the neutral colour at 50% over the picture
    property Overlay: Boolean read FOverlay write SetOverlay default False;
    // Keeps the controls that are not aligned centred in the hero
    property CenterContent: Boolean read FCenterContent write SetCenterContent default False;
  end;

implementation

uses
  System.Math;

{ TDaisyHero }

constructor TDaisyHero.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
  Background := dbBase200;
  FPicture := TPicture.Create;
  FPicture.OnChange := PictureChanged;
  SetBounds(Left, Top, 480, 280);
end;

destructor TDaisyHero.Destroy;
begin
  ReleaseImage;
  FPicture.Free;
  inherited;
end;

function TDaisyHero.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

function TDaisyHero.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyHero.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyHero.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result.Background := DaisyBaseColor(Theme, Background);
  Result.Border := TAlphaColors.Null;
  Result.Text := Theme.BaseContent;
  Result.Dashed := False;
end;

procedure TDaisyHero.SetPicture(const Value: TPicture);
begin
  FPicture.Assign(Value);
end;

procedure TDaisyHero.SetOverlay(const Value: Boolean);
begin
  if FOverlay <> Value then
  begin
    FOverlay := Value;
    Invalidate;
  end;
end;

procedure TDaisyHero.SetCenterContent(const Value: Boolean);
begin
  if FCenterContent <> Value then
  begin
    FCenterContent := Value;
    CenterChildren;
  end;
end;

procedure TDaisyHero.PictureChanged(Sender: TObject);
begin
  ReleaseImage;
  Invalidate;
end;

procedure TDaisyHero.ReleaseImage;
begin
  FreeAndNil(FImage);
  FImageStream := nil;
  FreeAndNil(FImageData);
end;

// GDI+ decodes the picture itself (and keeps its alpha); the stream has to outlive the bitmap
function TDaisyHero.ImageFor: TGPBitmap;
begin
  if (FImage = nil) and (FPicture.Graphic <> nil) and not FPicture.Graphic.Empty then
  begin
    FImageData := TMemoryStream.Create;
    FPicture.Graphic.SaveToStream(FImageData);
    FImageData.Position := 0;
    FImageStream := TStreamAdapter.Create(FImageData, soReference);
    FImage := TGPBitmap.Create(FImageStream);
    if FImage.GetLastStatus <> Ok then
      ReleaseImage;
  end;
  Result := FImage;
end;

procedure TDaisyHero.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
var
  LImage: TGPBitmap;
  LGraphics: TGPGraphics;
  LScale, LSourceWidth, LSourceHeight: Single;
  LOverlay: TAlphaColor;
  LRadius: Integer;
  LPath: TGPGraphicsPath;
  LBounds: TRectF;
begin
  LImage := ImageFor;
  if (LImage = nil) or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LBounds := RectF(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  LRadius := ResolvedCornerRadius;
  LGraphics := NewGraphics;
  try
    LPath := TGPGraphicsPath.Create;
    try
      if LRadius > 0 then
      begin
        LPath.AddArc(LBounds.Left, LBounds.Top, 2 * LRadius, 2 * LRadius, 180, 90);
        LPath.AddArc(LBounds.Right - 2 * LRadius, LBounds.Top, 2 * LRadius, 2 * LRadius, 270, 90);
        LPath.AddArc(LBounds.Right - 2 * LRadius, LBounds.Bottom - 2 * LRadius, 2 * LRadius, 2 * LRadius, 0, 90);
        LPath.AddArc(LBounds.Left, LBounds.Bottom - 2 * LRadius, 2 * LRadius, 2 * LRadius, 90, 90);
        LPath.CloseFigure;
      end
      else
        LPath.AddRectangle(MakeRect(LBounds.Left, LBounds.Top, LBounds.Width, LBounds.Height));
      LGraphics.SetClip(LPath);
    finally
      LPath.Free;
    end;
    LGraphics.SetInterpolationMode(InterpolationModeHighQualityBicubic);
    // cover: scale to fill, crop what overflows evenly
    LScale := Max(LBounds.Width / LImage.GetWidth, LBounds.Height / LImage.GetHeight);
    LSourceWidth := LBounds.Width / LScale;
    LSourceHeight := LBounds.Height / LScale;
    LGraphics.DrawImage(LImage, MakeRect(LBounds.Left, LBounds.Top, LBounds.Width, LBounds.Height),
      (LImage.GetWidth - LSourceWidth) / 2, (LImage.GetHeight - LSourceHeight) / 2, LSourceWidth,
      LSourceHeight, UnitPixel);
    if FOverlay then
    begin
      LOverlay := DaisyWithAlpha(Theme.Neutral or $FF000000, 0.5);
      FillRoundRect(LGraphics, LBounds, LRadius, LOverlay);
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TDaisyHero.CenterChildren;
var
  I: Integer;
  LUnion: TRect;
  LChild: TControl;
  LDX, LDY: Integer;
begin
  if not FCenterContent or FCentering or (csLoading in ComponentState) or (ControlCount = 0) then
    Exit;
  LUnion := Rect(MaxInt, MaxInt, -MaxInt, -MaxInt);
  for I := 0 to ControlCount - 1 do
  begin
    LChild := Controls[I];
    if LChild.Visible and (LChild.Align = alNone) then
    begin
      LUnion.Left := Min(LUnion.Left, LChild.Left);
      LUnion.Top := Min(LUnion.Top, LChild.Top);
      LUnion.Right := Max(LUnion.Right, LChild.Left + LChild.Width);
      LUnion.Bottom := Max(LUnion.Bottom, LChild.Top + LChild.Height);
    end;
  end;
  if LUnion.Right < LUnion.Left then
    Exit;
  LDX := (Width - LUnion.Width) div 2 - LUnion.Left;
  LDY := (Height - LUnion.Height) div 2 - LUnion.Top;
  if (LDX = 0) and (LDY = 0) then
    Exit;
  FCentering := True;
  try
    for I := 0 to ControlCount - 1 do
    begin
      LChild := Controls[I];
      if LChild.Visible and (LChild.Align = alNone) then
        LChild.SetBounds(LChild.Left + LDX, LChild.Top + LDY, LChild.Width, LChild.Height);
    end;
  finally
    FCentering := False;
  end;
end;

procedure TDaisyHero.Resize;
begin
  inherited;
  CenterChildren;
end;

procedure TDaisyHero.Loaded;
begin
  inherited;
  CenterChildren;
end;

end.
