unit Daisy.Drawers;

{
  The DaisyUI "drawer": a side panel that slides in over the page (a dimmed overlay behind it), or
  sits next to the page (inline). This unit holds what the VCL and FMX drawers share: the enumerations
  and the layout maths.

  Unlike the web component, whose drawer root also holds the page, a Delphi drawer is just the side
  panel: the page is whatever else sits in the same parent. The drawer overlays or pushes it.
}

interface

type
  // Which edge of the parent the drawer belongs to (daisyUI's default and drawer-end).
  // In a right-to-left layout the edges swap.
  TDaisyDrawerPlacement = (ddpStart, ddpEnd);

  // ddmOverlay: the drawer slides over the page and dims it (the daisyUI drawer);
  // ddmInline: the drawer takes its own space beside the page (drawer-open)
  TDaisyDrawerMode = (ddmOverlay, ddmInline);

  TDaisyDrawerLayout = record
    // False when nothing of the drawer shows
    Visible: Boolean;
    // Position and size of the drawer control, in the parent's client coordinates
    Left: Integer;
    Width: Integer;
    // The part of the drawer that shows
    Shown: Integer;
  end;

const
  // The overlay behind an open drawer: daisyUI's drawer-overlay is black at 40 %
  CDaisyDrawerOverlayAlpha = 0.4;
  CDaisyDrawerSeconds = 0.3;
  CDaisyDrawerDefaultWidth = 320; // w-80
  CDaisyDrawerDefaultRail = 56;   // w-14

// Where the drawer goes for AProgress (0 = closed, 1 = open). The closed state still shows
// ARailWidth pixels (0 for nothing). AParentWidth caps the drawer's width.
function DaisyDrawerLayout(AParentWidth, ASideWidth, ARailWidth: Integer; AInline, AAtEnd: Boolean;
  AProgress: Double): TDaisyDrawerLayout;

// True when the parent is wide enough (APinWidth > 0) for the drawer to stay open beside the page
// (daisyUI's lg:drawer-open)
function DaisyDrawerPinned(AParentWidth, APinWidth: Integer): Boolean;

// Ease-out for the slide
function DaisyDrawerEase(AValue: Double): Double;

implementation

uses
  System.Math;

function DaisyDrawerLayout(AParentWidth, ASideWidth, ARailWidth: Integer; AInline, AAtEnd: Boolean;
  AProgress: Double): TDaisyDrawerLayout;
var
  LSide, LRail: Integer;
begin
  LSide := Max(0, Min(ASideWidth, AParentWidth));
  LRail := Max(0, Min(ARailWidth, LSide));
  AProgress := Max(0.0, Min(1.0, AProgress));
  Result.Shown := LRail + Round((LSide - LRail) * AProgress);
  Result.Visible := Result.Shown > 0;
  if AInline then
    Result.Width := Result.Shown
  else
    Result.Width := LSide;
  if AAtEnd then
    Result.Left := AParentWidth - Result.Shown
  else
    Result.Left := Result.Shown - Result.Width;
end;

function DaisyDrawerPinned(AParentWidth, APinWidth: Integer): Boolean;
begin
  Result := (APinWidth > 0) and (AParentWidth >= APinWidth);
end;

function DaisyDrawerEase(AValue: Double): Double;
begin
  AValue := Max(0.0, Min(1.0, AValue));
  Result := 1 - Power(1 - AValue, 3);
end;

end.
