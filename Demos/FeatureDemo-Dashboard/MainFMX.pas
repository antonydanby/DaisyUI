unit MainFMX;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.FMX.Control, Daisy.FMX.Alert, Daisy.FMX.Badge, Daisy.FMX.Button, Daisy.FMX.Chart, Daisy.FMX.CheckBox, Daisy.FMX.FormStyler, Daisy.FMX.Labels, Daisy.FMX.List, Daisy.FMX.PageControl, Daisy.FMX.Panel, Daisy.FMX.Select, Daisy.FMX.Stat, Daisy.FMX.Table, Daisy.FMX.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyFmxPanel;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabOverview: TDaisyFmxTabSheet;
    pnlWelcome: TDaisyFmxPanel;
    lblWelcome: TDaisyFmxLabel;
    lblWelcomeNote: TDaisyFmxLabel;
    selPeriod: TDaisyFmxSelect;
    statOverview: TDaisyFmxStat;
    pnlRevenue: TDaisyFmxPanel;
    lblRevenue: TDaisyFmxLabel;
    chartRevenue: TDaisyFmxChart;
    pnlChannels: TDaisyFmxPanel;
    lblChannels: TDaisyFmxLabel;
    chartChannels: TDaisyFmxChart;
    listActivity: TDaisyFmxList;
    listTeam: TDaisyFmxList;
    tabOrders: TDaisyFmxTabSheet;
    lblOrders: TDaisyFmxLabel;
    lblOrdersNote: TDaisyFmxLabel;
    tblOrders: TDaisyFmxTable;
    pnlOrderDetail: TDaisyFmxPanel;
    lblDetailTitle: TDaisyFmxLabel;
    lblOrderDetail: TDaisyFmxLabel;
    lblOrderTotal: TDaisyFmxLabel;
    bdgOrderStatus: TDaisyFmxBadge;
    btnApprove: TDaisyFmxButton;
    alertOrders: TDaisyFmxAlert;
    tabService: TDaisyFmxTabSheet;
    lblService: TDaisyFmxLabel;
    statService: TDaisyFmxStat;
    pnlTicketsChart: TDaisyFmxPanel;
    lblTicketsChart: TDaisyFmxLabel;
    chartTickets: TDaisyFmxChart;
    listTickets: TDaisyFmxList;
    lblTicket: TDaisyFmxLabel;
    btnResolve: TDaisyFmxButton;
    alertService: TDaisyFmxAlert;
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
  lblStatusLine.Text := 'Reporting period: ' + selPeriod.Text;
end;

procedure TUseCaseForm.ActivityClick(Sender: TObject; AIndex, AAction: Integer);
begin
  lblStatusLine.Text := (Sender as TDaisyFmxList).Items[AIndex].Title;
end;

procedure TUseCaseForm.OrderClick(Sender: TObject; ARow: Integer);
begin
  FOrder := ARow;
  lblOrderDetail.Text := tblOrders.Rows[ARow].Cells[0] + ' / ' + tblOrders.Rows[ARow].Cells[1];
  lblOrderTotal.Text := tblOrders.Rows[ARow].Cells[2] + ' plan - ' + tblOrders.Rows[ARow].Cells[3];
  bdgOrderStatus.Text := tblOrders.Rows[ARow].Cells[4];
  btnApprove.Enabled := tblOrders.Rows[ARow].Cells[4] <> 'Paid';
end;

procedure TUseCaseForm.ApproveClick(Sender: TObject);
begin
  tblOrders.Rows[FOrder].Cells[4] := 'Paid';
  OrderClick(tblOrders, FOrder);
  alertOrders.Variant := dvSuccess;
  alertOrders.Text := tblOrders.Rows[FOrder].Cells[0] + ' approved in this demo. No payment was taken.';
end;

procedure TUseCaseForm.TicketClick(Sender: TObject; AIndex, AAction: Integer);
begin
  FTicket := AIndex;
  lblTicket.Text := 'Selected: ' + listTickets.Items[AIndex].Title;
  btnResolve.Enabled := listTickets.Items[AIndex].Subtitle <> 'Resolved';
end;

procedure TUseCaseForm.ResolveClick(Sender: TObject);
begin
  listTickets.Items[FTicket].Subtitle := 'Resolved';
  btnResolve.Enabled := False;
  alertService.Variant := dvSuccess;
  alertService.Text := listTickets.Items[FTicket].Title + ' resolved locally.';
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
