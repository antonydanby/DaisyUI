unit Daisy.SVG.Animated;

{
  TDaisyAnimatedSVG - SVG with transforms and SMIL animation, for the Daisy controls.

  Builds on Daisy.SVG: every shape is turned into coloured layers by TDaisySVG.Layers, then
  moved by the shape's transform (its own and its parent groups') and recoloured by the
  animation state at the requested time. LayersAt(Time) gives the layers to draw.

  Supported
    transform      translate, scale, rotate, skewX, skewY and matrix, on svg, g and shapes
    <animate>      any numeric or colour attribute (opacity, fill-opacity, stroke-opacity,
                   stroke-width, fill, stroke, r, cx, cy, x, y, width, height, rx, ry, d ...)
    <animateTransform>  translate, scale, rotate, skewX, skewY (replace and additive="sum")
    <set>          a value applied from begin (and for dur, when given)
    timing         from, to, values, keyTimes, keySplines, calcMode (linear, discrete,
                   spline), dur, begin (clock values and id.begin/id.end with optional
                   nonnegative offsets), repeatCount, repeatDur, fill="freeze"

  Not supported: CSS @keyframes and style blocks, <animateMotion>, begin / end driven by
  user events or negative syncbase offsets, "by", clip paths and masks. <use> is supported for
  <symbol> and any element with an id; gradients follow href chains; stroke-dasharray and
  stroke-dashoffset (also animated) are honoured.

  Markup that is bare path data or has no animation is handled too: it is simply static.
}

interface

uses
  System.SysUtils, System.Types, System.Generics.Collections, Daisy.SVG;

type
  TDaisyAnimatedSVG = class
  strict private
    type
      TMat = record
        A, B, C, D, E, F: Double;
      end;
      TAttr = record
        Name, Value: string;
      end;
      TAnimKind = (akAttribute, akTransform, akSet);
      TAnim = class
        ID, BeginText: string;
        Kind: TAnimKind;
        AttrName, TransformType: string;
        Items: TArray<string>;
        KeyTimes: TArray<Double>;
        KeySplines: TArray<TArray<Double>>;
        Discrete, Spline, Sum, Freeze, Never, Indefinite: Boolean;
        Dur, Start, Repeats: Double;
      end;
      TTimingEvent = record
        Anim: TAnim;
        Time, Instance: Double;
        AtEnd: Boolean;
      end;
      TTimingLink = record
        Source, Target: TAnim;
        Offset: Double;
        AtEnd: Boolean;
      end;
      TNode = class
        Name: string;
        Attrs: TArray<TAttr>;
        Transform: TMat;
        HasTransform: Boolean;
        Anims: TArray<TAnim>;
      end;
      TShape = class
        Chain: TArray<TNode>;
        Dynamic, Moves, Cached: Boolean;
        Layers: TDaisySVGLayers;
      end;
    class function Identity: TMat; static;
    class function Multiply(const AFirst, ASecond: TMat): TMat; static;
    class function MakeMatrix(const AKind: string; const V: TArray<Double>): TMat; static;
    class function ParseTransform(const AText: string): TMat; static;
    class function Numbers(const AText: string; out V: TArray<Double>): Boolean; static;
    class function FormatNumbers(const V: TArray<Double>): string; static;
    class function ParseTime(const AText: string; out ASeconds: Double): Boolean; static;
    class function ParseTag(const ATag: string; out AName: string; out AClosed: Boolean): TArray<TAttr>; static;
    class function Find(const AAttrs: TArray<TAttr>; const AName: string): string; static;
    class procedure SetAttr(var AAttrs: TArray<TAttr>; const AName, AValue: string); static;
    class function Bezier(const ASpline: TArray<Double>; AX: Double): Double; static;
    class function Component(const AOwn, AOther: TArray<Double>; AIndex: Integer;
      const AKind: string): Double; static;
    class function Mix(const AFrom, ATo: string; AFraction: Double; const AKind: string): string; static;
    class function Active(AAnim: TAnim; ATime: Double; out AProgress: Double): Boolean; static;
    class function Evaluate(AAnim: TAnim; AProgress: Double; const ABase: string): string; static;
    class function DefaultTransform(const AKind: string): string; static;
    class function SkipAttribute(const ANode, AAttr: string): Boolean; static;
    class procedure ApplyMatrix(var ALayer: TDaisySVGLayer; const AMat: TMat); static;
    class function FindElement(const AText, AId: string; out AOpen, AInner, AWhole,
      AName: string): Boolean; static;
    class function ExpandUse(const AText: string): string; static;
  strict private
    FNodes: TObjectList<TNode>;
    FAnims: TObjectList<TAnim>;
    FShapes: TObjectList<TShape>;
    FSeeds, FEvents: TList<TTimingEvent>;
    FLinks: TList<TTimingLink>;
    FTime: Double;
    FTimingReady: Boolean;
    FLoopAnim: TAnim;
    FLoopTime: Double;
    FLoopStarts: TArray<Double>;
    FLoopNever: TArray<Boolean>;
    FDefs, FBox: string;
    FScale, FOffX, FOffY: Double;
    FPlain: TDaisySVGLayers;
    FPlainOnly: Boolean;
    function MakeAnim(const AName: string; const AAttrs: TArray<TAttr>): TAnim;
    procedure Parse(const AText: string);
    procedure BuildTiming;
    procedure QueueEvent(const AEvent: TTimingEvent);
    procedure Seek(ATime: Double);
    procedure SkipCycles(var AEvent: TTimingEvent; ATime: Double);
    function OrderedAnims(ANode: TNode): TArray<TAnim>;
    function NodeAttrs(ANode: TNode; ATime: Double): TArray<TAttr>;
    function NodeMatrix(ANode: TNode; ATime: Double): TMat;
    function Fragment(AShape: TShape; ATime: Double): string;
    function ToBox(const AMat: TMat): TMat;
    function GetAnimated: Boolean;
  public
    constructor Create(const ASVG: string);
    destructor Destroy; override;
    // The shapes as they look ATime seconds after the animation started (24 x 24 box)
    function LayersAt(ATime: Double): TDaisySVGLayers;
    // True when anything moves, so the owner needs a timer to keep asking for LayersAt
    property Animated: Boolean read GetAnimated;
  end;

