program AnimatedSVGTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.Math, System.IOUtils,
  Daisy.SVG, Daisy.SVG.Animated;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

function Bounds(const ALayer: TDaisySVGLayer): TRectF;
var
  LPath: TArray<TPointF>;
  P: TPointF;
begin
  Result := RectF(MaxSingle, MaxSingle, -MaxSingle, -MaxSingle);
  for LPath in ALayer.Paths do
    for P in LPath do
    begin
      Result.Left := Min(Result.Left, P.X);
      Result.Top := Min(Result.Top, P.Y);
      Result.Right := Max(Result.Right, P.X);
      Result.Bottom := Max(Result.Bottom, P.Y);
    end;
end;

procedure CheckRect(const AActual: TRectF; AX, AY, AW, AH: Single; const AName: string);
begin
  Check(SameValue(AActual.Left, AX, 0.02) and SameValue(AActual.Top, AY, 0.02) and
    SameValue(AActual.Width, AW, 0.02) and SameValue(AActual.Height, AH, 0.02),
    Format('%s: got %.3f,%.3f %.3fx%.3f', [AName, AActual.Left, AActual.Top,
    AActual.Width, AActual.Height]));
end;

procedure TestClock;
var
  LSVG: TDaisyAnimatedSVG;
  LFrame: TDaisySVGLayers;
begin
  LSVG := TDaisyAnimatedSVG.Create(TFile.ReadAllText(
    ExtractFilePath(ParamStr(0)) + '..\Fixtures\Animated-Clock.svg'));
  try
    Check(LSVG.Animated, 'Clock must animate');
    LFrame := LSVG.LayersAt(0.1875);
    Check(Length(LFrame) = 3, 'Clock must have a face and two hands');
    CheckRect(Bounds(LFrame[2]), 4, 11, 9, 2, 'Fast hand quarter turn');
    LFrame := LSVG.LayersAt(2.25);
    CheckRect(Bounds(LFrame[1]), 11, 11, 7, 2, 'Slow hand quarter turn');
    CheckRect(Bounds(LFrame[2]), 11, 11, 2, 9, 'Fast hand three full turns');
  finally
    LSVG.Free;
  end;
end;

procedure TestBlocks;
const
  CPositions: array[0..11, 0..5] of Single = (
    (7, 1, 1, 13, 13, 13), (13, 1, 1, 7, 13, 13),
    (13, 1, 1, 1, 7, 13), (13, 7, 1, 1, 1, 13),
    (13, 13, 7, 1, 1, 13), (13, 13, 13, 1, 1, 7),
    (7, 13, 13, 1, 1, 1), (1, 13, 13, 7, 1, 1),
    (1, 13, 13, 13, 7, 1), (1, 7, 13, 13, 13, 1),
    (1, 1, 7, 13, 13, 1), (1, 1, 1, 13, 13, 7));
var
  LSVG: TDaisyAnimatedSVG;
  LFrame: TDaisySVGLayers;
  I, J, K: Integer;
begin
  LSVG := TDaisyAnimatedSVG.Create(TFile.ReadAllText(
    ExtractFilePath(ParamStr(0)) + '..\Fixtures\Animated-Blocks.svg'));
  try
    for K := 0 to 2 do
      for I := 0 to 11 do
      begin
        LFrame := LSVG.LayersAt(K * 2.4 + I * 0.2 + 0.1);
        Check(Length(LFrame) = 3, 'Blocks must have three layers');
        for J := 0 to 2 do
          CheckRect(Bounds(LFrame[J]), CPositions[I, J * 2], CPositions[I, J * 2 + 1],
            10, 10, Format('Cycle %d step %d block %d', [K, I, J]));
      end;
    LFrame := LSVG.LayersAt(8640000.1);
    CheckRect(Bounds(LFrame[0]), 7, 1, 10, 10, 'Large seek preserves loop phase');
    LFrame := LSVG.LayersAt(0.1);
    CheckRect(Bounds(LFrame[0]), 7, 1, 10, 10, 'Rewinding resets timing state');
    CheckRect(Bounds(LFrame[1]), 1, 13, 10, 10, 'Rewinding clears frozen values');
  finally
    LSVG.Free;
  end;
end;

procedure TestTiming;
const
  COpen = '<svg viewBox="0 0 24 24"><rect width="2" height="2" x="1" y="1">';
var
  LSVG: TDaisyAnimatedSVG;
begin
  LSVG := TDaisyAnimatedSVG.Create(COpen +
    '<animate attributeName="x" begin="missing.end" dur="1s" values="1;13"/>' +
    '</rect></svg>');
  try
    Check(not LSVG.Animated, 'Unresolved syncbase must not start immediately');
    CheckRect(Bounds(LSVG.LayersAt(0.5)[0]), 1, 1, 2, 2, 'Unresolved begin');
  finally
    LSVG.Free;
  end;
  LSVG := TDaisyAnimatedSVG.Create(COpen +
    '<animate id="a" attributeName="x" begin="0;b.begin" dur="1s" values="1;13"/>' +
    '<animate id="b" attributeName="opacity" begin="a.begin" dur="1s" values="0;1"/>' +
    '</rect></svg>');
  try
    CheckRect(Bounds(LSVG.LayersAt(0.5)[0]), 7, 1, 2, 2, 'Zero-offset begin cycle');
  finally
    LSVG.Free;
  end;
  LSVG := TDaisyAnimatedSVG.Create(COpen +
    '<animate id="a" attributeName="y" dur=".2s" repeatCount="3" values="1;13"/>' +
    '<animate attributeName="x" begin="a.end+0.1s" dur=".2s" values="1;13"/>' +
    '</rect></svg>');
  try
    CheckRect(Bounds(LSVG.LayersAt(0.65)[0]), 1, 1, 2, 2, 'End waits for all repeats');
    CheckRect(Bounds(LSVG.LayersAt(0.8)[0]), 7, 1, 2, 2, 'End syncbase offset');
  finally
    LSVG.Free;
  end;
  LSVG := TDaisyAnimatedSVG.Create('<svg><g transform="translate(1 0)">' +
    '<rect x="1" y="1" width="2" height="2"/></g></svg>');
  try
    Check(not LSVG.Animated, 'Static transforms do not need a clock listener');
    CheckRect(Bounds(LSVG.LayersAt(0)[0]), 2, 1, 2, 2, 'Static transform');
  finally
    LSVG.Free;
  end;
end;

procedure TestMonochrome;
var
  LOriginal, LTinted: TDaisySVGLayers;
begin
  SetLength(LOriginal, 1);
  LOriginal[0].FillColor := $80FF0000;
  LOriginal[0].StrokeColor := $4000FF00;
  LOriginal[0].FillOpacity := 0.4;
  LOriginal[0].StrokeOpacity := 0.6;
  LTinted := TDaisySVG.Monochrome(LOriginal);
  Check(LTinted[0].FillCurrent and LTinted[0].StrokeCurrent, 'Monochrome uses currentColor');
  Check(SameValue(LTinted[0].FillOpacity, 0.4 * 128 / 255, 0.0001), 'Fill alpha preserved');
  Check(SameValue(LTinted[0].StrokeOpacity, 0.6 * 64 / 255, 0.0001), 'Stroke alpha preserved');
  Check(not LOriginal[0].FillCurrent and not LOriginal[0].StrokeCurrent,
    'Monochrome must not mutate cached layers');
end;

begin
  try
    TestClock;
    TestBlocks;
    TestTiming;
    TestMonochrome;
    Writeln('PASS: animated SVG clock, chained blocks, timing and monochrome regressions');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
