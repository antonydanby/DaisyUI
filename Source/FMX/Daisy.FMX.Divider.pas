unit Daisy.FMX.Divider;

{
  TDaisyFmxDivider - a daisyUI divider: a line, or a line on each side of a caption, that separates
  content. Direction picks a horizontal line between stacked content (the default) or a vertical
  line between content side by side. Placement leaves out the leading or the trailing line.
}

interface

uses
  System.Classes, System.Types, System.UITypes, FMX.Types, FMX.Controls, Daisy.Theme, Daisy.Dividers,
  Daisy.FMX.Control;

type
  TDaisyFmxDivider = class(TDaisyControl)
  strict private
    FText: string;
    FDirection: TDaisyDividerDirection;
    FPlacement: TDaisyDividerPlacement;
    procedure SetText(const Value: string);
    procedure SetDirection(const Value: TDaisyDividerDirection);
    procedure SetPlacement(const Value: TDaisyDividerPlacement);
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRectF); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Text: string read FText write SetText;
    property Direction: TDaisyDividerDirection read FDirection write SetDirection default ddVertical;
    property Placement: TDaisyDividerPlacement read FPlacement write SetPlacement default dvpCenter;
  end;

implementation

uses
  System.Math;

{ TDaisyFmxDivider }

constructor TDaisyFmxDivider.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetBounds(Position.X, Position.Y, 240, 32);
end;

function TDaisyFmxDivider.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

function TDaisyFmxDivider.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyFmxDivider.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyFmxDivider.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result.Background := TAlphaColors.Null;
  Result.Border := TAlphaColors.Null;
  Result.Text := Theme.BaseContent;
  Result.Dashed := False;
end;

procedure TDaisyFmxDivider.SetText(const Value: string);
begin
  if FText <> Value then
  begin
    FText := Value;
    Repaint;
  end;
end;

procedure TDaisyFmxDivider.SetDirection(const Value: TDaisyDividerDirection);
var
  LWidth: Single;
begin
  if FDirection = Value then
    Exit;
  FDirection := Value;
  // a designer turning the divider round keeps its length
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) then
  begin
    LWidth := Width;
    SetBounds(Position.X, Position.Y, Height, LWidth);
  end;
  Repaint;
end;

procedure TDaisyFmxDivider.SetPlacement(const Value: TDaisyDividerPlacement);
begin
  if FPlacement <> Value then
  begin
    FPlacement := Value;
    Repaint;
  end;
end;

procedure TDaisyFmxDivider.DrawContent(const AColors: TDaisyColors; const ARect: TRectF);
var
  LLayout: TDaisyDividerLayout;
  LLine: TAlphaColor;
  LTextWidth, LTextHeight: Single;
  LFontSize: Integer;
begin
  LFontSize := DaisyFontSize(SizeKind);
  LTextWidth := 0;
  LTextHeight := 0;
  if FText <> '' then
  begin
    LTextWidth := MeasureTextWidth(FText, LFontSize, False) + 2;
    LTextHeight := MeasureTextHeight(FText, LTextWidth, LFontSize, False);
  end;
  LLayout := DaisyDividerLayout(ARect, FDirection, FPlacement, LTextWidth, LTextHeight, CDividerGap,
    CDividerThickness);

  if Variant = dvDefault then
    LLine := DaisyWithAlpha(Theme.BaseContent, 0.1)
  else
    LLine := DaisyVariantPalette(Theme, Variant).Fill;
  if not LLayout.Line1.IsEmpty then
    FillRound(LLayout.Line1, CDividerThickness / 2, LLine);
  if not LLayout.Line2.IsEmpty then
    FillRound(LLayout.Line2, CDividerThickness / 2, LLine);

  if FText <> '' then
    DrawText(FText, LLayout.Text, AColors.Text, LFontSize, False, TTextAlign.Center, TTextAlign.Center, False);
end;

end.
