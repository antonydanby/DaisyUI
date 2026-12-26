unit MainFMX;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.FMX.Control, Daisy.FMX.Alert, Daisy.FMX.Button, Daisy.FMX.Chart, Daisy.FMX.Chat, Daisy.FMX.CheckBox, Daisy.FMX.Drawer, Daisy.FMX.FormStyler, Daisy.FMX.Labels, Daisy.FMX.List, Daisy.FMX.Menu, Daisy.FMX.PageControl, Daisy.FMX.Panel, Daisy.FMX.Select, Daisy.FMX.Stat, Daisy.FMX.Table, Daisy.FMX.TextInput, Daisy.FMX.ThemeController,
  Daisy.FMX.MenuPopup;

type
  TUseCaseForm = class(TForm)
    header: TDaisyFmxPanel;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    btnNavigation: TDaisyFmxButton;
    shellHost: TDaisyFmxPanel;
    pcMain: TDaisyFmxPageControl;
    tabWorkspace: TDaisyFmxTabSheet;
    lblWorkspace: TDaisyFmxLabel;
    pnlWorkspaceHero: TDaisyFmxPanel;
    lblWorkspaceHero: TDaisyFmxLabel;
    lblWorkspaceNote: TDaisyFmxLabel;
    statWorkspace: TDaisyFmxStat;
    pnlDelivery: TDaisyFmxPanel;
    lblDelivery: TDaisyFmxLabel;
    chartDelivery: TDaisyFmxChart;
    listWorkspace: TDaisyFmxList;
    alertWorkspace: TDaisyFmxAlert;
    tabProjects: TDaisyFmxTabSheet;
    lblProjects: TDaisyFmxLabel;
    lblProjectsNote: TDaisyFmxLabel;
    tblProjects: TDaisyFmxTable;
    pnlNewProject: TDaisyFmxPanel;
    lblNewProject: TDaisyFmxLabel;
    edtProjectNameLabel: TDaisyFmxLabel;
    edtProjectName: TDaisyFmxTextInput;
    selPriority: TDaisyFmxSelect;
    btnAddProject: TDaisyFmxButton;
    alertProjects: TDaisyFmxAlert;
    tabInbox: TDaisyFmxTabSheet;
    lblInbox: TDaisyFmxLabel;
    listThreads: TDaisyFmxList;
    pnlConversation: TDaisyFmxPanel;
    lblConversation: TDaisyFmxLabel;
    chatIncoming: TDaisyFmxChatBubble;
    chatPrevious: TDaisyFmxChatBubble;
    chatReply: TDaisyFmxChatBubble;
    edtReply: TDaisyFmxTextInput;
    btnSendReply: TDaisyFmxButton;
    lblReplyStatus: TDaisyFmxLabel;
    drawerNavigation: TDaisyFmxDrawer;
    lblNavigationBrand: TDaisyFmxLabel;
    menuNavigation: TDaisyFmxMenu;
    lblNavigationFoot: TDaisyFmxLabel;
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

{$R *.fmx}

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
  lblStatusLine.Text := 'Workspace / ' + pcMain.ActivePage.Text;
end;

procedure TUseCaseForm.PriorityChange(Sender: TObject);
begin
  lblStatusLine.Text := 'New project priority: ' + selPriority.Text;
end;

procedure TUseCaseForm.AddProjectClick(Sender: TObject);
var
  Row: TDaisyTableRow;
begin
  if Trim(edtProjectName.Text) = '' then
  begin
    alertProjects.Variant := dvWarning;
    alertProjects.Text := 'Enter a project name before adding it.';
    Exit;
  end;
  Row := tblProjects.Rows.Add;
  Row.Cells.Add(Trim(edtProjectName.Text));
  Row.Cells.Add('You');
  Row.Cells.Add('0%');
  Row.Cells.Add(selPriority.Text + ' priority');
  statWorkspace.Items[0].Value := IntToStr(tblProjects.Rows.Count);
  alertProjects.Variant := dvSuccess;
  alertProjects.Text := 'Added locally: ' + Trim(edtProjectName.Text);
  edtProjectName.Text := '';
end;

procedure TUseCaseForm.ThreadClick(Sender: TObject; AIndex, AAction: Integer);
begin
  lblConversation.Text := listThreads.Items[AIndex].Title;
  chatIncoming.Text := listThreads.Items[AIndex].Description;
  chatPrevious.Visible := AIndex = 0;
  chatReply.Text := 'Type a reply below to replace this local preview.';
  lblReplyStatus.Text := 'Messages are a local preview; nothing is sent.';
end;

procedure TUseCaseForm.SendReplyClick(Sender: TObject);
begin
  if Trim(edtReply.Text) = '' then
  begin
    lblReplyStatus.Text := 'Enter a reply first.';
    Exit;
  end;
  chatReply.Text := Trim(edtReply.Text);
  chatReply.Header := 'You';
  chatReply.HeaderTime := 'Now';
  edtReply.Text := '';
  lblReplyStatus.Text := 'Local reply preview updated. No message was sent.';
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
