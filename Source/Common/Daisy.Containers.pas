unit Daisy.Containers;

interface

uses
  System.Types, System.Math;

type
  TDaisyJoinDirection = (jdHorizontal, jdVertical);
  TDaisyCorner = (dcTopLeft, dcTopRight, dcBottomLeft, dcBottomRight);
  TDaisyCorners = set of TDaisyCorner;

const
  DaisyAllCorners = [dcTopLeft, dcTopRight, dcBottomLeft, dcBottomRight];

function DaisyJoinCorners(AIndex, ACount: Integer; AVertical, ARTL: Boolean): TDaisyCorners;
function DaisyScrollThumb(AStart, ALength, AViewport, AExtent, APosition,
  AMinThumb: Single): TPointF;
function DaisyScrollPosition(APointer, AGrab, AStart, ALength, AThumb,
  AViewport, AExtent: Single): Single;

implementation

function DaisyJoinCorners(AIndex, ACount: Integer; AVertical, ARTL: Boolean): TDaisyCorners;
begin
  Result := [];
  if ACount <= 1 then
    Exit(DaisyAllCorners);
  if AVertical then
  begin
    if AIndex = 0 then
      Result := [dcTopLeft, dcTopRight];
    if AIndex = ACount - 1 then
      Result := [dcBottomLeft, dcBottomRight];
  end
  else
  begin
    if ARTL then
      AIndex := ACount - 1 - AIndex;
    if AIndex = 0 then
      Result := [dcTopLeft, dcBottomLeft];
    if AIndex = ACount - 1 then
      Result := [dcTopRight, dcBottomRight];
  end;
end;

function DaisyScrollThumb(AStart, ALength, AViewport, AExtent, APosition,
  AMinThumb: Single): TPointF;
var
  LThumb, LOffset: Single;
begin
  LThumb := ALength;
  LOffset := 0;
  if (AExtent > AViewport) and (AExtent > 0) then
  begin
    LThumb := Min(ALength, Max(AMinThumb, ALength * AViewport / AExtent));
    LOffset := (ALength - LThumb) * EnsureRange(APosition / (AExtent - AViewport), 0, 1);
  end;
  Result := PointF(AStart + LOffset, AStart + LOffset + LThumb);
end;

function DaisyScrollPosition(APointer, AGrab, AStart, ALength, AThumb,
  AViewport, AExtent: Single): Single;
begin
  Result := 0;
  if ALength > AThumb then
    Result := EnsureRange((APointer - AGrab - AStart) / (ALength - AThumb), 0, 1) *
      Max(0, AExtent - AViewport);
end;

end.
