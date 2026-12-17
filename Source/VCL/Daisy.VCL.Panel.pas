unit Daisy.VCL.Panel;

{
  TDaisyPanel - a themed container. It looks like a card but has no title or
  body; drop other controls on it.
}

interface

uses
  Winapi.Windows, System.Classes, System.Types, System.UITypes, System.Math,
  Vcl.Controls, Daisy.Theme, Daisy.VCL.Control;

type
  TDaisyPanel = class(TDaisyControl)
  protected
    function DefaultShadowSize: Integer; override;
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Style;
    property Background;
    property Bordered;
  end;

implementation

{ TDaisyPanel }

constructor TDaisyPanel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls];
  SetBounds(Left, Top, 320, 200);
end;

function TDaisyPanel.DefaultShadowSize: Integer;
begin
  Result := 2;
end;

function TDaisyPanel.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
var
  LTheme: TDaisyTheme;
begin
  LTheme := Theme;
  LTheme.Base100 := DaisyBaseColor(Theme, Background);
  LTheme.Base200 := LTheme.Base100;
  Result := DaisyResolveColors(LTheme, Variant, Style, dstNormal);

  // A panel has a stable surface rather than button hover states.
  case Style of
    dsSolid:
      begin
        Result.Border := TAlphaColors.Null;
        if Variant = dvDefault then
        begin
          Result.Background := LTheme.Base100;
          Result.Text := LTheme.BaseContent;
        end;
      end;
    dsOutline, dsDash:
      begin
        Result.Background := LTheme.Base100;
        Result.Text := LTheme.BaseContent;
        if Variant = dvDefault then
        begin
          Result.Border := LTheme.BorderColor;
          if (Style = dsOutline) and
            (ResolvedThemeKind in [dtWireframe, dtWinter, dtNord, dtSilk, dtBumblebee, dtLofi]) then
            Result.Border := DaisyMix(LTheme.Base100, LTheme.BaseContent, 0.2);
        end;
      end;
    dsSoft:
      begin
        Result.Border := TAlphaColors.Null;
        if Variant = dvDefault then
          Result.Background := LTheme.Base200;
        Result.Text := LTheme.BaseContent;
      end;
    dsGhost:
      Result.Background := LTheme.Base100;
  end;
  if not Bordered then
    Result.Border := TAlphaColors.Null
  else if (TAlphaColorRec(Result.Border).A = 0) or (Result.Border = Result.Background) then
    Result.Border := DaisyWithAlpha(LTheme.BaseContent, 0.2);
end;

end.
