unit Daisy.Tooltips;

{
  Shared tooltip rules (the daisyUI "tooltip") for the VCL and FMX controls.

  A tooltip is not a control of its own: any Daisy control shows one through its
  Hint / ShowHint properties. This unit holds what both frameworks need to agree on:
  the placement and alignment enums, the metrics and the geometry of the bubble and
  its arrow.

  Metrics are the daisyUI ones at 100 % scale: padding 8 x 4, 14 px text, a 10 x 4
  arrow and an 8 px gap between the target and the bubble, at most 320 px wide.
}

interface

uses
  System.Types, System.Math, Daisy.Theme;

type
  // tooltip-top / -bottom / -left / -right: the side of the control the bubble sits on
  TDaisyHintPlacement = (dhpTop, dhpBottom, dhpLeft, dhpRight);

  // tooltip-start / -center / -end: where along that side the bubble lines up
  TDaisyHintAlign = (dhaStart, dhaCenter, dhaEnd);

  TDaisyHintGeometry = record
    // Screen rectangle of the whole tooltip: the bubble plus its arrow
    Window: TRect;
    // Everything below is relative to Window.TopLeft
    Bubble: TRectF;
    ArrowTip, ArrowBase1, ArrowBase2: TPointF;
    // The side the bubble ended up on (it flips when there is no room on the wanted side)
    Placement: TDaisyHintPlacement;
  end;

const
  CDaisyHintPaddingX = 8;
  CDaisyHintPaddingY = 4;
  CDaisyHintGap = 8;
  CDaisyHintArrowWidth = 10;
  CDaisyHintArrowHeight = 4;
  CDaisyHintMaxWidth = 320;
  CDaisyHintFontSize = 14;
  CDaisyHintSVGSize = 48;
  // Seconds the bubble takes to fade in (daisyUI: opacity .2s)
  CDaisyHintFadeSeconds = 0.18;

// The fill and text colour of the bubble; the default variant is the neutral one
function DaisyHintPalette(const ATheme: TDaisyTheme; AVariant: TDaisyVariant): TDaisyPalette;

// Places a bubble of ABubble pixels next to ATarget (both in screen coordinates).
// AScale is the DPI scale (1 = 96 dpi), ARadius the bubble's corner radius in pixels,
// AWork the area the bubble must stay inside, ARtl mirrors start / end for top and bottom.
function DaisyHintLayout(const ATarget: TRect; const ABubble: TSize;
  APlacement: TDaisyHintPlacement; AAlign: TDaisyHintAlign; ARadius, AScale: Single;
  const AWork: TRect; ARtl: Boolean): TDaisyHintGeometry;

implementation

function DaisyHintPalette(const ATheme: TDaisyTheme; AVariant: TDaisyVariant): TDaisyPalette;
begin
  if AVariant = dvDefault then
    AVariant := dvNeutral;
  Result := DaisyVariantPalette(ATheme, AVariant);
end;

function DaisyHintLayout(const ATarget: TRect; const ABubble: TSize;
  APlacement: TDaisyHintPlacement; AAlign: TDaisyHintAlign; ARadius, AScale: Single;
  const AWork: TRect; ARtl: Boolean): TDaisyHintGeometry;
var
  LGap, LArrowW, LArrowH, LW, LH, LInset, LCentre: Single;
  LTarget, LWork, LBubble, LBounds: TRectF;
  LPlace, LOpposite: TDaisyHintPlacement;
  LAlign: TDaisyHintAlign;
  LOrigin: TPointF;
  LTip, LBase1, LBase2: TPointF;

  function Place(APlace: TDaisyHintPlacement): TRectF;
  var
    X, Y: Single;
  begin
    if APlace in [dhpTop, dhpBottom] then
    begin
      case LAlign of
        dhaStart: X := LTarget.Left;
        dhaCenter: X := (LTarget.Left + LTarget.Right - LW) / 2;
      else
        X := LTarget.Right - LW;
      end;
      X := Max(LWork.Left, Min(X, LWork.Right - LW));
      if APlace = dhpTop then
        Y := LTarget.Top - LGap - LH
      else
        Y := LTarget.Bottom + LGap;
    end
    else
    begin
      case AAlign of
        dhaStart: Y := LTarget.Top;
        dhaCenter: Y := (LTarget.Top + LTarget.Bottom - LH) / 2;
      else
        Y := LTarget.Bottom - LH;
      end;
      Y := Max(LWork.Top, Min(Y, LWork.Bottom - LH));
      if APlace = dhpLeft then
        X := LTarget.Left - LGap - LW
      else
        X := LTarget.Right + LGap;
    end;
    Result := RectF(X, Y, X + LW, Y + LH);
  end;

  function Fits(APlace: TDaisyHintPlacement): Boolean;
  var
    R: TRectF;
  begin
    R := Place(APlace);
    case APlace of
      dhpTop: Result := R.Top - LArrowH >= LWork.Top;
      dhpBottom: Result := R.Bottom + LArrowH <= LWork.Bottom;
      dhpLeft: Result := R.Left - LArrowH >= LWork.Left;
    else
      Result := R.Right + LArrowH <= LWork.Right;
    end;
  end;

