unit Daisy.FMX.Hero;

{
  TDaisyFmxHero - a daisyUI hero: a large banner with a title, text, an optional figure and any
  controls (such as a call-to-action button) placed on it. It can show a picture behind them
  (cover, centred) with an optional overlay (hero-overlay) so the text stays readable.

  The title and text are drawn by the hero. When CenterContent is on, the controls that are not
  aligned are laid out below the text, so the title, text and buttons read as one block.
}

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme,
  Daisy.Heroes, Daisy.FMX.Control;

type
  TDaisyFmxHero = class(TDaisyControl)
  strict private
    FPicture: TBitmap;
    FFigure: TBitmap;
    FFigureCache: TBitmap;
    FFigurePlacement: TDaisyHeroFigurePlacement;
    FTitle: string;
    FBody: string;
    FOverlay: Boolean;
    FCenterContent: Boolean;
    FCentering: Boolean;
    procedure SetPicture(const Value: TBitmap);
    procedure SetFigure(const Value: TBitmap);
    procedure SetFigurePlacement(const Value: TDaisyHeroFigurePlacement);
    procedure SetTitle(const Value: string);
    procedure SetBody(const Value: string);
    procedure SetOverlay(const Value: Boolean);
    procedure SetCenterContent(const Value: Boolean);
    procedure PictureChanged(Sender: TObject);
    procedure FigureChanged(Sender: TObject);
    function TitleFontSize: Integer;
    function BodyFontSize: Integer;
    function CurrentLayout: TDaisyHeroLayout;
    function TextColor(const AColors: TDaisyColors): TAlphaColor;
    function ChildrenUnion(out AUnion: TRectF): Boolean;
    function TitleHeight(AWidth: Single): Single;
    function TextHeight(AWidth: Single): Single;
    procedure DrawFigure(const ARect: TRectF);
    procedure CenterChildren;
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRectF); override;
    procedure Resize; override;
    procedure Loaded; override;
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
    property Picture: TBitmap read FPicture write SetPicture;
    // hero-overlay: the neutral colour at 50% over the picture; the text switches to the neutral content colour
    property Overlay: Boolean read FOverlay write SetOverlay default False;
    // A picture shown beside the text (cover, rounded corners)
    property Figure: TBitmap read FFigure write SetFigure;
    property FigurePlacement: TDaisyHeroFigurePlacement read FFigurePlacement write SetFigurePlacement
      default hfpLeft;
    // Lays the controls that are not aligned out below the text, in the text column
    property CenterContent: Boolean read FCenterContent write SetCenterContent default False;
  end;

implementation

uses
  System.Math, FMX.Objects;

const
  CTitleGap = 8;
  CFigureRadius = 16;

{ TDaisyFmxHero }

constructor TDaisyFmxHero.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Background := dbBase200;
  FPicture := TBitmap.Create;
  FPicture.OnChange := PictureChanged;
  FFigure := TBitmap.Create;
  FFigure.OnChange := FigureChanged;
  FFigurePlacement := hfpLeft;
  SetBounds(Position.X, Position.Y, 480, 280);
end;

destructor TDaisyFmxHero.Destroy;
begin
  FFigureCache.Free;
  FFigure.Free;
  FPicture.Free;
  inherited;
end;

function TDaisyFmxHero.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

function TDaisyFmxHero.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyFmxHero.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyFmxHero.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result.Background := DaisyBaseColor(Theme, Background);
  Result.Border := TAlphaColors.Null;
  Result.Text := Theme.BaseContent;
  Result.Dashed := False;
end;

procedure TDaisyFmxHero.SetPicture(const Value: TBitmap);
begin
  FPicture.Assign(Value);
end;

procedure TDaisyFmxHero.SetFigure(const Value: TBitmap);
begin
  FFigure.Assign(Value);
end;

procedure TDaisyFmxHero.SetFigurePlacement(const Value: TDaisyHeroFigurePlacement);
begin
  if FFigurePlacement <> Value then
  begin
    FFigurePlacement := Value;
    CenterChildren;
    Repaint;
  end;
end;

procedure TDaisyFmxHero.SetTitle(const Value: string);
begin
  if FTitle <> Value then
  begin
    FTitle := Value;
    CenterChildren;
    Repaint;
  end;
end;

procedure TDaisyFmxHero.SetBody(const Value: string);
begin
  if FBody <> Value then
  begin
    FBody := Value;
    CenterChildren;
    Repaint;
  end;
end;

