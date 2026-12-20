unit Daisy.VCL.Hero;

{
  TDaisyHero - a daisyUI hero: a large banner with a title, text, an optional figure and any
  controls (such as a call-to-action button) placed on it. It can show a picture behind them
  (cover, centred) with an optional overlay (hero-overlay) so the text stays readable.

  The title and text are drawn by the hero. When CenterContent is on, the controls that are not
  aligned are laid out below the text, so the title, text and buttons read as one block.
}

interface

uses
  Winapi.Windows, Winapi.ActiveX, Winapi.GDIPAPI, Winapi.GDIPOBJ, System.SysUtils, System.Classes, System.Types,
  System.UITypes, System.Generics.Collections, Vcl.Controls, Vcl.Graphics, Vcl.Imaging.pngimage, Vcl.Imaging.jpeg, Daisy.Theme, Daisy.Heroes,
  Daisy.VCL.Control;

type
  // Keeps a picture and the GDI+ bitmap decoded from it
  THeroImage = class
  strict private
    FPicture: TPicture;
    FImage: TGPBitmap;
    FData: TMemoryStream;
    FStream: IStream;
    FOnChange: TNotifyEvent;
    procedure PictureChanged(Sender: TObject);
  public
    constructor Create(AOnChange: TNotifyEvent);
    destructor Destroy; override;
    procedure Release;
    function Bitmap: TGPBitmap;
    property Picture: TPicture read FPicture;
  end;

  TDaisyHero = class(TDaisyControl)
  strict private
    FBackdrop: THeroImage;
    FFigure: THeroImage;
    FFigurePlacement: TDaisyHeroFigurePlacement;
    FTitle: string;
    FBody: string;
    FOverlay: Boolean;
    FCenterContent: Boolean;
    FCentering: Boolean;
    // Where the controls were put in the designer, and where this hero last moved them to
    FDesignPos: TDictionary<TControl, TPoint>;
    FPlacedPos: TDictionary<TControl, TPoint>;
    function GetPicture: TPicture;
    function GetFigure: TPicture;
    procedure SetPicture(const Value: TPicture);
    procedure SetFigure(const Value: TPicture);
    procedure SetFigurePlacement(const Value: TDaisyHeroFigurePlacement);
    procedure SetTitle(const Value: string);
    procedure SetBody(const Value: string);
    procedure SetOverlay(const Value: Boolean);
    procedure SetCenterContent(const Value: Boolean);
    procedure ImageChanged(Sender: TObject);
    function TitleFontSize: Integer;
    function BodyFontSize: Integer;
    function BodyRectF: TRectF;
    function CurrentLayout: TDaisyHeroLayout;
    function TextColor(const AColors: TDaisyColors): TAlphaColor;
    function ChildrenUnion(out AUnion: TRect): Boolean;
    function DesignPos(AChild: TControl): TPoint;
    function TitleHeight(AWidth: Integer): Integer;
    function TextHeight(AWidth: Integer): Integer;
    procedure DrawImages(const ALayout: TDaisyHeroLayout; const ARect: TRect);
    procedure CenterChildren;
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); override;
    procedure Resize; override;
    procedure Loaded; override;
    procedure ChangeScale(M, D: Integer; isDpiChange: Boolean); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property Background default dbBase200;
    // The big heading
    property Title: string read FTitle write SetTitle;
    // The text under the heading
    property Body: string read FBody write SetBody;
    // Fills the hero (cover, centred) behind the content
    property Picture: TPicture read GetPicture write SetPicture;
    // hero-overlay: the neutral colour at 50% over the picture; the text switches to the neutral content colour
    property Overlay: Boolean read FOverlay write SetOverlay default False;
    // A picture shown beside the text (cover, rounded corners)
    property Figure: TPicture read GetFigure write SetFigure;
    property FigurePlacement: TDaisyHeroFigurePlacement read FFigurePlacement write SetFigurePlacement
      default hfpLeft;
    // Lays the controls that are not aligned out below the text, in the text column
    property CenterContent: Boolean read FCenterContent write SetCenterContent default False;
  end;

implementation

uses
  System.Math;

