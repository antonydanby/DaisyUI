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
  Result := DaisyResolveColors(LTheme, Variant, Style, dstNormal);
  if not Enabled then
    Exit;

  // A panel is not a button: its neutral look sits on base-100 and has no hover state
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
  end;
end;

end.
