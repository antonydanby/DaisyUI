unit Daisy.Aura;

{
  The daisyUI "aura": a coloured light that circles (or pulses around) a card or a button.

  Framework neutral. TDaisyAuraRenderer turns the aura into a premultiplied BGRA pixel buffer that
  the VCL (GDI+ bitmap) and FMX (TBitmap) controls simply draw behind their body. The aura
  is made of three layers, as in the daisyUI CSS: a conic gradient ring around the body, a
  slightly blurred copy of it and a wide, fainter blurred copy.
}

interface

uses
  System.SysUtils, System.Types, System.Math, System.UITypes;

type
  TDaisyAuraKind = (akNone, akDefault, akDual, akRainbow, akHolo, akGold, akSilver, akGlow);

  // The ring thickness: aura-xs ... aura-xl
  TDaisyAuraSize = (azXS, azSM, azMD, azLG, azXL);

const
  // Reach of the blurred glow beyond the ring, in logical pixels
  CAuraGlowExtent = 14;

// Ring thickness in logical pixels
function DaisyAuraPad(ASize: TDaisyAuraSize): Integer;
// Seconds for one turn (or pulse) of the aura
function DaisyAuraPeriod(AKind: TDaisyAuraKind): Double;
// Space the aura needs around the body of the control, in logical pixels
function DaisyAuraMargin(AKind: TDaisyAuraKind; ASize: TDaisyAuraSize): Integer;

type
  TAuraPixel = record
    Index: Integer;
    Dist: Single;   // signed distance outside the ring (negative inside it)
    Body: Single;   // coverage of the area outside the body
    Turn: Single;   // clockwise position round the centre, 0..1 from the top
    Radial: Single; // distance from the centre relative to the closest corner
  end;

  TAuraSwatch = record
    R, G, B, A: Single;
  end;

  TDaisyAuraRenderer = class
  strict private
    FWidth, FHeight: Integer;
    FBits: TArray<Cardinal>;
    FPixels: TArray<TAuraPixel>;
    FGeoKey: string;
    FLut: TArray<TAuraSwatch>;
    FLutKey: string;
    procedure BuildGeometry(const ABody: TRectF; ARadius, APad, AGlow: Single);
    procedure BuildLut(AKind: TDaisyAuraKind; AColor: TAlphaColor);
  public
    // ABody, ARadius, APad and AGlow are in pixels of the buffer (already scaled)
    procedure Render(AWidth, AHeight: Integer; const ABody: TRectF; ARadius, APad, AGlow, AScale: Single;
      AKind: TDaisyAuraKind; AColor, ABackColor: TAlphaColor; ATime, ADuration: Double);
    function Bits: Pointer;
    property Width: Integer read FWidth;
    property Height: Integer read FHeight;
  end;

implementation

const
  CLutSize = 720;
  CErfcSteps = 64;
  CErfcRange = 5;

type
  TStop = record
    L, C, H: Single;
  end;

var
  GErfc: TArray<Single>;

function DaisyAuraPad(ASize: TDaisyAuraSize): Integer;
const
  Pads: array[TDaisyAuraSize] of Integer = (0, 1, 2, 3, 4);
begin
  Result := Pads[ASize];
end;

function DaisyAuraPeriod(AKind: TDaisyAuraKind): Double;
begin
  if AKind = akHolo then
    Result := 20
  else
    Result := 6;
end;

function DaisyAuraMargin(AKind: TDaisyAuraKind; ASize: TDaisyAuraSize): Integer;
begin
  if AKind = akNone then
    Result := 0
  else
    Result := DaisyAuraPad(ASize) + CAuraGlowExtent;
end;

// Abramowitz & Stegun 7.1.26
function ErfApprox(X: Double): Double;
const
  P = 0.3275911;
  A1 = 0.254829592;
  A2 = -0.284496736;
  A3 = 1.421413741;
  A4 = -1.453152027;
  A5 = 1.061405429;
var
  T, Y: Double;
begin
  T := 1 / (1 + P * Abs(X));
  Y := 1 - (((((A5 * T + A4) * T) + A3) * T + A2) * T + A1) * T * Exp(-X * X);
  if X < 0 then
    Result := -Y
  else
    Result := Y;
end;

procedure BuildErfc;
var
  I: Integer;
  LX: Double;
begin
  // 1 - Phi(x): how much of a blurred edge lies beyond a point X standard deviations out
  SetLength(GErfc, 2 * CErfcRange * CErfcSteps + 1);
  for I := 0 to High(GErfc) do
  begin
    LX := (I - CErfcRange * CErfcSteps) / CErfcSteps;
    GErfc[I] := 0.5 * (1 - ErfApprox(LX / Sqrt(2)));
  end;