function RoundedPath(const ABounds: TRectF; ARadius: Single): TGPGraphicsPath;
begin
  Result := TGPGraphicsPath.Create;
  if ARadius > 0 then
  begin
    Result.AddArc(ABounds.Left, ABounds.Top, 2 * ARadius, 2 * ARadius, 180, 90);
    Result.AddArc(ABounds.Right - 2 * ARadius, ABounds.Top, 2 * ARadius, 2 * ARadius, 270, 90);
    Result.AddArc(ABounds.Right - 2 * ARadius, ABounds.Bottom - 2 * ARadius, 2 * ARadius, 2 * ARadius, 0, 90);
    Result.AddArc(ABounds.Left, ABounds.Bottom - 2 * ARadius, 2 * ARadius, 2 * ARadius, 90, 90);
    Result.CloseFigure;
  end
  else
    Result.AddRectangle(MakeRect(ABounds.Left, ABounds.Top, ABounds.Width, ABounds.Height));
end;

// Scales the image to fill the bounds and crops what overflows evenly
procedure DrawCover(AGraphics: TGPGraphics; AImage: TGPBitmap; const ABounds: TRectF; ARadius: Single);
var
  LPath: TGPGraphicsPath;
  LScale, LSourceWidth, LSourceHeight: Single;
begin
  LPath := RoundedPath(ABounds, ARadius);
  try
    AGraphics.SetClip(LPath);
  finally
    LPath.Free;
  end;
  AGraphics.SetInterpolationMode(InterpolationModeHighQualityBicubic);
  LScale := Max(ABounds.Width / AImage.GetWidth, ABounds.Height / AImage.GetHeight);
  LSourceWidth := ABounds.Width / LScale;
  LSourceHeight := ABounds.Height / LScale;
  AGraphics.DrawImage(AImage, MakeRect(ABounds.Left, ABounds.Top, ABounds.Width, ABounds.Height),
    (AImage.GetWidth - LSourceWidth) / 2, (AImage.GetHeight - LSourceHeight) / 2, LSourceWidth,
    LSourceHeight, UnitPixel);
  AGraphics.ResetClip;
end;

{ THeroImage }

constructor THeroImage.Create(AOnChange: TNotifyEvent);
begin
  inherited Create;
  FOnChange := AOnChange;
  FPicture := TPicture.Create;
  FPicture.OnChange := PictureChanged;
end;

destructor THeroImage.Destroy;
begin
  Release;
  FPicture.Free;
  inherited;
end;

procedure THeroImage.PictureChanged(Sender: TObject);
begin
  Release;
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure THeroImage.Release;
begin
  FreeAndNil(FImage);
  FStream := nil;
  FreeAndNil(FData);
end;

// GDI+ decodes the picture itself (and keeps its alpha); the stream has to outlive the bitmap
function THeroImage.Bitmap: TGPBitmap;
begin
  if (FImage = nil) and (FPicture.Graphic <> nil) and not FPicture.Graphic.Empty then
  begin
    FData := TMemoryStream.Create;
    FPicture.Graphic.SaveToStream(FData);
    FData.Position := 0;
    FStream := TStreamAdapter.Create(FData, soReference);
    FImage := TGPBitmap.Create(FStream);
    if FImage.GetLastStatus <> Ok then
      Release;
  end;
  Result := FImage;
end;

{ TDaisyHero }

constructor TDaisyHero.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
  Background := dbBase200;
  FBackdrop := THeroImage.Create(ImageChanged);
  FFigure := THeroImage.Create(ImageChanged);
  FDesignPos := TDictionary<TControl, TPoint>.Create;
  FPlacedPos := TDictionary<TControl, TPoint>.Create;
  FFigurePlacement := hfpLeft;
  SetBounds(Left, Top, 480, 280);
end;

destructor TDaisyHero.Destroy;
begin
  FBackdrop.Free;
  FFigure.Free;
  FDesignPos.Free;
  FPlacedPos.Free;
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

function TDaisyHero.GetPicture: TPicture;
begin
  Result := FBackdrop.Picture;
end;

function TDaisyHero.GetFigure: TPicture;
begin
  Result := FFigure.Picture;
end;

procedure TDaisyHero.SetPicture(const Value: TPicture);
begin
  FBackdrop.Picture.Assign(Value);
end;