procedure TDaisyFmxHero.SetOverlay(const Value: Boolean);
begin
  if FOverlay <> Value then
  begin
    FOverlay := Value;
    Repaint;
  end;
end;

procedure TDaisyFmxHero.SetCenterContent(const Value: Boolean);
begin
  if FCenterContent <> Value then
  begin
    FCenterContent := Value;
    CenterChildren;
    Repaint;
  end;
end;

procedure TDaisyFmxHero.PictureChanged(Sender: TObject);
begin
  Repaint;
end;

procedure TDaisyFmxHero.FigureChanged(Sender: TObject);
begin
  FreeAndNil(FFigureCache);
  CenterChildren;
  Repaint;
end;

function TDaisyFmxHero.TitleFontSize: Integer;
begin
  Result := Round(DaisyFontSize(SizeKind) * 2.4);
end;

function TDaisyFmxHero.BodyFontSize: Integer;
begin
  Result := DaisyFontSize(SizeKind) + 2;
end;

function TDaisyFmxHero.CurrentLayout: TDaisyHeroLayout;
begin
  Result := DaisyHeroLayout(RectF(0, 0, Width, Height), not FFigure.IsEmpty, FFigurePlacement, 1);
end;

// Over a picture with an overlay the text has to read on the dark neutral colour
function TDaisyFmxHero.TextColor(const AColors: TDaisyColors): TAlphaColor;
begin
  if FOverlay and not FPicture.IsEmpty then
    Result := Theme.NeutralContent or $FF000000
  else
    Result := AColors.Text;
end;

function TDaisyFmxHero.TitleHeight(AWidth: Single): Single;
begin
  Result := 0;
  if FTitle <> '' then
    Result := MeasureTextHeight(FTitle, AWidth, TitleFontSize, True);
end;

// The height of the title and the text together
function TDaisyFmxHero.TextHeight(AWidth: Single): Single;
begin
  Result := TitleHeight(AWidth);
  if FBody <> '' then
  begin
    if Result > 0 then
      Result := Result + CTitleGap;
    Result := Result + MeasureTextHeight(FBody, AWidth, BodyFontSize, False);
  end;
end;

function TDaisyFmxHero.ChildrenUnion(out AUnion: TRectF): Boolean;
var
  I: Integer;
  LChild: TControl;
begin
  AUnion := RectF(MaxSingle, MaxSingle, -MaxSingle, -MaxSingle);
  for I := 0 to ControlsCount - 1 do
  begin
    LChild := Controls[I];
    if LChild.Visible and (LChild.Align = TAlignLayout.None) then
    begin
      AUnion.Left := Min(AUnion.Left, LChild.Position.X);
      AUnion.Top := Min(AUnion.Top, LChild.Position.Y);
      AUnion.Right := Max(AUnion.Right, LChild.Position.X + LChild.Width);
      AUnion.Bottom := Max(AUnion.Bottom, LChild.Position.Y + LChild.Height);
    end;
  end;
  Result := AUnion.Right >= AUnion.Left;
end;

// The figure is cropped to cover its rectangle once, then painted as a bitmap brush so the corners can be rounded
procedure TDaisyFmxHero.DrawFigure(const ARect: TRectF);
var
  LScale, LCover: Single;
  LWidth, LHeight: Integer;
  LSource: TRectF;
  LBrush: TBrush;
begin
  LScale := Canvas.Scale;
  LWidth := Max(1, Round(ARect.Width * LScale));
  LHeight := Max(1, Round(ARect.Height * LScale));
  if (FFigureCache = nil) or (FFigureCache.Width <> LWidth) or (FFigureCache.Height <> LHeight) then
  begin
    FFigureCache.Free;
    FFigureCache := TBitmap.Create(LWidth, LHeight);
    LCover := Max(LWidth / FFigure.Width, LHeight / FFigure.Height);
    LSource := RectF(0, 0, LWidth / LCover, LHeight / LCover);
    LSource.Offset((FFigure.Width - LSource.Width) / 2, (FFigure.Height - LSource.Height) / 2);
    if FFigureCache.Canvas.BeginScene then
      try
        FFigureCache.Canvas.Clear(TAlphaColors.Null);
        FFigureCache.Canvas.DrawBitmap(FFigure, LSource, RectF(0, 0, LWidth, LHeight), 1, False);
      finally
        FFigureCache.Canvas.EndScene;
      end;
  end;
  LBrush := TBrush.Create(TBrushKind.Bitmap, TAlphaColors.White);
  try
    LBrush.Bitmap.Bitmap.Assign(FFigureCache);
    LBrush.Bitmap.WrapMode := TWrapMode.TileStretch;
    Canvas.FillRect(ARect, CFigureRadius, CFigureRadius, AllCorners, AbsoluteOpacity, LBrush);
  finally
    LBrush.Free;
  end;
