unit Daisy.FMX.FormStyler;

{
  TDaisyFmxFormStyler - non-visual component. Drop one on a form to make the form
  follow the current Daisy theme: the form fill, the non-client title bar
  (TDaisyControl.ThemedTitleBar, Windows) and the font colour of standard labels
  and check boxes. ApplyTheme switches the theme for the whole application.
}

interface

uses
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Graphics, FMX.Forms,
  FMX.StdCtrls, Daisy.Theme;

type
  TDaisyFmxFormStyler = class(TComponent)
  strict private
    FTheme: TDaisyThemeKind;
    FThemedTitleBar: Boolean;
    FStyleForm: Boolean;
    FBackground: TDaisyBackground;
    FStyleStdControls: Boolean;
    procedure SetTheme(const Value: TDaisyThemeKind);
    procedure SetThemedTitleBar(const Value: Boolean);
    procedure SetStyleForm(const Value: Boolean);
    procedure SetBackground(const Value: TDaisyBackground);
    procedure ReadLegacyBackground(Reader: TReader);
    procedure SetStyleStdControls(const Value: Boolean);
    function OwnerForm: TCustomForm;
    function IsRuntime: Boolean;
    procedure GlobalThemeChanged(Sender: TObject);
  protected
    procedure DefineProperties(Filer: TFiler); override;
    procedure Loaded; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    // Makes aTheme the current theme of every Daisy control and restyles the form
    procedure ApplyTheme(const aTheme: TDaisyThemeKind);
    // Re-applies the current theme to the form without changing it
    procedure Refresh;
  published
    property Theme: TDaisyThemeKind read FTheme write SetTheme default dtLight;
    property ThemedTitleBar: Boolean read FThemedTitleBar write SetThemedTitleBar default True;
    // Fills the form background with the theme's base colour
    property StyleForm: Boolean read FStyleForm write SetStyleForm default True;
    // Which base surface is seated in Base-200, the form canvas. Base-100 swaps Base-100 and
    // Base-200, Base-300 swaps Base-200 and Base-300; Base-200 keeps the theme's own values.
    property Background: TDaisyBackground read FBackground write SetBackground default dbBase200;
    // Colours the font of the form's plain TLabel / TCheckBox controls
    property StyleStdControls: Boolean read FStyleStdControls write SetStyleStdControls default True;
  end;

implementation

uses
  Daisy.FMX.Control;

constructor TDaisyFmxFormStyler.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTheme := dtLight;
  FThemedTitleBar := True;
  FStyleForm := True;
  FBackground := dbBase200;
  FStyleStdControls := True;
  DaisyThemes.AddListener(GlobalThemeChanged);
end;

destructor TDaisyFmxFormStyler.Destroy;
begin
  DaisyRemoveThemeListener(GlobalThemeChanged);
  inherited;
end;

function TDaisyFmxFormStyler.IsRuntime: Boolean;
begin
  Result := not (csLoading in ComponentState) and not (csDesigning in ComponentState);
end;

function TDaisyFmxFormStyler.OwnerForm: TCustomForm;
begin
  if Owner is TCustomForm then
    Result := TCustomForm(Owner)
  else
    Result := nil;
end;

procedure TDaisyFmxFormStyler.ReadLegacyBackground(Reader: TReader);
begin
  if Reader.ReadBoolean then
    Background := dbBase200
  else
    Background := dbBase100;
end;

procedure TDaisyFmxFormStyler.DefineProperties(Filer: TFiler);
begin
  inherited;
  Filer.DefineProperty('Base200Background', ReadLegacyBackground, nil, False);
end;

procedure TDaisyFmxFormStyler.Loaded;
begin
  inherited;
  if csDesigning in ComponentState then
  begin
    Refresh;
    Exit;
  end;
  TDaisyControl.ThemedTitleBar := FThemedTitleBar;
  ApplyTheme(FTheme);
  // the form window only exists once the form is shown
  TThread.ForceQueue(nil, TDaisyControl.ApplyTitleBars);
end;

procedure TDaisyFmxFormStyler.GlobalThemeChanged(Sender: TObject);
begin
  if not (csDesigning in ComponentState) or (FTheme = dtInherit) then
    Refresh;