procedure TDaisyHero.SetFigure(const Value: TPicture);
begin
  FFigure.Picture.Assign(Value);
end;

procedure TDaisyHero.SetFigurePlacement(const Value: TDaisyHeroFigurePlacement);
begin
  if FFigurePlacement <> Value then
  begin
    FFigurePlacement := Value;
    CenterChildren;
    Invalidate;
  end;
end;

procedure TDaisyHero.SetTitle(const Value: string);
begin
  if FTitle <> Value then
  begin
    FTitle := Value;
    CenterChildren;
    Invalidate;
  end;
end;

procedure TDaisyHero.SetBody(const Value: string);
begin
  if FBody <> Value then
  begin
    FBody := Value;
    CenterChildren;
    Invalidate;
  end;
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
    Invalidate;
  end;
end;

procedure TDaisyHero.ImageChanged(Sender: TObject);
begin
  CenterChildren;
  Invalidate;
end;

function TDaisyHero.TitleFontSize: Integer;
begin
  Result := Round(DaisyFontSize(SizeKind) * 2.4);
end;

function TDaisyHero.BodyFontSize: Integer;
begin
  Result := DaisyFontSize(SizeKind) + 2;
end;

function TDaisyHero.BodyRectF: TRectF;
begin
  Result := RectF(0, 0, ClientWidth, ClientHeight);
end;

function TDaisyHero.CurrentLayout: TDaisyHeroLayout;
begin
  Result := DaisyHeroLayout(BodyRectF, FFigure.Bitmap <> nil, FFigurePlacement, ScaleValue(1000) / 1000);
end;

// Over a picture with an overlay the text has to read on the dark neutral colour
function TDaisyHero.TextColor(const AColors: TDaisyColors): TAlphaColor;
begin
  if FOverlay and (FBackdrop.Bitmap <> nil) then
    Result := Theme.NeutralContent or $FF000000
  else
    Result := AColors.Text;
end;

function TDaisyHero.TitleHeight(AWidth: Integer): Integer;
begin
  Result := 0;
  if FTitle <> '' then
    Result := MeasureTextHeight(FTitle, AWidth, TitleFontSize, True);
end;

// The height of the title and the text together
function TDaisyHero.TextHeight(AWidth: Integer): Integer;
begin
  Result := TitleHeight(AWidth);
  if FBody <> '' then
  begin
    if Result > 0 then
      Inc(Result, ScaleValue(8));
    Inc(Result, MeasureTextHeight(FBody, AWidth, BodyFontSize, False));
  end;
end;

// A control that is not where this hero put it was moved by the designer or the user: that is its new position
function TDaisyHero.DesignPos(AChild: TControl): TPoint;
var
  LPlaced: TPoint;
begin
  if not FPlacedPos.TryGetValue(AChild, LPlaced) or (LPlaced <> Point(AChild.Left, AChild.Top)) then
    FDesignPos.AddOrSetValue(AChild, Point(AChild.Left, AChild.Top));
  Result := FDesignPos[AChild];
end;

function TDaisyHero.ChildrenUnion(out AUnion: TRect): Boolean;
var
  I: Integer;
  LChild: TControl;
  LPos: TPoint;
begin
  AUnion := Rect(MaxInt, MaxInt, -MaxInt, -MaxInt);
  for I := 0 to ControlCount - 1 do
  begin
    LChild := Controls[I];
    if LChild.Visible and (LChild.Align = alNone) then
    begin
      LPos := DesignPos(LChild);
      AUnion.Left := Min(AUnion.Left, LPos.X);
      AUnion.Top := Min(AUnion.Top, LPos.Y);
      AUnion.Right := Max(AUnion.Right, LPos.X + LChild.Width);
      AUnion.Bottom := Max(AUnion.Bottom, LPos.Y + LChild.Height);
    end;
  end;
  Result := AUnion.Right >= AUnion.Left;
end;

procedure TDaisyHero.DrawImages(const ALayout: TDaisyHeroLayout; const ARect: TRect);
var
  LGraphics: TGPGraphics;
  LBounds: TRectF;
  LBackdrop, LFigure: TGPBitmap;