end;

procedure TDaisyFmxHero.DrawContent(const AColors: TDaisyColors; const ARect: TRectF);
var
  LLayout: TDaisyHeroLayout;
  LText: TRectF;
  LColor: TAlphaColor;
  LScale, LSourceWidth: Single;
  LSource: TRectF;
  LHeight, LTop, LTitleHeight: Single;
  LAlign: TTextAlign;
  LUnion: TRectF;
begin
  if (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  LLayout := CurrentLayout;
  if not FPicture.IsEmpty then
  begin
    // cover: scale to fill, crop what overflows evenly
    LScale := Max(ARect.Width / FPicture.Width, ARect.Height / FPicture.Height);
    LSource := RectF(0, 0, ARect.Width / LScale, ARect.Height / LScale);
    LSource.Offset((FPicture.Width - LSource.Width) / 2, (FPicture.Height - LSource.Height) / 2);
    Canvas.DrawBitmap(FPicture, LSource, ARect, AbsoluteOpacity, False);
    if FOverlay then
      FillRound(ARect, 0, DaisyWithAlpha(Theme.Neutral or $FF000000, 0.5));
  end;
  if LLayout.HasFigure then
    DrawFigure(LLayout.Figure);
  if (FTitle = '') and (FBody = '') then
    Exit;
  LText := LLayout.TextRect;
  LSourceWidth := LText.Width;
  LHeight := TextHeight(LSourceWidth);
  if FCenterContent and ChildrenUnion(LUnion) then
    LHeight := LHeight + CHeroBlockGap + LUnion.Height;
  LTop := LText.Top + (LText.Height - LHeight) / 2;
  LColor := TextColor(AColors);
  if LLayout.Centered then
    LAlign := TTextAlign.Center
  else
    LAlign := TTextAlign.Leading;
  if FTitle <> '' then
  begin
    LTitleHeight := TitleHeight(LSourceWidth);
    DrawText(FTitle, RectF(LText.Left, LTop, LText.Right, LTop + LTitleHeight), LColor, TitleFontSize, True,
      LAlign, TTextAlign.Leading, True);
    LTop := LTop + LTitleHeight + CTitleGap;
  end;
  if FBody <> '' then
    DrawText(FBody, RectF(LText.Left, LTop, LText.Right, LText.Bottom), LColor, BodyFontSize, False, LAlign,
      TTextAlign.Leading, True);
end;

// Lays the controls that are not aligned out as the last part of the text column
procedure TDaisyFmxHero.CenterChildren;
var
  I: Integer;
  LUnion: TRectF;
  LChild: TControl;
  LLayout: TDaisyHeroLayout;
  LHeight, LDX, LDY: Single;
begin
  if not FCenterContent or FCentering or (csLoading in ComponentState) or (ControlsCount = 0) or (Width <= 0) then
    Exit;
  if not ChildrenUnion(LUnion) then
    Exit;
  LLayout := CurrentLayout;
  LHeight := TextHeight(LLayout.TextRect.Width);
  if LHeight > 0 then
    LHeight := LHeight + CHeroBlockGap;
  LHeight := LHeight + LUnion.Height;
  LDY := Round(LLayout.TextRect.Top + (LLayout.TextRect.Height - LHeight) / 2 + (LHeight - LUnion.Height) -
    LUnion.Top);
  if LLayout.Centered then
    LDX := Round(LLayout.TextRect.Left + (LLayout.TextRect.Width - LUnion.Width) / 2 - LUnion.Left)
  else
    LDX := Round(LLayout.TextRect.Left - LUnion.Left);
  if (LDX = 0) and (LDY = 0) then
    Exit;
  FCentering := True;
  try
    for I := 0 to ControlsCount - 1 do
    begin
      LChild := Controls[I];
      if LChild.Visible and (LChild.Align = TAlignLayout.None) then
        LChild.Position.Point := PointF(LChild.Position.X + LDX, LChild.Position.Y + LDY);
    end;
  finally
    FCentering := False;
  end;
end;

procedure TDaisyFmxHero.Resize;
begin
  inherited;
  CenterChildren;
end;

procedure TDaisyFmxHero.Loaded;
begin
  inherited;
  CenterChildren;
end;

end.