end;

// Fraction of a blurred shape that covers a point ADist outside its edge
function EdgeCoverage(ADist, ASigma: Single): Single;
var
  LPos: Single;
  LIndex: Integer;
begin
  LPos := (ADist / ASigma + CErfcRange) * CErfcSteps;
  if LPos <= 0 then
    Exit(1);
  if LPos >= High(GErfc) then
    Exit(0);
  LIndex := Trunc(LPos);
  Result := GErfc[LIndex] + (GErfc[LIndex + 1] - GErfc[LIndex]) * (LPos - LIndex);
end;

function Clamp01(AValue: Single): Single; inline;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 1 then
    Result := 1
  else
    Result := AValue;
end;

function Smooth(AValue: Single): Single;
begin
  AValue := Clamp01(AValue);
  Result := AValue * AValue * (3 - 2 * AValue);
end;

function Gamma(AValue: Single): Single;
begin
  if AValue <= 0.0031308 then
    Result := 12.92 * AValue
  else
    Result := 1.055 * Power(AValue, 1 / 2.4) - 0.055;
end;

function OkLabToSwatch(L, A, B, AAlpha: Single): TAuraSwatch;
var
  LL, LM, LS: Single;
begin
  LL := L + 0.3963377774 * A + 0.2158037573 * B;
  LM := L - 0.1055613458 * A - 0.0638541728 * B;
  LS := L - 0.0894841775 * A - 1.2914855480 * B;
  LL := LL * LL * LL;
  LM := LM * LM * LM;
  LS := LS * LS * LS;
  Result.R := Clamp01(Gamma(4.0767416621 * LL - 3.3077115913 * LM + 0.2309699292 * LS));
  Result.G := Clamp01(Gamma(-1.2684380046 * LL + 2.6097574011 * LM - 0.3413193965 * LS));
  Result.B := Clamp01(Gamma(-0.0041960863 * LL - 0.7034186147 * LM + 1.7076147010 * LS));
  Result.A := AAlpha;
end;

function OkLchToSwatch(L, C, H, AAlpha: Single): TAuraSwatch;
begin
  Result := OkLabToSwatch(L, C * Cos(DegToRad(H)), C * Sin(DegToRad(H)), AAlpha);
end;

// Even stops over one period, blended in OKLab like the CSS gradients
function StopsAt(const AStops: array of TStop; AFraction: Single): TAuraSwatch;
var
  LPos, LFrac: Single;
  LIndex: Integer;
  L0, A0, B0, L1, A1, B1: Single;
begin
  LPos := AFraction * High(AStops);
  LIndex := Min(Trunc(LPos), High(AStops) - 1);
  LFrac := LPos - LIndex;
  L0 := AStops[LIndex].L;
  A0 := AStops[LIndex].C * Cos(DegToRad(AStops[LIndex].H));
  B0 := AStops[LIndex].C * Sin(DegToRad(AStops[LIndex].H));
  L1 := AStops[LIndex + 1].L;
  A1 := AStops[LIndex + 1].C * Cos(DegToRad(AStops[LIndex + 1].H));
  B1 := AStops[LIndex + 1].C * Sin(DegToRad(AStops[LIndex + 1].H));
  Result := OkLabToSwatch(L0 + (L1 - L0) * LFrac, A0 + (A1 - A0) * LFrac, B0 + (B1 - B0) * LFrac, 1);
end;

function Stop(L, C, H: Single): TStop;
begin
  Result.L := L;
  Result.C := C;
  Result.H := H;
end;

function Swatch(AColor: TAlphaColor; AAlpha: Single): TAuraSwatch;
begin
  Result.R := TAlphaColorRec(AColor).R / 255;
  Result.G := TAlphaColorRec(AColor).G / 255;
  Result.B := TAlphaColorRec(AColor).B / 255;
  Result.A := AAlpha;
end;

{ TDaisyAuraRenderer }

procedure TDaisyAuraRenderer.BuildLut(AKind: TDaisyAuraKind; AColor: TAlphaColor);
var
  LKey: string;
  I: Integer;
  T, U, LAlpha: Single;
  LHolo, LGold, LSilver: array of TStop;