begin
  LBackdrop := FBackdrop.Bitmap;
  LFigure := FFigure.Bitmap;
  if (LBackdrop = nil) and (LFigure = nil) then
    Exit;
  LBounds := RectF(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  LGraphics := NewGraphics;
  try
    if LBackdrop <> nil then
    begin
      DrawCover(LGraphics, LBackdrop, LBounds, ResolvedCornerRadius);
      if FOverlay then
        FillRoundRect(LGraphics, LBounds, ResolvedCornerRadius, DaisyWithAlpha(Theme.Neutral or $FF000000, 0.5));
    end;
    if (LFigure <> nil) and ALayout.HasFigure then
      DrawCover(LGraphics, LFigure, ALayout.Figure, ScaleValue(16));
  finally
    LGraphics.Free;
  end;
end;

procedure TDaisyHero.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
var
  LLayout: TDaisyHeroLayout;
  LText: TRect;
  LColor: TAlphaColor;
  LWidth, LTop, LHeight, LFlags: Integer;
  LUnion: TRect;
begin
  if (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LLayout := CurrentLayout;
  DrawImages(LLayout, ARect);
  if (FTitle = '') and (FBody = '') then
    Exit;
  LText := Rect(Round(LLayout.TextRect.Left), Round(LLayout.TextRect.Top), Round(LLayout.TextRect.Right),
    Round(LLayout.TextRect.Bottom));
  LWidth := LText.Width;
  LHeight := TextHeight(LWidth);
  if FCenterContent and ChildrenUnion(LUnion) then
    Inc(LHeight, ScaleValue(CHeroBlockGap) + LUnion.Height);
  LTop := LText.Top + (LText.Height - LHeight) div 2;
  LColor := TextColor(AColors);
  if LLayout.Centered then
    LFlags := DT_CENTER
  else
    LFlags := DT_LEFT;
  if FTitle <> '' then
  begin
    DrawText(FTitle, Rect(LText.Left, LTop, LText.Right, LTop + TitleHeight(LWidth)), LColor, TitleFontSize, True,
      LFlags or DT_TOP or DT_WORDBREAK);
    Inc(LTop, TitleHeight(LWidth) + ScaleValue(8));
  end;
  if FBody <> '' then
    DrawText(FBody, Rect(LText.Left, LTop, LText.Right, LText.Bottom), LColor, BodyFontSize, False,
      LFlags or DT_TOP or DT_WORDBREAK);
end;

// Lays the controls that are not aligned out as the last part of the text column
procedure TDaisyHero.CenterChildren;
var
  I: Integer;
  LUnion: TRect;
  LChild: TControl;
  LLayout: TDaisyHeroLayout;
  LText: TRect;
  LHeight, LDX, LDY: Integer;
  LPos: TPoint;
begin
  if not FCenterContent or FCentering or (csLoading in ComponentState) or (ControlCount = 0) or (Width <= 0) then
    Exit;
  if not ChildrenUnion(LUnion) then
    Exit;
  LLayout := CurrentLayout;
  LText := Rect(Round(LLayout.TextRect.Left), Round(LLayout.TextRect.Top), Round(LLayout.TextRect.Right),
    Round(LLayout.TextRect.Bottom));
  LHeight := TextHeight(LText.Width);
  if LHeight > 0 then
    Inc(LHeight, ScaleValue(CHeroBlockGap));
  LHeight := LHeight + LUnion.Height;
  LDY := LText.Top + (LText.Height - LHeight) div 2 + (LHeight - LUnion.Height) - LUnion.Top;
  if LLayout.Centered then
    LDX := LText.Left + (LText.Width - LUnion.Width) div 2 - LUnion.Left
  else
    LDX := LText.Left - LUnion.Left;
  FCentering := True;
  try
    for I := 0 to ControlCount - 1 do
    begin
      LChild := Controls[I];
      if LChild.Visible and (LChild.Align = alNone) then
      begin
        LPos := DesignPos(LChild);
        LChild.SetBounds(LPos.X + LDX, LPos.Y + LDY, LChild.Width, LChild.Height);
        FPlacedPos.AddOrSetValue(LChild, Point(LChild.Left, LChild.Top));
      end;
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

// The children are scaled after the hero has been resized, so lay them out again once they are final
procedure TDaisyHero.ChangeScale(M, D: Integer; isDpiChange: Boolean);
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
