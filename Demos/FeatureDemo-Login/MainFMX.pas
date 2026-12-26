unit MainFMX;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.FMX.Control, Daisy.FMX.Alert, Daisy.FMX.Badge, Daisy.FMX.Button, Daisy.FMX.CheckBox, Daisy.FMX.FormStyler, Daisy.FMX.Labels, Daisy.FMX.List, Daisy.FMX.PageControl, Daisy.FMX.Panel, Daisy.FMX.SVGImage, Daisy.FMX.Select, Daisy.FMX.TextInput, Daisy.FMX.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyFmxPanel;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabSignIn: TDaisyFmxTabSheet;
    pnlBrand: TDaisyFmxPanel;
    bdgBrand: TDaisyFmxBadge;
    lblBrandTitle: TDaisyFmxLabel;
    lblBrandText: TDaisyFmxLabel;
    imgWorkspace: TDaisyFmxSVGImage;
    lblBrandFoot: TDaisyFmxLabel;
    pnlSignIn: TDaisyFmxPanel;
    lblSignTitle: TDaisyFmxLabel;
    lblSignNote: TDaisyFmxLabel;
    edtEmailLabel: TDaisyFmxLabel;
    edtEmail: TDaisyFmxTextInput;
    edtPasswordLabel: TDaisyFmxLabel;
    edtPassword: TDaisyFmxTextInput;
    chkRemember: TDaisyFmxCheckBox;
    chkShowPassword: TDaisyFmxCheckBox;
    btnSignIn: TDaisyFmxButton;
    btnCreateAccount: TDaisyFmxButton;
    btnForgot: TDaisyFmxButton;
    alertSignIn: TDaisyFmxAlert;
    tabCreate: TDaisyFmxTabSheet;
    pnlCreateInfo: TDaisyFmxPanel;
    lblCreateTitle: TDaisyFmxLabel;
    listBenefits: TDaisyFmxList;
    alertCreateNote: TDaisyFmxAlert;
    pnlCreate: TDaisyFmxPanel;
    lblCreateHeading: TDaisyFmxLabel;
    edtNameLabel: TDaisyFmxLabel;
    edtName: TDaisyFmxTextInput;
    edtNewEmailLabel: TDaisyFmxLabel;
    edtNewEmail: TDaisyFmxTextInput;
    edtNewPasswordLabel: TDaisyFmxLabel;
    edtNewPassword: TDaisyFmxTextInput;
    edtConfirmLabel: TDaisyFmxLabel;
    edtConfirm: TDaisyFmxTextInput;
    chkTerms: TDaisyFmxCheckBox;
    btnRegister: TDaisyFmxButton;
    alertRegister: TDaisyFmxAlert;
    tabReset: TDaisyFmxTabSheet;
    pnlReset: TDaisyFmxPanel;
    bdgReset: TDaisyFmxBadge;
    lblResetTitle: TDaisyFmxLabel;
    lblResetNote: TDaisyFmxLabel;
    edtResetEmailLabel: TDaisyFmxLabel;
    edtResetEmail: TDaisyFmxTextInput;
    btnReset: TDaisyFmxButton;
    alertReset: TDaisyFmxAlert;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BaseColourSelectChange(Sender: TObject);
    procedure ThemeSelectChange(Sender: TObject);
    procedure ThemeControllerChange(Sender: TObject);
    procedure TitleBarChange(Sender: TObject);
    procedure RTLChange(Sender: TObject);
    procedure ShowPasswordChange(Sender: TObject);
    procedure SignInClick(Sender: TObject);
    procedure ShowCreateClick(Sender: TObject);
    procedure ShowResetClick(Sender: TObject);
    procedure RegisterClick(Sender: TObject);
    procedure ResetClick(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
    function ValidEmail(const AValue: string): Boolean;
    procedure ThemeChanged(Sender: TObject);
  end;

var
  UseCaseForm: TUseCaseForm;

implementation

{$R *.fmx}

procedure TUseCaseForm.FormCreate(Sender: TObject);
begin
  Styler.Background := dbBase200;
  DaisyThemes.AddListener(ThemeChanged);
  Styler.ApplyTheme(dtLight);
  ThemeChanged(Self);
end;

procedure TUseCaseForm.FormDestroy(Sender: TObject);
begin
  DaisyRemoveThemeListener(ThemeChanged);
end;

procedure TUseCaseForm.FormShow(Sender: TObject);
begin
  TitleBarChange(Sender);
end;

procedure TUseCaseForm.ThemeChanged(Sender: TObject);
begin
  FUpdatingTheme := True;
  try
    selTheme.ItemIndex := selTheme.Items.IndexOf(DaisyThemeCaption(DaisyThemes.Current));
  finally
    FUpdatingTheme := False;
  end;
end;

procedure TUseCaseForm.ThemeSelectChange(Sender: TObject);
begin
  if not FUpdatingTheme and (selTheme.ItemIndex >= 0) then
    Styler.ApplyTheme(DaisyThemeFromCaption(selTheme.Items[selTheme.ItemIndex]));
end;

procedure TUseCaseForm.ThemeControllerChange(Sender: TObject);
begin
  ThemeChanged(Sender);
end;

procedure TUseCaseForm.TitleBarChange(Sender: TObject);
begin
  Styler.ThemedTitleBar := chkTitleBar.Checked;
end;

procedure TUseCaseForm.RTLChange(Sender: TObject);
const
  Modes: array[Boolean] of TBiDiMode = (bdLeftToRight, bdRightToLeft);
begin
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

function TUseCaseForm.ValidEmail(const AValue: string): Boolean;
var
  S: string;
  P: Integer;
begin
  S := Trim(AValue);
  P := Pos('@', S);
  Result := (P > 1) and (P < Length(S) - 2) and
    (Pos('@', Copy(S, P + 1, MaxInt)) = 0) and
    (Pos('.', Copy(S, P + 2, MaxInt)) > 0) and (Pos(' ', S) = 0);
end;

procedure TUseCaseForm.ShowPasswordChange(Sender: TObject);
begin
  if chkShowPassword.Checked then
    edtPassword.PasswordChar := #0
  else
    edtPassword.PasswordChar := '*';
end;

procedure TUseCaseForm.SignInClick(Sender: TObject);
begin
  alertSignIn.Variant := dvWarning;
  if not ValidEmail(edtEmail.Text) then
    alertSignIn.Text := 'Enter an email address such as name@example.test.'
  else if edtPassword.Text = '' then
    alertSignIn.Text := 'Enter a password to try the local sign-in flow.'
  else
  begin
    alertSignIn.Variant := dvSuccess;
    alertSignIn.Text := 'Demo sign-in accepted. No authentication request was made.';
    edtPassword.Text := '';
    chkShowPassword.Checked := False;
    if chkRemember.Checked then
      lblStatusLine.Text := 'Remember-device choice is demonstrated only; no data was saved.'
    else
      lblStatusLine.Text := 'Local sign-in flow completed. No account data was sent or saved.';
  end;
end;

procedure TUseCaseForm.ShowCreateClick(Sender: TObject);
begin
  pcMain.ActivePage := tabCreate;
end;

procedure TUseCaseForm.ShowResetClick(Sender: TObject);
begin
  edtResetEmail.Text := edtEmail.Text;
  pcMain.ActivePage := tabReset;
end;

procedure TUseCaseForm.RegisterClick(Sender: TObject);
begin
  alertRegister.Variant := dvWarning;
  if Trim(edtName.Text) = '' then
    alertRegister.Text := 'Enter your name.'
  else if not ValidEmail(edtNewEmail.Text) then
    alertRegister.Text := 'Enter a valid email address.'
  else if Length(edtNewPassword.Text) < 8 then
    alertRegister.Text := 'Use at least eight characters for the sample password.'
  else if edtNewPassword.Text <> edtConfirm.Text then
    alertRegister.Text := 'The passwords do not match.'
  else if not chkTerms.Checked then
    alertRegister.Text := 'Accept the sample terms to continue.'
  else
  begin
    alertRegister.Variant := dvSuccess;
    alertRegister.Text := 'Form validated. No account was created and no data was saved.';
    edtNewPassword.Text := '';
    edtConfirm.Text := '';
  end;
end;

procedure TUseCaseForm.ResetClick(Sender: TObject);
begin
  alertReset.Variant := dvWarning;
  if not ValidEmail(edtResetEmail.Text) then
    alertReset.Text := 'Enter a valid email address.'
  else
  begin
    alertReset.Variant := dvSuccess;
    alertReset.Text := 'Demo reset request validated. No email was sent.';
  end;
end;

procedure TUseCaseForm.BaseColourSelectChange(Sender: TObject);
begin
  case BaseColourSelect.ItemIndex of
    0: Styler.Background := dbBase100;
    1: Styler.Background := dbBase200;
    2: Styler.Background := dbBase300;
  end;
end;

end.