begin
  LKey := Format('%d/%x', [Ord(AKind), Cardinal(AColor)]);
  if (LKey = FLutKey) and (Length(FLut) = CLutSize) then
    Exit;
  FLutKey := LKey;
  SetLength(FLut, CLutSize);
  LHolo := [Stop(0.82, 0.17, 327), Stop(0.75, 0.12, 274), Stop(0.82, 0.11, 191),
    Stop(0.91, 0.11, 105), Stop(0.88, 0.08, 68), Stop(0.82, 0.17, 327)];
  LGold := [Stop(0.6598, 0.1863, 72.37), Stop(0.9635, 0.0768, 102.94), Stop(0.7157, 0.1691, 82.23),
    Stop(0.9602, 0.0792, 103.13), Stop(0.6066, 0.1181, 76.17), Stop(0.6598, 0.1863, 72.37)];
  LSilver := [Stop(0.3, 0, 0), Stop(0.9, 0, 0), Stop(0.6, 0, 0), Stop(0.9, 0, 0), Stop(0.5, 0, 0),
    Stop(0.3, 0, 0)];
  for I := 0 to CLutSize - 1 do
  begin
    T := (I + 0.5) / CLutSize;
    case AKind of
      akDefault:
        begin
          // a comet tail: clear until 225 degrees, then fading up to the colour
          LAlpha := Clamp01((T - 0.625) / 0.375);
          FLut[I] := Swatch(AColor, LAlpha);
        end;
      akDual:
        begin
          // two tails per turn
          U := Frac(T * 2) * 0.5;
          LAlpha := Clamp01((U - 0.4) / 0.1);
          FLut[I] := Swatch(AColor, LAlpha);
        end;
      akRainbow:
        begin
          if T < 0.1 then
            FLut[I] := OkLchToSwatch(0.8, 0.15, 0, 0)
          else if T < 0.367 then
            FLut[I] := OkLchToSwatch(0.8, 0.15, 0, (T - 0.1) / 0.267)
          else if T < 0.633 then
            FLut[I] := OkLchToSwatch(0.8, 0.15, 360 * (T - 0.367) / 0.266, 1)
          else if T < 0.9 then
            FLut[I] := OkLchToSwatch(0.8, 0.15, 360, 1 - (T - 0.633) / 0.267)
          else
            FLut[I] := OkLchToSwatch(0.8, 0.15, 360, 0);
        end;
      akHolo:
        FLut[I] := StopsAt(LHolo, Frac(T * 10));
      akGold:
        FLut[I] := StopsAt(LGold, Frac(T * 2));
      akSilver:
        FLut[I] := StopsAt(LSilver, Frac(T * 2));
    else
      FLut[I] := Swatch(AColor, 1);
    end;
  end;
end;

procedure TDaisyAuraRenderer.BuildGeometry(const ABody: TRectF; ARadius, APad, AGlow: Single);
var
  LKey: string;
  X, Y, LCount: Integer;
  PX, PY, CX, CY, HX, HY, QX, QY, LDist, LTurn, LCorner: Single;
  LPixel: TAuraPixel;
begin
  LKey := Format('%d,%d,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f', [FWidth, FHeight, ABody.Left, ABody.Top,
    ABody.Right, ABody.Bottom, ARadius, APad, AGlow]);
  if LKey = FGeoKey then
    Exit;
  FGeoKey := LKey;
  SetLength(FPixels, FWidth * FHeight);
  LCount := 0;
  CX := (ABody.Left + ABody.Right) / 2;
  CY := (ABody.Top + ABody.Bottom) / 2;
  HX := ABody.Width / 2;
  HY := ABody.Height / 2;
  LCorner := Max(1, Sqrt(Sqr(HX + APad) + Sqr(HY + APad)));
  for Y := 0 to FHeight - 1 do
    for X := 0 to FWidth - 1 do
    begin
      PX := X + 0.5 - CX;
      PY := Y + 0.5 - CY;
      QX := Abs(PX) - (HX - ARadius);
      QY := Abs(PY) - (HY - ARadius);
      LDist := Sqrt(Sqr(Max(QX, 0)) + Sqr(Max(QY, 0))) + Min(Max(QX, QY), 0) - ARadius; // from the body edge
      if (LDist < -0.5) or (LDist - APad > AGlow) then
        Continue;
      LTurn := ArcTan2(PX, -PY) / (2 * Pi);
      if LTurn < 0 then
        LTurn := LTurn + 1;
      LPixel.Index := Y * FWidth + X;
      LPixel.Dist := LDist - APad;
      LPixel.Body := Clamp01(LDist + 0.5);
      LPixel.Turn := LTurn;
      LPixel.Radial := Sqrt(PX * PX + PY * PY) / LCorner;
      FPixels[LCount] := LPixel;
      Inc(LCount);
    end;
  SetLength(FPixels, LCount);
end;

