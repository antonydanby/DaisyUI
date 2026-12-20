unit Daisy.VCL.Divider;

{
  TDaisyDivider - a daisyUI divider: a line, or a line on each side of a caption, that separates
  content. Direction picks a horizontal line between stacked content (the default) or a vertical
  line between content side by side. Placement leaves out the leading or the trailing line.
}

interface

uses
  Winapi.Windows, System.Classes, System.Types, System.UITypes,
  Vcl.Controls, Daisy.Theme, Daisy.Dividers, Daisy.VCL.Control;

type
  TDaisyDivider = class(TDaisyControl)
  strict private
    FDirection: TDaisyDividerDirection;
    FPlacement: TDaisyDividerPlacement;
    procedure SetDirection(const Value: TDaisyDividerDirection);
    procedure SetPlacement(const Value: TDaisyDividerPlacement);
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    procedure DrawContent(const AColors: TDaisyColors; const ARect: TRect); override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Caption;
    property Direction: TDaisyDividerDirection read FDirection write SetDirection default ddVertical;
    property Placement: TDaisyDividerPlacement read FPlacement write SetPlacement default dvpCenter;
  end;

implementation

uses
  Winapi.GDIPOBJ, System.Math;

{ TDaisyDivider }

constructor TDaisyDivider.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csCaptureMouse];
  SetBounds(Left, Top, 240, 32);
end;

function TDaisyDivider.DefaultShadowSize: Integer;
begin
  Result := 0;
end;

function TDaisyDivider.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyDivider.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

function TDaisyDivider.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result.Background := TAlphaColors.Null;
  Result.Border := TAlphaColors.Null;
  Result.Text := Theme.BaseContent;
  Result.Dashed := False;
end;

procedure TDaisyDivider.SetDirection(const Value: TDaisyDividerDirection);
var
  LWidth: Integer;
begin
  if FDirection = Value then
    Exit;
  FDirection := Value;
  // a designer turning the divider round keeps its length
  if (csDesigning in ComponentState) and not (csLoading in ComponentState) then
  begin
    LWidth := Width;
    SetBounds(Left, Top, Height, LWidth);
  end;
  Invalidate;
end;

procedure TDaisyDivider.SetPlacement(const Value: TDaisyDividerPlacement);
begin
  if FPlacement <> Value then
  begin
    FPlacement := Value;
    Invalidate;
  end;
end;

procedure TDaisyDivider.DrawContent(const AColors: TDaisyColors; const ARect: TRect);
var
  LLayout: TDaisyDividerLayout;
  LGraphics: TGPGraphics;
  LLine: TAlphaColor;
  LTextWidth, LTextHeight, LFontSize: Integer;
  LText: TRect;
begin
  LFontSize := DaisyFontSize(SizeKind);
  LTextWidth := 0;
  LTextHeight := 0;
  if Caption <> '' then
  begin
    LTextWidth := MeasureTextWidth(Caption, LFontSize, False) + 2;
    LTextHeight := MeasureTextHeight(Caption, LTextWidth, LFontSize, False);
  end;
  LLayout := DaisyDividerLayout(RectF(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom), FDirection, FPlacement,
    LTextWidth, LTextHeight, ScaleValue(CDividerGap), ScaleValue(CDividerThickness));

  if Variant = dvDefault then
    LLine := DaisyWithAlpha(Theme.BaseContent, 0.1)
  else
    LLine := DaisyVariantPalette(Theme, Variant).Fill;
  LGraphics := NewGraphics;
  try
    if not LLayout.Line1.IsEmpty then
      FillRoundRect(LGraphics, LLayout.Line1, ScaleValue(CDividerThickness) / 2, LLine);
    if not LLayout.Line2.IsEmpty then
      FillRoundRect(LGraphics, LLayout.Line2, ScaleValue(CDividerThickness) / 2, LLine);
  finally
    LGraphics.Free;
  end;

  if Caption <> '' then
  begin
    LText := Rect(Floor(LLayout.Text.Left), Floor(LLayout.Text.Top), Ceil(LLayout.Text.Right), Ceil(LLayout.Text.Bottom));
    DrawText(Caption, LText, AColors.Text, LFontSize, False, DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end;
end;

end.
