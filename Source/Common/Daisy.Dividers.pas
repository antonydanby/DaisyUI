unit Daisy.Dividers;

{
  Layout of the daisyUI divider: a line on each side of a caption, 16 px away from it.
  Framework neutral; the VCL and FMX dividers only draw what this works out.
}

interface

uses
  System.Types, System.Math;

type
  // daisyUI names: the default divider is a horizontal line between stacked content
  // (ddVertical), divider-horizontal is a vertical line between content side by side
  TDaisyDividerDirection = (ddVertical, ddHorizontal);

  // divider-start / default / divider-end: which line is left out
  TDaisyDividerPlacement = (dvpCenter, dvpStart, dvpEnd);

  TDaisyDividerLayout = record
    Line1, Line2: TRectF; // empty when there is no such line
    Text: TRectF;
  end;

const
  CDividerGap = 16;
  CDividerThickness = 2;

// ABounds is the whole control; ATextWidth / ATextHeight are 0 for a divider without a caption.
// AGap and AThickness are in the same units as ABounds.
function DaisyDividerLayout(const ABounds: TRectF; ADirection: TDaisyDividerDirection;
  APlacement: TDaisyDividerPlacement; ATextWidth, ATextHeight, AGap, AThickness: Single): TDaisyDividerLayout;

implementation

function DaisyDividerLayout(const ABounds: TRectF; ADirection: TDaisyDividerDirection;
  APlacement: TDaisyDividerPlacement; ATextWidth, ATextHeight, AGap, AThickness: Single): TDaisyDividerLayout;
var
  LStart, LEnd, LCross, LTextStart, LTextExtent: Single;
  LFirst, LSecond: TPointF; // line extents along the main axis
  LHasFirst, LHasSecond: Boolean;

  function Along(AFrom, ATo: Single): TRectF;
  begin
    if ADirection = ddVertical then
      Result := RectF(AFrom, LCross - AThickness / 2, ATo, LCross + AThickness / 2)
    else
      Result := RectF(LCross - AThickness / 2, AFrom, LCross + AThickness / 2, ATo);
  end;

begin
  Result := Default(TDaisyDividerLayout);
  if ADirection = ddVertical then
  begin
    LStart := ABounds.Left;
    LEnd := ABounds.Right;
    LCross := (ABounds.Top + ABounds.Bottom) / 2;
    LTextExtent := ATextWidth;
  end
  else
  begin
    LStart := ABounds.Top;
    LEnd := ABounds.Bottom;
    LCross := (ABounds.Left + ABounds.Right) / 2;
    LTextExtent := ATextHeight;
  end;

  if LTextExtent <= 0 then
  begin
    Result.Line1 := Along(LStart, LEnd);
    Exit;
  end;

  LTextExtent := Min(LTextExtent, Max(0, LEnd - LStart));
  case APlacement of
    dvpStart: LTextStart := LStart;
    dvpEnd: LTextStart := LEnd - LTextExtent;
  else
    LTextStart := LStart + (LEnd - LStart - LTextExtent) / 2;
  end;

  LHasFirst := (APlacement <> dvpStart) and (LTextStart - AGap > LStart);
  LHasSecond := (APlacement <> dvpEnd) and (LTextStart + LTextExtent + AGap < LEnd);
  LFirst := PointF(LStart, LTextStart - AGap);
  LSecond := PointF(LTextStart + LTextExtent + AGap, LEnd);
  if LHasFirst then
    Result.Line1 := Along(LFirst.X, LFirst.Y);
  if LHasSecond then
    Result.Line2 := Along(LSecond.X, LSecond.Y);

  if ADirection = ddVertical then
    Result.Text := RectF(LTextStart, LCross - ATextHeight / 2, LTextStart + LTextExtent, LCross + ATextHeight / 2)
  else
    Result.Text := RectF(LCross - ATextWidth / 2, LTextStart, LCross + ATextWidth / 2, LTextStart + LTextExtent);
end;

end.