procedure TDaisyAuraRenderer.Render(AWidth, AHeight: Integer; const ABody: TRectF;
  ARadius, APad, AGlow, AScale: Single; AKind: TDaisyAuraKind; AColor, ABackColor: TAlphaColor;
  ATime, ADuration: Double);
var
  LPixel: TAuraPixel;
  I, LIndex: Integer;
  LRotation, LPulse, LPhase, LSigma1, LSigma2, LOpacity1, LOpacity2: Single;
  LSwatch: TAuraSwatch;
  LBack: TAuraSwatch;
  LGlowKind: Boolean;
  R, G, B, A, LCover, LAlpha: Single;

  procedure Over(AR, AG, AB, AA: Single);
  begin
    // premultiplied source-over
    R := AR * AA + R * (1 - AA);
    G := AG * AA + G * (1 - AA);
    B := AB * AA + B * (1 - AA);
    A := AA + A * (1 - AA);
  end;

begin
  if (AWidth <> FWidth) or (AHeight <> FHeight) then
  begin
    FWidth := AWidth;
    FHeight := AHeight;
    FGeoKey := '';
    SetLength(FBits, FWidth * FHeight);
  end;
  if Length(FBits) > 0 then
    FillChar(FBits[0], Length(FBits) * SizeOf(Cardinal), 0);
  if (AKind = akNone) or (FWidth <= 0) or (FHeight <= 0) then
    Exit;

  BuildGeometry(ABody, ARadius, APad, AGlow);
  BuildLut(AKind, AColor);
  LGlowKind := AKind = akGlow;
  if ADuration <= 0 then
    ADuration := DaisyAuraPeriod(AKind);
  LRotation := Frac(ATime / ADuration);

  LSigma1 := 2.5 * AScale;
  LSigma2 := 6 * AScale;
  LOpacity1 := 0.7;
  LOpacity2 := 0.3;
  if LGlowKind then
  begin
    // the glow breathes: it swells between 20% and 80% of each cycle
    LPhase := LRotation;
    if LPhase < 0.2 then
      LPulse := 0
    else if LPhase < 0.5 then
      LPulse := Smooth((LPhase - 0.2) / 0.3)
    else if LPhase < 0.8 then
      LPulse := 1 - Smooth((LPhase - 0.5) / 0.3)
    else
      LPulse := 0;
    LSigma1 := (2.5 + 2.5 * LPulse) * AScale;
    LSigma2 := (6 + 3 * LPulse) * AScale;
    LOpacity1 := 0.7 + 0.3 * LPulse;
    LOpacity2 := 0.3 + 0.3 * LPulse;
    LRotation := 0;
  end;
  LBack := Swatch(ABackColor, TAlphaColorRec(ABackColor).A / 255);

  for I := 0 to High(FPixels) do
  begin
    LPixel := FPixels[I];
    if LGlowKind then
    begin
      LAlpha := Clamp01(1 - LPixel.Radial / 0.9);
      LSwatch := FLut[0];
      LSwatch.A := LAlpha;
    end
    else
    begin
      LIndex := Trunc(Frac(LPixel.Turn - LRotation + 1) * CLutSize) mod CLutSize;
      LSwatch := FLut[LIndex];
    end;

    R := 0;
    G := 0;
    B := 0;
    A := 0;
    LCover := EdgeCoverage(LPixel.Dist, LSigma2) * LPixel.Body * LOpacity2 * LSwatch.A;
    if LCover > 0 then
      Over(LSwatch.R, LSwatch.G, LSwatch.B, LCover);
    LCover := EdgeCoverage(LPixel.Dist, LSigma1) * LPixel.Body * LOpacity1 * LSwatch.A;
    if LCover > 0 then
      Over(LSwatch.R, LSwatch.G, LSwatch.B, LCover);
    LCover := Clamp01(0.5 - LPixel.Dist) * LPixel.Body;
    if LCover > 0 then
    begin
      if LBack.A > 0 then
        Over(LBack.R, LBack.G, LBack.B, LBack.A * LCover);
      Over(LSwatch.R, LSwatch.G, LSwatch.B, LSwatch.A * LCover);
    end;

    // premultiplied BGRA
    FBits[LPixel.Index] :=
      (Cardinal(Round(Clamp01(A) * 255)) shl 24) or
      (Cardinal(Round(Clamp01(R) * 255)) shl 16) or
      (Cardinal(Round(Clamp01(G) * 255)) shl 8) or
      Cardinal(Round(Clamp01(B) * 255));
  end;
end;

function TDaisyAuraRenderer.Bits: Pointer;
begin
  if Length(FBits) = 0 then
    Result := nil
  else
    Result := @FBits[0];
end;

initialization
  BuildErfc;

end.
