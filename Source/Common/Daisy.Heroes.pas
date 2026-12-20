unit Daisy.Heroes;

{
  Layout maths for TDaisyHero / TDaisyFmxHero: where the figure goes and which area is left for the
  title, the text and the controls placed on the hero. Shared by both frameworks.
}

interface

uses
  System.Types, System.Math;

type
  TDaisyHeroFigurePlacement = (hfpLeft, hfpRight);

  TDaisyHeroLayout = record
    Figure: TRectF;
    HasFigure: Boolean;
    // The area for the title, text and controls
    TextRect: TRectF;
    // True when there is no figure: the text is centred in a narrow column
    Centered: Boolean;
  end;

const
  CHeroPadding = 32;
  CHeroFigureGap = 40;
  CHeroColumnWidth = 480;
  CHeroBlockGap = 16;

function DaisyHeroLayout(const AContent: TRectF; AHasFigure: Boolean;
  APlacement: TDaisyHeroFigurePlacement; AScale: Single): TDaisyHeroLayout;

implementation

function DaisyHeroLayout(const AContent: TRectF; AHasFigure: Boolean;
  APlacement: TDaisyHeroFigurePlacement; AScale: Single): TDaisyHeroLayout;
var
  LArea: TRectF;
  LSide, LColumn: Single;
begin
  LArea := AContent;
  LArea.Inflate(-CHeroPadding * AScale, -CHeroPadding * AScale);
  if (LArea.Width < 1) or (LArea.Height < 1) then
    LArea := AContent;
  Result.HasFigure := AHasFigure;
  Result.Centered := not AHasFigure;
  if not AHasFigure then
  begin
    LColumn := Min(LArea.Width, CHeroColumnWidth * AScale);
    Result.Figure := TRectF.Empty;
    Result.TextRect := RectF(LArea.CenterPoint.X - LColumn / 2, LArea.Top, LArea.CenterPoint.X + LColumn / 2,
      LArea.Bottom);
    Exit;
  end;
  LSide := Max(1, Min(LArea.Height, LArea.Width * 0.4));
  if APlacement = hfpLeft then
  begin
    Result.Figure := RectF(LArea.Left, LArea.CenterPoint.Y - LSide / 2, LArea.Left + LSide,
      LArea.CenterPoint.Y + LSide / 2);
    Result.TextRect := RectF(Result.Figure.Right + CHeroFigureGap * AScale, LArea.Top, LArea.Right,
      LArea.Bottom);
  end
  else
  begin
    Result.Figure := RectF(LArea.Right - LSide, LArea.CenterPoint.Y - LSide / 2, LArea.Right,
      LArea.CenterPoint.Y + LSide / 2);
    Result.TextRect := RectF(LArea.Left, LArea.Top, Result.Figure.Left - CHeroFigureGap * AScale,
      LArea.Bottom);
  end;
end;

end.
