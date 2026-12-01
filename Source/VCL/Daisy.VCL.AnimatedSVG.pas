unit Daisy.VCL.AnimatedSVG;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.Diagnostics,
  Daisy.Theme, Daisy.SVG, Daisy.SVG.Animated, Daisy.Animation, Daisy.VCL.SVGImage;

type
  TDaisyAnimatedSVG = class(TDaisySVGImage)
  strict private
    FAnimation: Daisy.SVG.Animated.TDaisyAnimatedSVG;
    FWatch: TStopwatch;
    FActive, FListening: Boolean;
    procedure SetActive(const Value: Boolean);
    procedure UpdateAnimation;
    procedure AnimationTick(Sender: TObject);
  protected
    procedure SVGChanged(Sender: TObject); override;
    procedure DrawSVG(const AColors: TDaisyColors; const ABox: TRectF); override;
    procedure Loaded; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Restart;
  published
    property Active: Boolean read FActive write SetActive default True;
  end;

implementation

constructor TDaisyAnimatedSVG.Create(AOwner: TComponent);
begin
  inherited;
  FActive := True;
  FWatch := TStopwatch.Create;
end;

destructor TDaisyAnimatedSVG.Destroy;
begin
  if FListening then
    DaisyAnimationClock.RemoveListener(AnimationTick);
  FAnimation.Free;
  inherited;
end;

procedure TDaisyAnimatedSVG.SVGChanged(Sender: TObject);
begin
  inherited;
  FreeAndNil(FAnimation);
  FAnimation := Daisy.SVG.Animated.TDaisyAnimatedSVG.Create(SVG.Text);
  Restart;
end;

procedure TDaisyAnimatedSVG.UpdateAnimation;
var
  LRun: Boolean;
begin
  LRun := FActive and (FAnimation <> nil) and FAnimation.Animated and
    not (csDesigning in ComponentState) and not (csLoading in ComponentState) and
    not (csDestroying in ComponentState);
  if LRun then
    FWatch.Start
  else
    FWatch.Stop;
  if LRun = FListening then
    Exit;
  FListening := LRun;
  if FListening then
    DaisyAnimationClock.AddListener(AnimationTick)
  else
    DaisyAnimationClock.RemoveListener(AnimationTick);
end;

procedure TDaisyAnimatedSVG.Loaded;
begin
  inherited;
  UpdateAnimation;
end;

procedure TDaisyAnimatedSVG.SetActive(const Value: Boolean);
begin
  if FActive = Value then
    Exit;
  FActive := Value;
  UpdateAnimation;
  Invalidate;
end;

procedure TDaisyAnimatedSVG.Restart;
begin
  FWatch.Reset;
  UpdateAnimation;
  Invalidate;
end;

procedure TDaisyAnimatedSVG.AnimationTick(Sender: TObject);
begin
  if FListening and HandleAllocated and Showing then
    Invalidate;
end;

procedure TDaisyAnimatedSVG.DrawSVG(const AColors: TDaisyColors; const ABox: TRectF);
var
  LLayers: TDaisySVGLayers;
begin
  if FAnimation = nil then
    Exit;
  LLayers := FAnimation.LayersAt(FWatch.Elapsed.TotalSeconds);
  if not Colored then
    LLayers := TDaisySVG.Monochrome(LLayers);
  DrawSVGLayers(LLayers, ABox, AColors.Text);
end;

end.