implementation

uses
  System.Math, System.StrUtils, System.UITypes, Daisy.Theme;

const
  CSkipNames: array[0..11] of string = ('defs', 'clippath', 'mask', 'symbol', 'title', 'desc',
    'style', 'metadata', 'pattern', 'marker', 'lineargradient', 'radialgradient');
  CShapeNames: array[0..6] of string = ('path', 'circle', 'ellipse', 'rect', 'line',
    'polyline', 'polygon');

{ Matrices }

class function TDaisyAnimatedSVG.Identity: TMat;
begin
  Result.A := 1;
  Result.B := 0;
  Result.C := 0;
  Result.D := 1;
  Result.E := 0;
  Result.F := 0;
end;

// The result applies ASecond first, then AFirst (the order of an SVG transform list)
class function TDaisyAnimatedSVG.Multiply(const AFirst, ASecond: TMat): TMat;
begin
  Result.A := AFirst.A * ASecond.A + AFirst.C * ASecond.B;
  Result.B := AFirst.B * ASecond.A + AFirst.D * ASecond.B;
  Result.C := AFirst.A * ASecond.C + AFirst.C * ASecond.D;
  Result.D := AFirst.B * ASecond.C + AFirst.D * ASecond.D;
  Result.E := AFirst.A * ASecond.E + AFirst.C * ASecond.F + AFirst.E;
  Result.F := AFirst.B * ASecond.E + AFirst.D * ASecond.F + AFirst.F;
end;

class function TDaisyAnimatedSVG.MakeMatrix(const AKind: string; const V: TArray<Double>): TMat;
var
  LKind: string;
  LCos, LSin, LCX, LCY: Double;

  function At(AIndex: Integer; ADefault: Double): Double;
  begin
    if AIndex < Length(V) then
      Result := V[AIndex]
    else
      Result := ADefault;
  end;

begin
  LKind := LowerCase(AKind);
  Result := Identity;
  if LKind = 'translate' then
  begin
    Result.E := At(0, 0);
    Result.F := At(1, 0);
  end
  else if LKind = 'scale' then
  begin
    Result.A := At(0, 1);
    Result.D := At(1, Result.A);
  end
  else if LKind = 'rotate' then
  begin
    SinCos(DegToRad(At(0, 0)), LSin, LCos);
    LCX := At(1, 0);
    LCY := At(2, 0);
    Result.A := LCos;
    Result.B := LSin;
    Result.C := -LSin;
    Result.D := LCos;
    Result.E := LCX - LCos * LCX + LSin * LCY;
    Result.F := LCY - LSin * LCX - LCos * LCY;
  end
  else if LKind = 'skewx' then
    Result.C := Tan(DegToRad(At(0, 0)))
  else if LKind = 'skewy' then
    Result.B := Tan(DegToRad(At(0, 0)))
  else if (LKind = 'matrix') and (Length(V) >= 6) then
  begin
    Result.A := V[0];
    Result.B := V[1];
    Result.C := V[2];
    Result.D := V[3];
    Result.E := V[4];
    Result.F := V[5];
  end;
end;

class function TDaisyAnimatedSVG.ParseTransform(const AText: string): TMat;
var
  P, Q, L: Integer;
  LName, LArgs: string;
  LValues: TArray<Double>;
