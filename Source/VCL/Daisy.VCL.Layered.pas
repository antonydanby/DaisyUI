unit Daisy.VCL.Layered;

{
  Smooth rounded corners for popup windows. A window region has a hard, un-smoothed edge, so these
  windows are layered instead: the control is drawn opaque into a DIB, then the pixels near the
  corners get their coverage as per-pixel alpha.
}

interface

uses
  Winapi.Windows, System.Types, System.Math, Vcl.Controls;

// Draws AControl into a layered window, rounding the corners with a smoothed edge
procedure DaisyPresentRounded(AControl: TWinControl; ARadius: Integer);
// Marks the window painted, for a layered window that is redrawn by DaisyPresentRounded instead
procedure DaisyValidateWindow(AWnd: HWND);
// The alpha (0..255) of a pixel in a rounded rectangle of the given size
function DaisyCornerAlpha(X, Y, AWidth, AHeight, ARadius: Integer): Integer;

implementation

uses
  Daisy.VCL.Hint;

function DaisyCornerAlpha(X, Y, AWidth, AHeight, ARadius: Integer): Integer;
var
  CX, CY: Integer;
  LDX, LDY: Single;
begin
  Result := 255;
  if ARadius <= 0 then
    Exit;
  if X < ARadius then
    CX := ARadius
  else if X >= AWidth - ARadius then
    CX := AWidth - ARadius
  else
    Exit;
  if Y < ARadius then
    CY := ARadius
  else if Y >= AHeight - ARadius then
    CY := AHeight - ARadius
  else
    Exit;
  LDX := X + 0.5 - CX;
  LDY := Y + 0.5 - CY;
  Result := Round(EnsureRange(ARadius - Sqrt(LDX * LDX + LDY * LDY) + 0.5, 0, 1) * 255);
end;

procedure DaisyValidateWindow(AWnd: HWND);
var
  LPaint: TPaintStruct;
begin
  BeginPaint(AWnd, LPaint);
  EndPaint(AWnd, LPaint);
end;

procedure DaisyPresentRounded(AControl: TWinControl; ARadius: Integer);
var
  LDIB: TDaisyDIB;
  LBlend: TBlendFunction;
  LSrc, LDst: TPoint;
  LSize: TSize;
  LRect: TRect;
  LW, LH, X, Y: Integer;
  LPixel: PCardinal;
  LAlpha, LR, LG, LB: Cardinal;
begin
  if not (AControl.HandleAllocated and AControl.Visible) then
    Exit;
  LW := AControl.Width;
  LH := AControl.Height;
  ARadius := Min(ARadius, Min(LW, LH) div 2);
  LDIB := TDaisyDIB.Create(LW, LH);
  try
    AControl.PaintTo(LDIB.DC, 0, 0);
    for Y := 0 to LH - 1 do
    begin
      LPixel := PCardinal(PByte(LDIB.Bits) + Y * LW * 4);
      for X := 0 to LW - 1 do
      begin
        LAlpha := DaisyCornerAlpha(X, Y, LW, LH, ARadius);
        LR := ((LPixel^ shr 16) and $FF) * LAlpha div 255;
        LG := ((LPixel^ shr 8) and $FF) * LAlpha div 255;
        LB := (LPixel^ and $FF) * LAlpha div 255;
        LPixel^ := (LAlpha shl 24) or (LR shl 16) or (LG shl 8) or LB;
        Inc(LPixel);
      end;
    end;
    GetWindowRect(AControl.Handle, LRect);
    LDst := LRect.TopLeft;
    LSize := TSize.Create(LW, LH);
    LSrc := Point(0, 0);
    LBlend.BlendOp := AC_SRC_OVER;
    LBlend.BlendFlags := 0;
    LBlend.SourceConstantAlpha := 255;
    LBlend.AlphaFormat := AC_SRC_ALPHA;
    UpdateLayeredWindow(AControl.Handle, 0, @LDst, @LSize, LDIB.DC, @LSrc, 0, @LBlend, ULW_ALPHA);
  finally
    LDIB.Free;
  end;
end;

end.
