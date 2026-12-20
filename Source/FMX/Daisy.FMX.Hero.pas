unit Daisy.FMX.Hero;

{
  TDaisyFmxHero - a daisyUI hero: a large banner that holds a headline, a call to action and any
  other controls. It can show a picture behind them (cover, centred) with an optional dark overlay
  (hero-overlay) so the text stays readable, and it can keep its content centred as it is resized.
}

interface

uses
  System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme,
  Daisy.FMX.Control;

type
  TDaisyFmxHero = class(TDaisyControl)
  strict private
    FPicture: TBitmap;
    FOverlay: Boolean;
    FCenterContent: Boolean;
    FCentering: Boolean;
    procedure SetPicture(const Value: TBitmap);
    procedure SetOverlay(const Value: Boolean);
    procedure SetCenterContent(const Value: Boolean);
    procedure PictureChanged(Sender: TObject);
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
    // Fills the hero (cover, centred) behind the content
    property Picture: TBitmap read FPicture write SetPicture;
    // hero-overlay: the neutral colour at 50% over the picture
    property Overlay: Boolean read FOverlay write SetOverlay default False;
    // Keeps the controls that are not aligned centred in the hero
    property CenterContent: Boolean read FCenterContent write SetCenterContent default False;
  end;

implementation

uses
  System.Math;

{ TDaisyFmxHero }

constructor TDaisyFmxHero.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Background := dbBase200;
  FPicture := TBitmap.Create;
  FPicture.OnChange := PictureChanged;
  SetBounds(Position.X, Position.Y, 480, 280);
end;

destructor TDaisyFmxHero.Destroy;
begin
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
  end;
end;

procedure TDaisyFmxHero.PictureChanged(Sender: TObject);
begin
  Repaint;
end;

procedure TDaisyFmxHero.DrawContent(const AColors: TDaisyColors; const ARect: TRectF);
var
  LScale: Single;
  LSource: TRectF;
begin
  if FPicture.IsEmpty or (ARect.Width <= 0) or (ARect.Height <= 0) then
    Exit;
  // cover: scale to fill, crop what overflows evenly
  LScale := Max(ARect.Width / FPicture.Width, ARect.Height / FPicture.Height);
  LSource := RectF(0, 0, ARect.Width / LScale, ARect.Height / LScale);
  LSource.Offset((FPicture.Width - LSource.Width) / 2, (FPicture.Height - LSource.Height) / 2);
  Canvas.DrawBitmap(FPicture, LSource, ARect, AbsoluteOpacity, False);
  if FOverlay then
    FillRound(ARect, 0, DaisyWithAlpha(Theme.Neutral or $FF000000, 0.5));
end;

procedure TDaisyFmxHero.CenterChildren;
var
  I: Integer;
  LUnion: TRectF;
  LChild: TControl;
  LDX, LDY: Single;
begin
  if not FCenterContent or FCentering or (csLoading in ComponentState) or (ControlsCount = 0) then
    Exit;
  LUnion := RectF(MaxSingle, MaxSingle, -MaxSingle, -MaxSingle);
  for I := 0 to ControlsCount - 1 do
  begin
    LChild := Controls[I];
    if LChild.Visible and (LChild.Align = TAlignLayout.None) then
    begin
      LUnion.Left := Min(LUnion.Left, LChild.Position.X);
      LUnion.Top := Min(LUnion.Top, LChild.Position.Y);
      LUnion.Right := Max(LUnion.Right, LChild.Position.X + LChild.Width);
      LUnion.Bottom := Max(LUnion.Bottom, LChild.Position.Y + LChild.Height);
    end;
  end;
  if LUnion.Right < LUnion.Left then
    Exit;
  LDX := Round((Width - LUnion.Width) / 2 - LUnion.Left);
  LDY := Round((Height - LUnion.Height) / 2 - LUnion.Top);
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