begin
  Result := Identity;
  L := Length(AText);
  P := 1;
  while P <= L do
  begin
    while (P <= L) and CharInSet(AText[P], [' ', #9, #10, #13, ',']) do
      Inc(P);
    Q := P;
    while (P <= L) and (AText[P] <> '(') do
      Inc(P);
    if P > L then
      Break;
    LName := Trim(Copy(AText, Q, P - Q));
    Q := PosEx(')', AText, P);
    if Q = 0 then
      Break;
    LArgs := Copy(AText, P + 1, Q - P - 1);
    P := Q + 1;
    if Numbers(LArgs, LValues) then
      Result := Multiply(Result, MakeMatrix(LName, LValues));
  end;
end;

{ Text helpers }

class function TDaisyAnimatedSVG.Numbers(const AText: string; out V: TArray<Double>): Boolean;
var
  LParts: TArray<string>;
  LPart: string;
  I: Integer;
begin
  V := nil;
  LParts := AText.Replace(',', ' ').Split([' ', #9, #10, #13], TStringSplitOptions.ExcludeEmpty);
  if Length(LParts) = 0 then
    Exit(False);
  SetLength(V, Length(LParts));
  for I := 0 to High(LParts) do
  begin
    LPart := LParts[I];
    if LPart.EndsWith('px') then
      LPart := Copy(LPart, 1, Length(LPart) - 2);
    if not TryStrToFloat(LPart, V[I], TFormatSettings.Invariant) then
      Exit(False);
  end;
  Result := True;
end;

class function TDaisyAnimatedSVG.FormatNumbers(const V: TArray<Double>): string;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to High(V) do
  begin
    if I > 0 then
      Result := Result + ' ';
    Result := Result + FormatFloat('0.####', V[I], TFormatSettings.Invariant);
  end;
end;

class function TDaisyAnimatedSVG.ParseTime(const AText: string; out ASeconds: Double): Boolean;
var
  LText: string;
  LFactor: Double;
begin
  LText := Trim(AText);
  LFactor := 1;
  if LText.EndsWith('ms') then
  begin
    LFactor := 0.001;
    LText := Copy(LText, 1, Length(LText) - 2);
  end
  else if LText.EndsWith('min') then
  begin
    LFactor := 60;
    LText := Copy(LText, 1, Length(LText) - 3);
  end
  else if LText.EndsWith('h') then
  begin
    LFactor := 3600;
    LText := Copy(LText, 1, Length(LText) - 1);
  end
  else if LText.EndsWith('s') then
    LText := Copy(LText, 1, Length(LText) - 1);
  Result := TryStrToFloat(Trim(LText), ASeconds, TFormatSettings.Invariant);
  if Result then
    ASeconds := ASeconds * LFactor
  else
    ASeconds := 0;
end;

class function TDaisyAnimatedSVG.ParseTag(const ATag: string; out AName: string;
  out AClosed: Boolean): TArray<TAttr>;
var
  P, Q, L, N: Integer;
  LName, LValue: string;
  LQuote: Char;
begin
  L := Length(ATag);
  AClosed := (L > 0) and TrimRight(ATag).EndsWith('/');
  P := 1;
  while (P <= L) and not CharInSet(ATag[P], [' ', #9, #10, #13, '/']) do
    Inc(P);
  AName := LowerCase(Copy(ATag, 1, P - 1));
  Result := nil;
  N := 0;
  while P <= L do
  begin
    while (P <= L) and CharInSet(ATag[P], [' ', #9, #10, #13, '/']) do
      Inc(P);
    if P > L then
      Break;
    Q := P;
    while (P <= L) and not CharInSet(ATag[P], [' ', #9, #10, #13, '=', '/']) do
      Inc(P);
    LName := Copy(ATag, Q, P - Q);
    while (P <= L) and CharInSet(ATag[P], [' ', #9, #10, #13]) do
      Inc(P);
    if (P <= L) and (ATag[P] = '=') then
    begin
      Inc(P);
      while (P <= L) and CharInSet(ATag[P], [' ', #9, #10, #13]) do
        Inc(P);
      LValue := '';
      if (P <= L) and CharInSet(ATag[P], ['"', '''']) then
      begin
        LQuote := ATag[P];
        Q := PosEx(LQuote, ATag, P + 1);
        if Q = 0 then
          Q := L + 1;
        LValue := Copy(ATag, P + 1, Q - P - 1);
        P := Q + 1;
      end;
      if LName <> '' then
      begin
        SetLength(Result, N + 1);
        Result[N].Name := LName;
        Result[N].Value := LValue;
        Inc(N);
      end;
    end;
  end;
end;

class function TDaisyAnimatedSVG.Find(const AAttrs: TArray<TAttr>; const AName: string): string;
var
  LAttr: TAttr;
begin
  for LAttr in AAttrs do
    if LAttr.Name = AName then
      Exit(LAttr.Value);
  Result := '';
end;

class procedure TDaisyAnimatedSVG.SetAttr(var AAttrs: TArray<TAttr>; const AName, AValue: string);
var
  I: Integer;
begin
  for I := 0 to High(AAttrs) do
    if AAttrs[I].Name = AName then
    begin
      AAttrs[I].Value := AValue;
      Exit;
    end;
  SetLength(AAttrs, Length(AAttrs) + 1);
  AAttrs[High(AAttrs)].Name := AName;
  AAttrs[High(AAttrs)].Value := AValue;
end;

class function TDaisyAnimatedSVG.SkipAttribute(const ANode, AAttr: string): Boolean;
begin
  if AAttr = 'transform' then
    Exit(True);
  // the viewBox is written by Fragment; the other root attributes only size the picture
  Result := (ANode = 'svg') and MatchStr(AAttr, ['viewBox', 'width', 'height', 'x', 'y',
    'xmlns', 'xmlns:xlink', 'version']);
end;

{ Animation maths }

// The CSS-like cubic bezier of a keySplines entry: given time AX, the eased progress
class function TDaisyAnimatedSVG.Bezier(const ASpline: TArray<Double>; AX: Double): Double;
var
  LLow, LHigh, LMid, LX: Double;
  I: Integer;

  function Curve(AT, A1, A2: Double): Double;
  begin
    Result := 3 * Sqr(1 - AT) * AT * A1 + 3 * (1 - AT) * Sqr(AT) * A2 + AT * Sqr(AT);
  end;

begin
  if Length(ASpline) < 4 then
    Exit(AX);
  LLow := 0;
  LHigh := 1;
  for I := 1 to 24 do
  begin
    LMid := (LLow + LHigh) / 2;
    LX := Curve(LMid, ASpline[0], ASpline[2]);
    if LX < AX then
      LLow := LMid
    else
      LHigh := LMid;
  end;
  Result := Curve(LMid, ASpline[1], ASpline[3]);
end;

// Component AIndex of AOwn; a missing one is borrowed the way the SVG transforms expect
// (rotate keeps the centre of the other value, scale keeps the uniform factor)
class function TDaisyAnimatedSVG.Component(const AOwn, AOther: TArray<Double>; AIndex: Integer;
  const AKind: string): Double;
begin
  if AIndex < Length(AOwn) then
    Exit(AOwn[AIndex]);
  if SameText(AKind, 'scale') and (Length(AOwn) > 0) then
    Exit(AOwn[0]);
  if SameText(AKind, 'rotate') and (AIndex < Length(AOther)) then
    Exit(AOther[AIndex]);
  Result := 0;
end;

class function TDaisyAnimatedSVG.Mix(const AFrom, ATo: string; AFraction: Double;
  const AKind: string): string;
var
  VA, VB, VR: TArray<Double>;
  I, N: Integer;
  CA, CB: TAlphaColor;
  LCurrentA, LCurrentB: Boolean;
  RA, RB: TAlphaColorRec;

  function Channel(A, B: Byte): Integer;
  begin
    Result := Integer(Round(A + (B - A) * AFraction));
  end;

begin
  if Numbers(AFrom, VA) and Numbers(ATo, VB) then
  begin
    N := Max(Length(VA), Length(VB));
    SetLength(VR, N);
    for I := 0 to N - 1 do
      VR[I] := Component(VA, VB, I, AKind) +
        (Component(VB, VA, I, AKind) - Component(VA, VB, I, AKind)) * AFraction;
    Exit(FormatNumbers(VR));
  end;
  if TDaisySVG.ParseColor('', AFrom, CA, LCurrentA) and TDaisySVG.ParseColor('', ATo, CB, LCurrentB)
    and not (LCurrentA or LCurrentB) then
  begin
    RA := TAlphaColorRec(CA);
    RB := TAlphaColorRec(CB);
    Exit(Format('rgb(%d %d %d / %s)', [Channel(RA.R, RB.R), Channel(RA.G, RB.G),
      Channel(RA.B, RB.B), FormatFloat('0.###', Channel(RA.A, RB.A) / 255,
      TFormatSettings.Invariant)]));
  end;
  // not something that can be blended: switch over at the end
  if AFraction < 1 then
    Result := AFrom
  else
    Result := ATo;
end;

class function TDaisyAnimatedSVG.Active(AAnim: TAnim; ATime: Double; out AProgress: Double): Boolean;
var
  LLocal, LCycles, LTotal: Double;
begin
  AProgress := 0;
  Result := False;
  LLocal := ATime - AAnim.Start;
  if AAnim.Never or (LLocal < 0) then
    Exit;
  if AAnim.Kind = akSet then
    Exit((AAnim.Dur <= 0) or (LLocal < AAnim.Dur) or AAnim.Freeze);
  if AAnim.Dur <= 0 then
    Exit;
  LCycles := LLocal / AAnim.Dur;
  if not AAnim.Indefinite then
  begin
    LTotal := AAnim.Repeats;
    if LCycles >= LTotal then
    begin
      if not AAnim.Freeze then
        Exit;
      AProgress := Frac(LTotal);
      if AProgress < 1E-9 then
        AProgress := 1;
      Exit(True);
    end;
  end;
  AProgress := Frac(LCycles);
  Result := True;
end;

class function TDaisyAnimatedSVG.Evaluate(AAnim: TAnim; AProgress: Double;
  const ABase: string): string;
var
  LItems: TArray<string>;
  LTimes: TArray<Double>;
  N, I: Integer;
  LFraction: Double;
begin
  N := Length(AAnim.Items);
  if N = 0 then
    Exit('');
  LItems := Copy(AAnim.Items);
  for I := 0 to N - 1 do
    if LItems[I] = '' then
      LItems[I] := ABase;
  if (N = 1) or (AAnim.Kind = akSet) then
    Exit(LItems[0]);

  LTimes := AAnim.KeyTimes;
  if Length(LTimes) <> N then
  begin
    SetLength(LTimes, N);
    for I := 0 to N - 1 do
      if AAnim.Discrete then
        LTimes[I] := I / N
      else
        LTimes[I] := I / (N - 1);
  end;
  I := 0;
  while (I < N - 1) and (AProgress >= LTimes[I + 1]) do
    Inc(I);
  if AAnim.Discrete or (I >= N - 1) then
    Exit(LItems[I]);
  if LTimes[I + 1] > LTimes[I] then
    LFraction := EnsureRange((AProgress - LTimes[I]) / (LTimes[I + 1] - LTimes[I]), 0, 1)
  else
    LFraction := 0;
  if AAnim.Spline and (I < Length(AAnim.KeySplines)) then
    LFraction := Bezier(AAnim.KeySplines[I], LFraction);
  Result := Mix(LItems[I], LItems[I + 1], LFraction, AAnim.TransformType);
end;

class function TDaisyAnimatedSVG.DefaultTransform(const AKind: string): string;
begin
  if SameText(AKind, 'translate') then
    Result := '0 0'
  else if SameText(AKind, 'scale') then
    Result := '1'
  else
    Result := '0';
end;

class procedure TDaisyAnimatedSVG.ApplyMatrix(var ALayer: TDaisySVGLayer; const AMat: TMat);
var
  LPaths: TDaisyIconPaths;
  I, J: Integer;
  LPoint: TPointF;
begin
  // the layer is shared with the cache, so build new arrays instead of editing in place
  SetLength(LPaths, Length(ALayer.Paths));
  for I := 0 to High(LPaths) do
  begin
    SetLength(LPaths[I], Length(ALayer.Paths[I]));
    for J := 0 to High(LPaths[I]) do
    begin
      LPoint := ALayer.Paths[I][J];
      LPaths[I][J] := PointF(AMat.A * LPoint.X + AMat.C * LPoint.Y + AMat.E,
        AMat.B * LPoint.X + AMat.D * LPoint.Y + AMat.F);
    end;
  end;
  ALayer.Paths := LPaths;
  ALayer.StrokeWidth := ALayer.StrokeWidth * Sqrt(Abs(AMat.A * AMat.D - AMat.B * AMat.C));
end;

{ TDaisyAnimatedSVG }

class function TDaisyAnimatedSVG.FindElement(const AText, AId: string; out AOpen, AInner, AWhole,
  AName: string): Boolean;
var
  P, LStart, LInner, LAt, LDepth: Integer;
  LClosed: Boolean;
  LTag, LTagName: string;
begin
  Result := False;
  P := Pos('id="' + AId + '"', AText);
  if P = 0 then
    P := Pos('id=''' + AId + '''', AText);
  if P = 0 then
    Exit;
  while (P > 1) and (AText[P] <> '<') do
    Dec(P);
  LStart := P;
  if not TDaisySVG.NextTag(AText, P, AOpen) then
    Exit;
  ParseTag(AOpen, AName, LClosed);
  if LClosed then
  begin
    AInner := '';
    AWhole := Copy(AText, LStart, P - LStart);
    Exit(True);
  end;
  LInner := P;
  LDepth := 1;
  while TDaisySVG.NextTag(AText, P, LTag) do
  begin
    LAt := P - 1;
    while (LAt > 1) and (AText[LAt] <> '<') do
      Dec(LAt);
    if LTag[1] = '/' then
    begin
      if LowerCase(Trim(Copy(LTag, 2, MaxInt))) = AName then
      begin
        Dec(LDepth);
        if LDepth = 0 then
        begin
          AInner := Copy(AText, LInner, LAt - LInner);
          AWhole := Copy(AText, LStart, P - LStart);
          Exit(True);
        end;
      end;
    end
    else
    begin
      ParseTag(LTag, LTagName, LClosed);
      if (LTagName = AName) and not LClosed then
        Inc(LDepth);
    end;
  end;
end;

// <use> is replaced by a group holding a copy of what it points at, so the rest of the parser
// (shapes, transforms and animations) never has to know about it
class function TDaisyAnimatedSVG.ExpandUse(const AText: string): string;
const
  CDropped: array[0..7] of string = ('href', 'xlink:href', 'x', 'y', 'width', 'height',
    'transform', 'id');
var
  LBuilder: TStringBuilder;
  LAttrs, LTarget: TArray<TAttr>;
  LAttr: TAttr;
  LTag, LName, LRef, LOpen, LInner, LWhole, LTargetName, LTransform, LQuote: string;
  LClosed, LChanged: Boolean;
  P, LStart, LPass: Integer;
  LX, LY, LW, LH, LVX, LVY, LVW, LVH, LFit: Double;
  LParts: TArray<string>;

  function Number(const AValue: string; ADefault: Double): Double;
  begin
    if not TryStrToFloat(Trim(AValue), Result, TFormatSettings.Invariant) then
      Result := ADefault;
  end;

  function Fmt(AValue: Double): string;
  begin
    Result := FormatFloat('0.######', AValue, TFormatSettings.Invariant);
  end;

begin
  Result := AText;
  for LPass := 1 to 8 do
  begin
    if PosEx('<use', Result, 1) = 0 then
      Exit;
    LChanged := False;
    LBuilder := TStringBuilder.Create;
    try
      P := 1;
      while True do
      begin
        LStart := PosEx('<use', Result, P);
        if (LStart = 0) or (LStart + 4 > Length(Result)) or
          not CharInSet(Result[LStart + 4], [' ', #9, #10, #13, '/', '>']) then
        begin
          if LStart = 0 then
            Break;
          LBuilder.Append(Copy(Result, P, LStart + 4 - P));
          P := LStart + 4;
          Continue;
        end;
        LBuilder.Append(Copy(Result, P, LStart - P));
        P := LStart;
        if not TDaisySVG.NextTag(Result, P, LTag) then
        begin
          LBuilder.Append(Copy(Result, LStart, MaxInt));
          P := Length(Result) + 1;
          Break;
        end;
        LAttrs := ParseTag(LTag, LName, LClosed);
        LRef := Trim(Find(LAttrs, 'href'));
        if LRef = '' then
          LRef := Trim(Find(LAttrs, 'xlink:href'));
        if (LRef = '') or (LRef[1] <> '#') or
          not FindElement(Result, Copy(LRef, 2, MaxInt), LOpen, LInner, LWhole, LTargetName) then
        begin
          LBuilder.Append(Copy(Result, LStart, P - LStart));
          Continue;
        end;
        if not LClosed then
        begin
          // <use ...></use>: step over the closing tag
          LStart := PosEx('</use>', Result, P);
          if LStart > 0 then
            P := LStart + Length('</use>');
        end;

        LX := Number(Find(LAttrs, 'x'), 0);
        LY := Number(Find(LAttrs, 'y'), 0);
        LTransform := Trim(Find(LAttrs, 'transform'));
        LTransform := Trim(LTransform + ' translate(' + Fmt(LX) + ' ' + Fmt(LY) + ')');
        if (LTargetName = 'symbol') or (LTargetName = 'svg') then
        begin
          LTarget := ParseTag(LOpen, LTargetName, LClosed);
          LParts := Find(LTarget, 'viewBox').Replace(',', ' ').Split([' ', #9, #10, #13],
            TStringSplitOptions.ExcludeEmpty);
          if Length(LParts) = 4 then
          begin
            LVX := Number(LParts[0], 0);
            LVY := Number(LParts[1], 0);
            LVW := Number(LParts[2], 0);
            LVH := Number(LParts[3], 0);
            LW := Number(Find(LAttrs, 'width'), LVW);
            LH := Number(Find(LAttrs, 'height'), LVH);
            if (LVW > 0) and (LVH > 0) and (LW > 0) and (LH > 0) then
            begin
              // preserveAspectRatio "xMidYMid meet", the default
              LFit := Min(LW / LVW, LH / LVH);
              LTransform := LTransform + ' translate(' + Fmt((LW - LVW * LFit) / 2 - LVX * LFit) +
                ' ' + Fmt((LH - LVH * LFit) / 2 - LVY * LFit) + ') scale(' + Fmt(LFit) + ')';
            end;
          end;
          LWhole := LInner;
        end;

        LBuilder.Append('<g');
        for LAttr in LAttrs do
          if not MatchStr(LAttr.Name, CDropped) then
          begin
            if Pos('"', LAttr.Value) > 0 then
              LQuote := ''''
            else
              LQuote := '"';
            LBuilder.Append(' ').Append(LAttr.Name).Append('=').Append(LQuote).Append(LAttr.Value).Append(LQuote);
          end;
        LBuilder.Append(' transform="').Append(LTransform).Append('">');
        LBuilder.Append(LWhole).Append('</g>');
        LChanged := True;
      end;
      LBuilder.Append(Copy(Result, P, MaxInt));
      if not LChanged then
        Exit;
      Result := LBuilder.ToString;
    finally
      LBuilder.Free;
    end;
  end;
end;

constructor TDaisyAnimatedSVG.Create(const ASVG: string);
var
  LText: string;
begin
  inherited Create;
  FNodes := TObjectList<TNode>.Create(True);
  FAnims := TObjectList<TAnim>.Create(True);
  FShapes := TObjectList<TShape>.Create(True);
  FSeeds := TList<TTimingEvent>.Create;
  FEvents := TList<TTimingEvent>.Create;
  FLinks := TList<TTimingLink>.Create;
  FScale := 1;
  FBox := '0 0 24 24';
  LText := Trim(ASVG);
  if LText = '' then
    Exit;
  if LText[1] <> '<' then
  begin
    FPlain := TDaisySVG.Layers(LText);
    FPlainOnly := True;
    Exit;
  end;
  Parse(ExpandUse(LText));
  BuildTiming;
end;

destructor TDaisyAnimatedSVG.Destroy;
begin
  FLinks.Free;
  FEvents.Free;
  FSeeds.Free;
  FShapes.Free;
  FAnims.Free;
  FNodes.Free;
  inherited;
end;

function TDaisyAnimatedSVG.GetAnimated: Boolean;
begin
  Result := FSeeds.Count > 0;
end;

function TDaisyAnimatedSVG.MakeAnim(const AName: string; const AAttrs: TArray<TAttr>): TAnim;
var
  LText: string;
  LParts: TArray<string>;
  LSeconds: Double;
  I: Integer;
begin
  Result := TAnim.Create;
  FAnims.Add(Result);
  Result.ID := Find(AAttrs, 'id');
  Result.BeginText := Trim(Find(AAttrs, 'begin'));
  Result.Never := True;
  if AName = 'animatetransform' then
    Result.Kind := akTransform
  else if AName = 'set' then
    Result.Kind := akSet
  else
    Result.Kind := akAttribute;
  Result.AttrName := Find(AAttrs, 'attributeName');
  Result.TransformType := Find(AAttrs, 'type');
  if Result.TransformType = '' then
    Result.TransformType := 'translate';

  LText := Find(AAttrs, 'values');
  if Result.Kind = akSet then
    Result.Items := TArray<string>.Create(Find(AAttrs, 'to'))
  else if LText <> '' then
  begin
    LParts := LText.Split([';']);
    SetLength(Result.Items, Length(LParts));
    for I := 0 to High(LParts) do
      Result.Items[I] := Trim(LParts[I]);
    if (Length(Result.Items) > 1) and (Result.Items[High(Result.Items)] = '') then
      SetLength(Result.Items, Length(Result.Items) - 1);
  end
  else
    Result.Items := TArray<string>.Create(Find(AAttrs, 'from'), Find(AAttrs, 'to'));

  LText := Find(AAttrs, 'keyTimes');
  if LText <> '' then
  begin
    LParts := LText.Split([';']);
    SetLength(Result.KeyTimes, Length(LParts));
    for I := 0 to High(LParts) do
      if not TryStrToFloat(Trim(LParts[I]), Result.KeyTimes[I], TFormatSettings.Invariant) then
      begin
        Result.KeyTimes := nil;
        Break;
      end;
  end;
  LText := Find(AAttrs, 'keySplines');
  if LText <> '' then
  begin
    LParts := LText.Split([';']);
    SetLength(Result.KeySplines, Length(LParts));
    for I := 0 to High(LParts) do
      if not Numbers(LParts[I], Result.KeySplines[I]) then
        Result.KeySplines[I] := nil;
  end;
  LText := Find(AAttrs, 'calcMode');
  Result.Discrete := LText = 'discrete';
  Result.Spline := LText = 'spline';
  Result.Sum := Find(AAttrs, 'additive') = 'sum';
  Result.Freeze := Find(AAttrs, 'fill') = 'freeze';

  if Find(AAttrs, 'dur') <> '' then
    ParseTime(Find(AAttrs, 'dur'), Result.Dur);
  Result.Dur := Max(0, Result.Dur);
  Result.Repeats := 1;
  LText := Find(AAttrs, 'repeatCount');
  if LText = 'indefinite' then
    Result.Indefinite := True
  else if LText <> '' then
  begin
    if TryStrToFloat(LText, Result.Repeats, TFormatSettings.Invariant) then
      Result.Repeats := Max(0, Result.Repeats)
    else
      Result.Repeats := 1;
  end
  else
  begin
    LText := Find(AAttrs, 'repeatDur');
    if LText = 'indefinite' then
      Result.Indefinite := True
    else if (LText <> '') and (Result.Dur > 0) and ParseTime(LText, LSeconds) then
      Result.Repeats := LSeconds / Result.Dur;
  end;
end;

procedure TDaisyAnimatedSVG.BuildTiming;
var
  LAnim, LSource: TAnim;
  LPart, LBegin, LText, LSuffix, LMarker: string;
  LEvent: TTimingEvent;
  LLink: TTimingLink;
  LSeconds: Double;
  LEnd: Boolean;
begin
  for LAnim in FAnims do
  begin
    LText := LAnim.BeginText;
    if LText = '' then
      LText := '0';
    for LPart in LText.Split([';']) do
    begin
      LBegin := Trim(LPart);
      if ParseTime(LBegin, LSeconds) then
      begin
        LEvent := Default(TTimingEvent);
        LEvent.Anim := LAnim;
        LEvent.Time := LSeconds;
        FSeeds.Add(LEvent);
        Continue;
      end;
      for LSource in FAnims do
        if LSource.ID <> '' then
          for LEnd in [False, True] do
          begin
            if LEnd then
              LMarker := LSource.ID + '.end'
            else
              LMarker := LSource.ID + '.begin';
            if not LBegin.StartsWith(LMarker) then
              Continue;
            LSuffix := Trim(Copy(LBegin, Length(LMarker) + 1, MaxInt));
            LSeconds := 0;
            if (LSuffix <> '') and ((LSuffix[1] <> '+') or
              not ParseTime(Copy(LSuffix, 2, MaxInt), LSeconds) or (LSeconds < 0)) then
              Continue;
            LLink.Source := LSource;
            LLink.Target := LAnim;
            LLink.Offset := LSeconds;
            LLink.AtEnd := LEnd;
            FLinks.Add(LLink);
          end;
    end;
  end;
end;

procedure TDaisyAnimatedSVG.QueueEvent(const AEvent: TTimingEvent);
var
  I: Integer;
begin
  I := FEvents.Count;
  while (I > 0) and (FEvents[I - 1].Time > AEvent.Time) do
    Dec(I);
  FEvents.Insert(I, AEvent);
end;

procedure TDaisyAnimatedSVG.SkipCycles(var AEvent: TTimingEvent; ATime: Double);
var
  I: Integer;
  LPeriod, LShift: Double;
  LMatches: Boolean;
begin
  if FEvents.Count <> 0 then
    Exit;
  if FLoopAnim = nil then
    FLoopAnim := AEvent.Anim;
  if FLoopAnim <> AEvent.Anim then
    Exit;
  LPeriod := AEvent.Time - FLoopTime;
  LMatches := (Length(FLoopStarts) = FAnims.Count) and (LPeriod > 1E-9);
  if LMatches then
    for I := 0 to FAnims.Count - 1 do
      if (FAnims[I].Never <> FLoopNever[I]) or
        ((not FAnims[I].Never) and
        not SameValue(FAnims[I].Start, FLoopStarts[I] + LPeriod, 1E-7)) then
      begin
        LMatches := False;
        Break;
      end;
  if LMatches then
  begin
    // An empty event queue and identical relative begin times identify a whole cycle.
    LShift := Floor((ATime - AEvent.Time) / LPeriod) * LPeriod;
    if LShift > 0 then
    begin
      for I := 0 to FAnims.Count - 1 do
        if not FAnims[I].Never then
          FAnims[I].Start := FAnims[I].Start + LShift;
      AEvent.Time := AEvent.Time + LShift;
    end;
  end;
  FLoopTime := AEvent.Time;
  SetLength(FLoopStarts, FAnims.Count);
  SetLength(FLoopNever, FAnims.Count);
  for I := 0 to FAnims.Count - 1 do
  begin
    FLoopStarts[I] := FAnims[I].Start;
    FLoopNever[I] := FAnims[I].Never;
  end;
end;

procedure TDaisyAnimatedSVG.Seek(ATime: Double);
var
  LAnim: TAnim;
  LEvent, LNext: TTimingEvent;
  LLink: TTimingLink;
begin
  if (not FTimingReady) or (ATime < FTime) then
  begin
    FEvents.Clear;
    FLoopAnim := nil;
    FLoopStarts := nil;
    for LAnim in FAnims do
    begin
      LAnim.Never := True;
      LAnim.Start := 0;
    end;
    for LEvent in FSeeds do
      QueueEvent(LEvent);
    FTimingReady := True;
  end;
  while (FEvents.Count > 0) and (FEvents[0].Time <= ATime) do
  begin
    LEvent := FEvents[0];
    FEvents.Delete(0);
    LAnim := LEvent.Anim;
    if LEvent.AtEnd then
    begin
      if LAnim.Never or (LAnim.Start <> LEvent.Instance) then
        Continue;
    end
    else
    begin
      if (not LAnim.Never) and SameValue(LAnim.Start, LEvent.Time, 1E-9) then
        Continue;
      LAnim.Never := False;
      LAnim.Start := LEvent.Time;
      SkipCycles(LEvent, ATime);
      if not LAnim.Indefinite and
        ((LAnim.Kind <> akSet) or (LAnim.Dur > 0)) then
      begin
        LNext := Default(TTimingEvent);
        LNext.Anim := LAnim;
        LNext.AtEnd := True;
        LNext.Instance := LAnim.Start;
        LNext.Time := LAnim.Start + LAnim.Dur * LAnim.Repeats;
        QueueEvent(LNext);
      end;
    end;
    for LLink in FLinks do
      if (LLink.Source = LAnim) and (LLink.AtEnd = LEvent.AtEnd) then
      begin
        LNext := Default(TTimingEvent);
        LNext.Anim := LLink.Target;
        LNext.Time := LEvent.Time + LLink.Offset;
        QueueEvent(LNext);
      end;
  end;
  FTime := ATime;
end;

function TDaisyAnimatedSVG.OrderedAnims(ANode: TNode): TArray<TAnim>;
var
  I, J: Integer;
  LAnim: TAnim;
begin
  Result := Copy(ANode.Anims);
  for I := 1 to High(Result) do
  begin
    LAnim := Result[I];
    J := I - 1;
    while (J >= 0) and (Result[J].Start > LAnim.Start) do
    begin
      Result[J + 1] := Result[J];
      Dec(J);
    end;
    Result[J + 1] := LAnim;
  end;
end;

procedure TDaisyAnimatedSVG.Parse(const AText: string);
var
  LStack: TList<TNode>;
  LAttrs: TArray<TAttr>;
  LChain: TArray<TNode>;
  LTag, LName, LSkip, LTransform: string;
  LNode, LParent: TNode;
  LShape: TShape;
  LAnim: TAnim;
  P, LStart, LEnd: Integer;
  LClosed, LHaveBox: Boolean;
  LVX, LVY, LVW, LVH: Double;
begin
  // gradients live in <defs>; they are copied into every fragment so url(#id) still resolves
  P := 1;
  while True do
  begin
    LStart := PosEx('<defs', AText, P);
    if LStart = 0 then
      Break;
    LEnd := PosEx('</defs>', AText, LStart);
    if LEnd = 0 then
      Break;
    Inc(LEnd, Length('</defs>') - 1);
    FDefs := FDefs + Copy(AText, LStart, LEnd - LStart + 1);
    P := LEnd + 1;
  end;

  LStack := TList<TNode>.Create;
  try
    LSkip := '';
    LHaveBox := False;
    P := 1;
    while TDaisySVG.NextTag(AText, P, LTag) do
    begin
      if LTag[1] = '/' then
      begin
        LName := LowerCase(Trim(Copy(LTag, 2, MaxInt)));
        if LSkip <> '' then
        begin
          if LName = LSkip then
            LSkip := '';
        end
        else if (LStack.Count > 0) and (LStack.Last.Name = LName) then
          LStack.Delete(LStack.Count - 1);
        Continue;
      end;
      LAttrs := ParseTag(LTag, LName, LClosed);
      if LSkip <> '' then
        Continue;
      if MatchStr(LName, CSkipNames) then
      begin
        if not LClosed then
          LSkip := LName;
        Continue;
      end;

      if MatchStr(LName, ['animate', 'animatetransform', 'set']) then
      begin
        if LStack.Count > 0 then
        begin
          LParent := LStack.Last;
          LAnim := MakeAnim(LName, LAttrs);
          SetLength(LParent.Anims, Length(LParent.Anims) + 1);
          LParent.Anims[High(LParent.Anims)] := LAnim;
        end;
        Continue;
      end;

      LNode := TNode.Create;
      FNodes.Add(LNode);
      LNode.Name := LName;
      LNode.Attrs := LAttrs;
      LNode.Transform := Identity;
      LTransform := Find(LAttrs, 'transform');
      if LTransform <> '' then
      begin
        LNode.Transform := ParseTransform(LTransform);
        LNode.HasTransform := True;
      end;

      if (LName = 'svg') and not LHaveBox then
      begin
        LHaveBox := True;
        TDaisySVG.ReadViewBox(LTag, LVX, LVY, LVW, LVH);
        FBox := Format('%s %s %s %s', [FormatFloat('0.####', LVX, TFormatSettings.Invariant),
          FormatFloat('0.####', LVY, TFormatSettings.Invariant),
          FormatFloat('0.####', LVW, TFormatSettings.Invariant),
          FormatFloat('0.####', LVH, TFormatSettings.Invariant)]);
        FScale := 24 / Max(LVW, LVH);
        FOffX := -LVX * FScale + (24 - LVW * FScale) / 2;
        FOffY := -LVY * FScale + (24 - LVH * FScale) / 2;
      end;

      if MatchStr(LName, CShapeNames) then
      begin
        LChain := nil;
        for LParent in LStack do
          if (LParent.Name = 'svg') or (LParent.Name = 'g') then
          begin
            SetLength(LChain, Length(LChain) + 1);
            LChain[High(LChain)] := LParent;
          end;
        SetLength(LChain, Length(LChain) + 1);
        LChain[High(LChain)] := LNode;
        LShape := TShape.Create;
        LShape.Chain := LChain;
        FShapes.Add(LShape);
      end;
      if not LClosed then
        LStack.Add(LNode);
    end;
  finally
    LStack.Free;
  end;

  for LShape in FShapes do
    for LNode in LShape.Chain do
    begin
      if LNode.HasTransform then
        LShape.Moves := True;
      for LAnim in LNode.Anims do
        if LAnim.Kind = akTransform then
          LShape.Moves := True
        else
          LShape.Dynamic := True;
    end;
end;

function TDaisyAnimatedSVG.NodeAttrs(ANode: TNode; ATime: Double): TArray<TAttr>;
var
  LAttr: TAttr;
  LAnim: TAnim;
  LProgress: Double;
  LBaseText, LText: string;
  LNumbers, LAdd: TArray<Double>;
begin
  Result := nil;
  for LAttr in ANode.Attrs do
    if not SkipAttribute(ANode.Name, LAttr.Name) then
      SetAttr(Result, LAttr.Name, LAttr.Value);
  for LAnim in OrderedAnims(ANode) do
  begin
    if (LAnim.Kind = akTransform) or (LAnim.AttrName = '') or (LAnim.AttrName = 'transform') then
      Continue;
    if not Active(LAnim, ATime, LProgress) then
      Continue;
    LBaseText := Find(Result, LAnim.AttrName);
    if LBaseText = '' then
      if EndsText('opacity', LAnim.AttrName) then
        LBaseText := '1'
      else
        LBaseText := '0';
    LText := Evaluate(LAnim, LProgress, LBaseText);
    if LText = '' then
      Continue;
    if LAnim.Sum and Numbers(LBaseText, LNumbers) and Numbers(LText, LAdd) and
      (Length(LNumbers) = 1) and (Length(LAdd) = 1) then
      LText := FormatFloat('0.####', LNumbers[0] + LAdd[0], TFormatSettings.Invariant);
    SetAttr(Result, LAnim.AttrName, LText);
  end;
end;

function TDaisyAnimatedSVG.NodeMatrix(ANode: TNode; ATime: Double): TMat;
var
  LAnim: TAnim;
  LProgress: Double;
  LValues: TArray<Double>;
begin
  Result := ANode.Transform;
  for LAnim in OrderedAnims(ANode) do
  begin
    if (LAnim.Kind <> akTransform) or not Active(LAnim, ATime, LProgress) then
      Continue;
    if not Numbers(Evaluate(LAnim, LProgress, DefaultTransform(LAnim.TransformType)), LValues) then
      Continue;
    if LAnim.Sum then
      Result := Multiply(Result, MakeMatrix(LAnim.TransformType, LValues))
    else
      Result := MakeMatrix(LAnim.TransformType, LValues);
  end;
end;

function TDaisyAnimatedSVG.ToBox(const AMat: TMat): TMat;
begin
  // the user space matrix, expressed in the 24 x 24 box the layers are already in
  Result := AMat;
  Result.E := FScale * AMat.E + FOffX - AMat.A * FOffX - AMat.C * FOffY;
  Result.F := FScale * AMat.F + FOffY - AMat.B * FOffX - AMat.D * FOffY;
end;

function TDaisyAnimatedSVG.Fragment(AShape: TShape; ATime: Double): string;
var
  LBuilder: TStringBuilder;
  LNode: TNode;
  LQuote: Char;
  LOpen: Integer;

  procedure Attributes(ANode: TNode);
  var
    LItem: TAttr;
  begin
    for LItem in NodeAttrs(ANode, ATime) do
    begin
      if Pos('"', LItem.Value) > 0 then
        LQuote := ''''
      else
        LQuote := '"';
      LBuilder.Append(' ').Append(LItem.Name).Append('=').Append(LQuote).Append(LItem.Value).Append(LQuote);
    end;
  end;

begin
  LBuilder := TStringBuilder.Create;
  try
    LBuilder.Append('<svg viewBox="').Append(FBox).Append('"');
    LOpen := 0;
    if (Length(AShape.Chain) > 0) and (AShape.Chain[0].Name = 'svg') then
      Attributes(AShape.Chain[0]);
    LBuilder.Append('>').Append(FDefs);
    for LNode in AShape.Chain do
      if LNode.Name = 'g' then
      begin
        LBuilder.Append('<g');
        Attributes(LNode);
        LBuilder.Append('>');
        Inc(LOpen);
      end;
    LNode := AShape.Chain[High(AShape.Chain)];
    LBuilder.Append('<').Append(LNode.Name);
    Attributes(LNode);
    LBuilder.Append('/>');
    while LOpen > 0 do
    begin
      LBuilder.Append('</g>');
      Dec(LOpen);
    end;
    LBuilder.Append('</svg>');
    Result := LBuilder.ToString;
  finally
    LBuilder.Free;
  end;
end;

function TDaisyAnimatedSVG.LayersAt(ATime: Double): TDaisySVGLayers;
var
  LShape: TShape;
  LLayers: TDaisySVGLayers;
  LMat: TMat;
  LNode: TNode;
  I, LCount: Integer;
begin
  Seek(ATime);
  if FPlainOnly then
    Exit(FPlain);
  Result := nil;
  LCount := 0;
  for LShape in FShapes do
  begin
    if LShape.Dynamic then
      LLayers := TDaisySVG.Layers(Fragment(LShape, ATime))
    else
    begin
      if not LShape.Cached then
      begin
        LShape.Layers := TDaisySVG.Layers(Fragment(LShape, 0));
        LShape.Cached := True;
      end;
      LLayers := LShape.Layers;
    end;
    if Length(LLayers) = 0 then
      Continue;
    if LShape.Moves then
    begin
      LMat := Identity;
      for LNode in LShape.Chain do
        LMat := Multiply(LMat, NodeMatrix(LNode, ATime));
      LMat := ToBox(LMat);
    end;
    for I := 0 to High(LLayers) do
    begin
      if LCount >= Length(Result) then
        SetLength(Result, LCount + 8);
      Result[LCount] := LLayers[I];
      if LShape.Moves then
        ApplyMatrix(Result[LCount], LMat);
      Inc(LCount);
    end;
  end;
  SetLength(Result, LCount);
end;

end.
