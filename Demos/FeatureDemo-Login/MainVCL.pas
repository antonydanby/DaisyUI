unit MainVCL;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.VCL.Control, Daisy.VCL.Alert, Daisy.VCL.Badge, Daisy.VCL.Button, Daisy.VCL.CheckBox, Daisy.VCL.FormStyler, Daisy.VCL.Labels, Daisy.VCL.List, Daisy.VCL.PageControl, Daisy.VCL.Panel, Daisy.VCL.SVGImage, Daisy.VCL.Select, Daisy.VCL.TextInput, Daisy.VCL.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabSignIn: TDaisyTabSheet;
    pnlBrand: TDaisyPanel;
    bdgBrand: TDaisyBadge;
    lblBrandTitle: TDaisyLabel;
    lblBrandText: TDaisyLabel;
    imgWorkspace: TDaisySVGImage;
    lblBrandFoot: TDaisyLabel;
    pnlSignIn: TDaisyPanel;
    lblSignTitle: TDaisyLabel;
    lblSignNote: TDaisyLabel;
    edtEmailLabel: TDaisyLabel;
    edtEmail: TDaisyTextInput;
    edtPasswordLabel: TDaisyLabel;
    edtPassword: TDaisyTextInput;
    chkRemember: TDaisyCheckBox;
    chkShowPassword: TDaisyCheckBox;
    btnSignIn: TDaisyButton;
    btnCreateAccount: TDaisyButton;
    btnForgot: TDaisyButton;
    alertSignIn: TDaisyAlert;
    tabCreate: TDaisyTabSheet;
    pnlCreateInfo: TDaisyPanel;
    lblCreateTitle: TDaisyLabel;
    listBenefits: TDaisyList;
    alertCreateNote: TDaisyAlert;
    pnlCreate: TDaisyPanel;
    lblCreateHeading: TDaisyLabel;
    edtNameLabel: TDaisyLabel;
    edtName: TDaisyTextInput;
    edtNewEmailLabel: TDaisyLabel;
    edtNewEmail: TDaisyTextInput;
    edtNewPasswordLabel: TDaisyLabel;
    edtNewPassword: TDaisyTextInput;
    edtConfirmLabel: TDaisyLabel;
    edtConfirm: TDaisyTextInput;
    chkTerms: TDaisyCheckBox;
    btnRegister: TDaisyButton;
    alertRegister: TDaisyAlert;
    tabReset: TDaisyTabSheet;
    pnlReset: TDaisyPanel;
    bdgReset: TDaisyBadge;
    lblResetTitle: TDaisyLabel;
    lblResetNote: TDaisyLabel;
    edtResetEmailLabel: TDaisyLabel;
    edtResetEmail: TDaisyTextInput;
    btnReset: TDaisyButton;
    alertReset: TDaisyAlert;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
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

{$R *.dfm}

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
    alertSignIn.Caption := 'Enter an email address such as name@example.test.'
  else if edtPassword.Text = '' then
    alertSignIn.Caption := 'Enter a password to try the local sign-in flow.'
  else
  begin
    alertSignIn.Variant := dvSuccess;
    alertSignIn.Caption := 'Demo sign-in accepted. No authentication request was made.';
    edtPassword.Text := '';
    chkShowPassword.Checked := False;
    if chkRemember.Checked then
      lblStatusLine.Caption := 'Remember-device choice is demonstrated only; no data was saved.'
    else
      lblStatusLine.Caption := 'Local sign-in flow completed. No account data was sent or saved.';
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
    alertRegister.Caption := 'Enter your name.'
  else if not ValidEmail(edtNewEmail.Text) then
    alertRegister.Caption := 'Enter a valid email address.'
  else if Length(edtNewPassword.Text) < 8 then
    alertRegister.Caption := 'Use at least eight characters for the sample password.'
  else if edtNewPassword.Text <> edtConfirm.Text then
    alertRegister.Caption := 'The passwords do not match.'
  else if not chkTerms.Checked then
    alertRegister.Caption := 'Accept the sample terms to continue.'
  else
  begin
    alertRegister.Variant := dvSuccess;
    alertRegister.Caption := 'Form validated. No account was created and no data was saved.';
    edtNewPassword.Text := '';
    edtConfirm.Text := '';
  end;
end;

procedure TUseCaseForm.ResetClick(Sender: TObject);
begin
  alertReset.Variant := dvWarning;
  if not ValidEmail(edtResetEmail.Text) then
    alertReset.Caption := 'Enter a valid email address.'
  else
  begin
    alertReset.Variant := dvSuccess;
    alertReset.Caption := 'Demo reset request validated. No email was sent.';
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
