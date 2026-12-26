unit MainVCL;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.VCL.Control, Daisy.VCL.Alert, Daisy.VCL.Badge, Daisy.VCL.Button, Daisy.VCL.Chart, Daisy.VCL.CheckBox, Daisy.VCL.FormStyler, Daisy.VCL.Labels, Daisy.VCL.List, Daisy.VCL.PageControl, Daisy.VCL.Panel, Daisy.VCL.Select, Daisy.VCL.Stat, Daisy.VCL.Table, Daisy.VCL.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabOverview: TDaisyTabSheet;
    pnlWelcome: TDaisyPanel;
    lblWelcome: TDaisyLabel;
    lblWelcomeNote: TDaisyLabel;
    selPeriod: TDaisySelect;
    statOverview: TDaisyStat;
    pnlRevenue: TDaisyPanel;
    lblRevenue: TDaisyLabel;
    chartRevenue: TDaisyChart;
    pnlChannels: TDaisyPanel;
    lblChannels: TDaisyLabel;
    chartChannels: TDaisyChart;
    listActivity: TDaisyList;
    listTeam: TDaisyList;
    tabOrders: TDaisyTabSheet;
    lblOrders: TDaisyLabel;
    lblOrdersNote: TDaisyLabel;
    tblOrders: TDaisyTable;
    pnlOrderDetail: TDaisyPanel;
    lblDetailTitle: TDaisyLabel;
    lblOrderDetail: TDaisyLabel;
    lblOrderTotal: TDaisyLabel;
    bdgOrderStatus: TDaisyBadge;
    btnApprove: TDaisyButton;
    alertOrders: TDaisyAlert;
    tabService: TDaisyTabSheet;
    lblService: TDaisyLabel;
    statService: TDaisyStat;
    pnlTicketsChart: TDaisyPanel;
    lblTicketsChart: TDaisyLabel;
    chartTickets: TDaisyChart;
    listTickets: TDaisyList;
    lblTicket: TDaisyLabel;
    btnResolve: TDaisyButton;
    alertService: TDaisyAlert;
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
    procedure PeriodChange(Sender: TObject);
    procedure ActivityClick(Sender: TObject; AIndex, AAction: Integer);
    procedure OrderClick(Sender: TObject; ARow: Integer);
    procedure ApproveClick(Sender: TObject);
    procedure TicketClick(Sender: TObject; AIndex, AAction: Integer);
    procedure ResolveClick(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
    FOrder, FTicket: Integer;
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

procedure TUseCaseForm.PeriodChange(Sender: TObject);
begin
  if selPeriod.ItemIndex = 0 then
  begin
    statOverview.Items[0].Value := '$48,920';
    statOverview.Items[1].Value := '1,284';
    chartRevenue.Series[0].Data := '4.8,6.2,5.4,8.1,7.3,9.2,7.9';
  end
  else
  begin
    statOverview.Items[0].Value := '$43,520';
    statOverview.Items[1].Value := '1,146';
    chartRevenue.Series[0].Data := '4.1,4.9,4.8,6.1,6.8,8.0,8.3';
  end;
  lblStatusLine.Caption := 'Reporting period: ' + selPeriod.Text;
end;

procedure TUseCaseForm.ActivityClick(Sender: TObject; AIndex, AAction: Integer);
begin
  lblStatusLine.Caption := (Sender as TDaisyList).Items[AIndex].Title;
end;

procedure TUseCaseForm.OrderClick(Sender: TObject; ARow: Integer);
begin
  FOrder := ARow;
  lblOrderDetail.Caption := tblOrders.Rows[ARow].Cells[0] + ' / ' + tblOrders.Rows[ARow].Cells[1];
  lblOrderTotal.Caption := tblOrders.Rows[ARow].Cells[2] + ' plan - ' + tblOrders.Rows[ARow].Cells[3];
  bdgOrderStatus.Caption := tblOrders.Rows[ARow].Cells[4];
  btnApprove.Enabled := tblOrders.Rows[ARow].Cells[4] <> 'Paid';
end;

procedure TUseCaseForm.ApproveClick(Sender: TObject);
begin
  tblOrders.Rows[FOrder].Cells[4] := 'Paid';
  OrderClick(tblOrders, FOrder);
  alertOrders.Variant := dvSuccess;
  alertOrders.Caption := tblOrders.Rows[FOrder].Cells[0] + ' approved in this demo. No payment was taken.';
end;

procedure TUseCaseForm.TicketClick(Sender: TObject; AIndex, AAction: Integer);
begin
  FTicket := AIndex;
  lblTicket.Caption := 'Selected: ' + listTickets.Items[AIndex].Title;
  btnResolve.Enabled := listTickets.Items[AIndex].Subtitle <> 'Resolved';
end;

procedure TUseCaseForm.ResolveClick(Sender: TObject);
begin
  listTickets.Items[FTicket].Subtitle := 'Resolved';
  btnResolve.Enabled := False;
  alertService.Variant := dvSuccess;
  alertService.Caption := listTickets.Items[FTicket].Title + ' resolved locally.';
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
