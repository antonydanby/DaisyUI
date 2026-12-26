unit MainVCL;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.VCL.Control, Daisy.VCL.Alert, Daisy.VCL.Button, Daisy.VCL.Chart, Daisy.VCL.Chat, Daisy.VCL.CheckBox, Daisy.VCL.Drawer, Daisy.VCL.FormStyler, Daisy.VCL.Labels, Daisy.VCL.List, Daisy.VCL.Menu, Daisy.VCL.PageControl, Daisy.VCL.Panel, Daisy.VCL.Select, Daisy.VCL.Stat, Daisy.VCL.Table, Daisy.VCL.TextInput, Daisy.VCL.ThemeController,
  Daisy.VCL.MenuPopup;

type
  TUseCaseForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    btnNavigation: TDaisyButton;
    shellHost: TDaisyPanel;
    pcMain: TDaisyPageControl;
    tabWorkspace: TDaisyTabSheet;
    lblWorkspace: TDaisyLabel;
    pnlWorkspaceHero: TDaisyPanel;
    lblWorkspaceHero: TDaisyLabel;
    lblWorkspaceNote: TDaisyLabel;
    statWorkspace: TDaisyStat;
    pnlDelivery: TDaisyPanel;
    lblDelivery: TDaisyLabel;
    chartDelivery: TDaisyChart;
    listWorkspace: TDaisyList;
    alertWorkspace: TDaisyAlert;
    tabProjects: TDaisyTabSheet;
    lblProjects: TDaisyLabel;
    lblProjectsNote: TDaisyLabel;
    tblProjects: TDaisyTable;
    pnlNewProject: TDaisyPanel;
    lblNewProject: TDaisyLabel;
    edtProjectNameLabel: TDaisyLabel;
    edtProjectName: TDaisyTextInput;
    selPriority: TDaisySelect;
    btnAddProject: TDaisyButton;
    alertProjects: TDaisyAlert;
    tabInbox: TDaisyTabSheet;
    lblInbox: TDaisyLabel;
    listThreads: TDaisyList;
    pnlConversation: TDaisyPanel;
    lblConversation: TDaisyLabel;
    chatIncoming: TDaisyChatBubble;
    chatPrevious: TDaisyChatBubble;
    chatReply: TDaisyChatBubble;
    edtReply: TDaisyTextInput;
    btnSendReply: TDaisyButton;
    lblReplyStatus: TDaisyLabel;
    drawerNavigation: TDaisyDrawer;
    lblNavigationBrand: TDaisyLabel;
    menuNavigation: TDaisyMenu;
    lblNavigationFoot: TDaisyLabel;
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
    procedure ToggleNavigation(Sender: TObject);
    procedure NavigationChanged(Sender: TObject);
    procedure NavigationClick(Sender: TObject; AItem: TDaisyMenuItem);
    procedure PageChanged(Sender: TObject);
    procedure PriorityChange(Sender: TObject);
    procedure AddProjectClick(Sender: TObject);
    procedure ThreadClick(Sender: TObject; AIndex, AAction: Integer);
    procedure SendReplyClick(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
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
  PageChanged(pcMain);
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

procedure TUseCaseForm.ToggleNavigation(Sender: TObject);
begin
  drawerNavigation.Toggle;
end;

procedure TUseCaseForm.NavigationChanged(Sender: TObject);
begin
  menuNavigation.IconsOnly := not drawerNavigation.Open;
  lblNavigationBrand.Visible := drawerNavigation.Open;
  lblNavigationFoot.Visible := drawerNavigation.Open;
end;

procedure TUseCaseForm.NavigationClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  pcMain.ActivePageIndex := AItem.Tag;
end;

procedure TUseCaseForm.PageChanged(Sender: TObject);
var
  I: Integer;
begin
  if ([csLoading, csDestroying] * ComponentState <> []) or
    (menuNavigation = nil) or (pcMain.ActivePage = nil) then
    Exit;
  for I := 0 to menuNavigation.Items.Count - 1 do
    menuNavigation.Items[I].Active := I = pcMain.ActivePageIndex;
  lblStatusLine.Caption := 'Workspace / ' + pcMain.ActivePage.Caption;
end;

procedure TUseCaseForm.PriorityChange(Sender: TObject);
begin
  lblStatusLine.Caption := 'New project priority: ' + selPriority.Text;
end;

procedure TUseCaseForm.AddProjectClick(Sender: TObject);
var
  Row: TDaisyTableRow;
begin
  if Trim(edtProjectName.Text) = '' then
  begin
    alertProjects.Variant := dvWarning;
    alertProjects.Caption := 'Enter a project name before adding it.';
    Exit;
  end;
  Row := tblProjects.Rows.Add;
  Row.Cells.Add(Trim(edtProjectName.Text));
  Row.Cells.Add('You');
  Row.Cells.Add('0%');
  Row.Cells.Add(selPriority.Text + ' priority');
  statWorkspace.Items[0].Value := IntToStr(tblProjects.Rows.Count);
  alertProjects.Variant := dvSuccess;
  alertProjects.Caption := 'Added locally: ' + Trim(edtProjectName.Text);
  edtProjectName.Text := '';
end;

procedure TUseCaseForm.ThreadClick(Sender: TObject; AIndex, AAction: Integer);
begin
  lblConversation.Caption := listThreads.Items[AIndex].Title;
  chatIncoming.Caption := listThreads.Items[AIndex].Description;
  chatPrevious.Visible := AIndex = 0;
  chatReply.Caption := 'Type a reply below to replace this local preview.';
  lblReplyStatus.Caption := 'Messages are a local preview; nothing is sent.';
end;

procedure TUseCaseForm.SendReplyClick(Sender: TObject);
begin
  if Trim(edtReply.Text) = '' then
  begin
    lblReplyStatus.Caption := 'Enter a reply first.';
    Exit;
  end;
  chatReply.Caption := Trim(edtReply.Text);
  chatReply.Header := 'You';
  chatReply.HeaderTime := 'Now';
  edtReply.Text := '';
  lblReplyStatus.Caption := 'Local reply preview updated. No message was sent.';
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