begin
  LGap := CDaisyHintGap * AScale;
  LArrowW := CDaisyHintArrowWidth * AScale;
  LArrowH := CDaisyHintArrowHeight * AScale;
  LW := ABubble.cx;
  LH := ABubble.cy;
  LTarget := RectF(ATarget.Left, ATarget.Top, ATarget.Right, ATarget.Bottom);
  LWork := RectF(AWork.Left, AWork.Top, AWork.Right, AWork.Bottom);

  LAlign := AAlign;
  if ARtl and (APlacement in [dhpTop, dhpBottom]) then
    case AAlign of
      dhaStart: LAlign := dhaEnd;
      dhaEnd: LAlign := dhaStart;
    end;

  LPlace := APlacement;
  case APlacement of
    dhpTop: LOpposite := dhpBottom;
    dhpBottom: LOpposite := dhpTop;
    dhpLeft: LOpposite := dhpRight;
  else
    LOpposite := dhpLeft;
  end;
  if (not Fits(LPlace)) and Fits(LOpposite) then
    LPlace := LOpposite;
  LBubble := Place(LPlace);

  // The arrow points at the middle of the target, kept on the straight part of the edge
  if LPlace in [dhpTop, dhpBottom] then
  begin
    LCentre := (LTarget.Left + LTarget.Right) / 2;
    LInset := Min(ARadius + LArrowW / 2, LW / 2);
    LCentre := Max(LBubble.Left + LInset, Min(LCentre, LBubble.Right - LInset));
    if LPlace = dhpTop then
    begin
      LBase1 := PointF(LCentre - LArrowW / 2, LBubble.Bottom - 0.5);
      LBase2 := PointF(LCentre + LArrowW / 2, LBubble.Bottom - 0.5);
      LTip := PointF(LCentre, LBubble.Bottom + LArrowH);
    end
    else
    begin
      LBase1 := PointF(LCentre - LArrowW / 2, LBubble.Top + 0.5);
      LBase2 := PointF(LCentre + LArrowW / 2, LBubble.Top + 0.5);
      LTip := PointF(LCentre, LBubble.Top - LArrowH);
    end;
  end
  else
  begin
    LCentre := (LTarget.Top + LTarget.Bottom) / 2;
    LInset := Min(ARadius + LArrowW / 2, LH / 2);
    LCentre := Max(LBubble.Top + LInset, Min(LCentre, LBubble.Bottom - LInset));
    if LPlace = dhpLeft then
    begin
      LBase1 := PointF(LBubble.Right - 0.5, LCentre - LArrowW / 2);
      LBase2 := PointF(LBubble.Right - 0.5, LCentre + LArrowW / 2);
      LTip := PointF(LBubble.Right + LArrowH, LCentre);
    end
    else
    begin
      LBase1 := PointF(LBubble.Left + 0.5, LCentre - LArrowW / 2);
      LBase2 := PointF(LBubble.Left + 0.5, LCentre + LArrowW / 2);
      LTip := PointF(LBubble.Left - LArrowH, LCentre);
    end;
  end;

  LBounds := LBubble;
  LBounds.Left := Min(LBounds.Left, LTip.X);
  LBounds.Top := Min(LBounds.Top, LTip.Y);
  LBounds.Right := Max(LBounds.Right, LTip.X);
  LBounds.Bottom := Max(LBounds.Bottom, LTip.Y);
  Result.Window := Rect(Floor(LBounds.Left), Floor(LBounds.Top), Ceil(LBounds.Right), Ceil(LBounds.Bottom));
  LOrigin := PointF(Result.Window.Left, Result.Window.Top);
  Result.Bubble := RectF(LBubble.Left - LOrigin.X, LBubble.Top - LOrigin.Y,
    LBubble.Right - LOrigin.X, LBubble.Bottom - LOrigin.Y);
  Result.ArrowTip := PointF(LTip.X - LOrigin.X, LTip.Y - LOrigin.Y);
  Result.ArrowBase1 := PointF(LBase1.X - LOrigin.X, LBase1.Y - LOrigin.Y);
  Result.ArrowBase2 := PointF(LBase2.X - LOrigin.X, LBase2.Y - LOrigin.Y);
  Result.Placement := LPlace;
end;

end.