end;

procedure TDaisyFmxFormStyler.ApplyTheme(const aTheme: TDaisyThemeKind);
begin
  if csDesigning in ComponentState then
  begin
    FTheme := aTheme;
    Refresh;
    Exit;
  end;
  if aTheme = dtInherit then
    FTheme := DaisyThemes.Current
  else
    FTheme := aTheme;
  DaisyThemes.Apply(FTheme, FBackground);
  Refresh;
end;

procedure TDaisyFmxFormStyler.Refresh;
  procedure RepaintDaisyControls(AOwner: TComponent);
  var
    J: Integer;
    LComponent: TComponent;
  begin
    for J := 0 to AOwner.ComponentCount - 1 do
    begin
      LComponent := AOwner.Components[J];
      if not (csDestroying in LComponent.ComponentState) then
      begin
        if LComponent is TDaisyControl then
          TDaisyControl(LComponent).Repaint;
        RepaintDaisyControls(LComponent);
      end;
    end;
  end;
var
  LForm: TCustomForm;
  LTheme: TDaisyTheme;
  LComp: TComponent;
  I: Integer;
begin
  LForm := OwnerForm;
  if (LForm = nil) or (csDestroying in LForm.ComponentState) then
    Exit;
  if csDesigning in ComponentState then
    LTheme := DaisyGetTheme(FTheme, FBackground)
  else
    LTheme := DaisyGetTheme(dtInherit);
  if FStyleForm then
  begin
    LForm.Fill.Kind := TBrushKind.Solid;
    LForm.Fill.Color := LTheme.Base200;
  end;
  if FStyleStdControls then
    for I := 0 to LForm.ComponentCount - 1 do
    begin
      LComp := LForm.Components[I];
      if LComp is TLabel then
      begin
        TLabel(LComp).StyledSettings := TLabel(LComp).StyledSettings - [TStyledSetting.FontColor];
        TLabel(LComp).TextSettings.FontColor := LTheme.BaseContent;
      end
      else if LComp is TCheckBox then
      begin
        TCheckBox(LComp).StyledSettings := TCheckBox(LComp).StyledSettings - [TStyledSetting.FontColor];
        TCheckBox(LComp).TextSettings.FontColor := LTheme.BaseContent;
      end;
    end;
  if FThemedTitleBar and not (csDesigning in ComponentState) then
    TDaisyControl.ApplyTitleBars;
  if csDesigning in ComponentState then
    RepaintDaisyControls(LForm);
  LForm.Invalidate;
end;

procedure TDaisyFmxFormStyler.SetTheme(const Value: TDaisyThemeKind);
begin
  if FTheme = Value then
    Exit;
  FTheme := Value;
  if not (csLoading in ComponentState) then
    ApplyTheme(Value);
end;

procedure TDaisyFmxFormStyler.SetThemedTitleBar(const Value: Boolean);
begin
  FThemedTitleBar := Value;
  if IsRuntime then
    if TDaisyControl.ThemedTitleBar <> Value then
      TDaisyControl.ThemedTitleBar := Value
    else
      TDaisyControl.ApplyTitleBars // FormShow may repeat the setting after the startup queue ran.
  else if (csDesigning in ComponentState) and not (csLoading in ComponentState) then
    Refresh;
end;

procedure TDaisyFmxFormStyler.SetStyleForm(const Value: Boolean);
begin
  if FStyleForm <> Value then
  begin
    FStyleForm := Value;
    if not (csLoading in ComponentState) then
      Refresh;
  end;
end;

procedure TDaisyFmxFormStyler.SetBackground(const Value: TDaisyBackground);
begin
  if FBackground <> Value then
  begin
    FBackground := Value;
    if not (csLoading in ComponentState) then
      ApplyTheme(FTheme);
  end;
end;

procedure TDaisyFmxFormStyler.SetStyleStdControls(const Value: Boolean);
begin
  if FStyleStdControls <> Value then
  begin
    FStyleStdControls := Value;
    if not (csLoading in ComponentState) then
      Refresh;
  end;
end;

end.
