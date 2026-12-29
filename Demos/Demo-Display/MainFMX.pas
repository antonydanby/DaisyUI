unit MainFMX;

interface

uses
  System.SysUtils, System.StrUtils, System.Types, System.UITypes, System.Classes, System.Variants, FMX.Types,
  FMX.Controls, FMX.ActnList, System.Actions, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls, FMX.Layouts,
  FMX.Objects, Daisy.Theme, Daisy.FMX.Control, Daisy.FMX.Button, Daisy.FMX.Panel, Daisy.FMX.Card,
  Daisy.FMX.Alert, Daisy.FMX.Select, Daisy.FMX.FormStyler, Daisy.FMX.PageControl, Daisy.FMX.CheckBox,
  Daisy.FMX.TextInput, Daisy.FMX.Indicator, Daisy.FMX.FieldSet, Daisy.FMX.Swap, Daisy.FMX.Stack,
  Daisy.FMX.ThemeController, Daisy.Navigation, Daisy.FMX.Breadcrumbs, Daisy.FMX.Dock, Daisy.FMX.Link,
  Daisy.FMX.Pagination, Daisy.FMX.Steps, Daisy.FMX.Badge, Daisy.FMX.Toggle, Daisy.FMX.TitleBarPanel,
  FMX.Controls.Presentation, Daisy.Items, Daisy.FMX.IconButton, Daisy.FMX.LoadingButton, Daisy.FMX.Dropdown,
  Daisy.FMX.Fab, Daisy.FMX.Accordion, Daisy.Toasts, Daisy.FMX.Toast, Daisy.FMX.Range, Daisy.FMX.Rating,
  Daisy.FMX.Loading, FMX.Edit, Daisy.Widgets, Daisy.FMX.Chat, Daisy.FMX.Countdown, Daisy.FMX.List,
  Daisy.FMX.Stat, Daisy.FMX.Labels, Daisy.FMX.Progress, Daisy.FMX.RadialProgress, Daisy.Menus, Daisy.FMX.Menu,
  Daisy.FMX.Drawer, Daisy.Tables, Daisy.FMX.SVGImage, Daisy.FMX.Status, Daisy.FMX.Table,
  Daisy.FMX.AnimatedSVG, Daisy.Charts, Daisy.FMX.Chart, Daisy.FMX.ScrollBox;

type
  TPaletteDemoForm = class(TForm)
    tabScrollBox: TDaisyFmxTabSheet;
    lblScrollHelp: TDaisyFmxLabel;
    btnScrollTop: TDaisyFmxButton;
    btnScrollEnd: TDaisyFmxButton;
    btnScrollReveal: TDaisyFmxButton;
    lblScrollVertical: TDaisyFmxLabel;
    lblScrollBoth: TDaisyFmxLabel;
    scrollVertical: TDaisyFmxScrollBox;
    lblScrollWelcome: TDaisyFmxLabel;
    edtScrollName: TDaisyFmxTextInput;
    chkScrollUpdates: TDaisyFmxCheckBox;
    pnlScrollMiddle: TDaisyFmxPanel;
    lblScrollMiddle: TDaisyFmxLabel;
    btnScrollInside: TDaisyFmxButton;
    lblScrollBottom: TDaisyFmxLabel;
    edtScrollLast: TDaisyFmxTextInput;
    scrollBoth: TDaisyFmxScrollBox;
    pnlScrollCanvas: TDaisyFmxPanel;
    lblScrollCanvas: TDaisyFmxLabel;
    edtScrollCanvas: TDaisyFmxTextInput;
    btnScrollCanvas: TDaisyFmxButton;
    scrollNested: TDaisyFmxScrollBox;
    lblScrollNested: TDaisyFmxLabel;
    chkScrollNested: TDaisyFmxCheckBox;
    btnScrollNested: TDaisyFmxButton;
    lblScrollCanvasEnd: TDaisyFmxLabel;
    lblScrollPosition: TDaisyFmxLabel;
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabAccordion: TDaisyFmxTabSheet;
    b2_lblAccordion: TLabel;
    b2_lblJoined: TLabel;
    b2_lblAccResult: TLabel;
    b2_accSeparate: TDaisyFmxAccordion;
    b2_accJoined: TDaisyFmxAccordion;
    tabAnimatedSVG: TDaisyFmxTabSheet;
    b5_lblAnimatedSVG: TDaisyFmxLabel;
    b5_svgClock: TDaisyFmxAnimatedSVG;
    b5_lblClock: TDaisyFmxLabel;
    b5_svgBlocks: TDaisyFmxAnimatedSVG;
    b5_lblBlocks: TDaisyFmxLabel;
    b5_svgDrizzle: TDaisyFmxAnimatedSVG;
    b5_lblDrizzle: TDaisyFmxLabel;
    b5_svgDustWind: TDaisyFmxAnimatedSVG;
    b5_lblDustWind: TDaisyFmxLabel;
    b5_svgClearDay: TDaisyFmxAnimatedSVG;
    b5_lblClearDay: TDaisyFmxLabel;
    b5_chkSVGActive: TDaisyFmxCheckBox;
    b5_btnSVGRestart: TDaisyFmxButton;
    tabBadge: TDaisyFmxTabSheet;
    tabBadgePages: TDaisyFmxPageControl;
    tabBadgeExample1: TDaisyFmxTabSheet;
    b3_lblBadge: TLabel;
    b3_lblSizes: TLabel;
    b3_lblColors: TLabel;
    b3_bdgDefault: TDaisyFmxBadge;
    b3_bdgNeutral: TDaisyFmxBadge;
    b3_bdgPrimary: TDaisyFmxBadge;
    b3_bdgSecondary: TDaisyFmxBadge;
    b3_bdgAccent: TDaisyFmxBadge;
    b3_bdgGhost: TDaisyFmxBadge;
    b3_bdgXS: TDaisyFmxBadge;
    b3_bdgSM: TDaisyFmxBadge;
    b3_bdgMD: TDaisyFmxBadge;
    b3_bdgLG: TDaisyFmxBadge;
    b3_bdgXL: TDaisyFmxBadge;
    b3_bdgColNeutral: TDaisyFmxBadge;
    b3_bdgColPrimary: TDaisyFmxBadge;
    b3_bdgColSecondary: TDaisyFmxBadge;
    b3_bdgColAccent: TDaisyFmxBadge;
    b3_bdgColInfo: TDaisyFmxBadge;
    b3_bdgColSuccess: TDaisyFmxBadge;
    b3_bdgColWarning: TDaisyFmxBadge;
    b3_bdgColError: TDaisyFmxBadge;
    tabBadgeExample2: TDaisyFmxTabSheet;
    b3_lblSoft: TLabel;
    b3_lblOutline: TLabel;
    b3_lblDash: TLabel;
    b3_bdgSoftNeutral: TDaisyFmxBadge;
    b3_bdgSoftPrimary: TDaisyFmxBadge;
    b3_bdgSoftSecondary: TDaisyFmxBadge;
    b3_bdgSoftAccent: TDaisyFmxBadge;
    b3_bdgSoftInfo: TDaisyFmxBadge;
    b3_bdgSoftSuccess: TDaisyFmxBadge;
    b3_bdgSoftWarning: TDaisyFmxBadge;
    b3_bdgSoftError: TDaisyFmxBadge;
    b3_bdgOutNeutral: TDaisyFmxBadge;
    b3_bdgOutPrimary: TDaisyFmxBadge;
    b3_bdgOutSecondary: TDaisyFmxBadge;
    b3_bdgOutAccent: TDaisyFmxBadge;
    b3_bdgOutInfo: TDaisyFmxBadge;
    b3_bdgOutSuccess: TDaisyFmxBadge;
    b3_bdgOutWarning: TDaisyFmxBadge;
    b3_bdgOutError: TDaisyFmxBadge;
    b3_bdgDashNeutral: TDaisyFmxBadge;
    b3_bdgDashPrimary: TDaisyFmxBadge;
    b3_bdgDashSecondary: TDaisyFmxBadge;
    b3_bdgDashAccent: TDaisyFmxBadge;
    b3_bdgDashInfo: TDaisyFmxBadge;
    b3_bdgDashSuccess: TDaisyFmxBadge;
    b3_bdgDashWarning: TDaisyFmxBadge;
    b3_bdgDashError: TDaisyFmxBadge;
    tabBadgeExample3: TDaisyFmxTabSheet;
    b3_lblNeutral: TLabel;
    b3_lblGhost: TLabel;
    b3_lblEmpty: TLabel;
    b3_lblIcon: TLabel;
    b3_bdgNeutralOutline: TDaisyFmxBadge;
    b3_bdgNeutralDash: TDaisyFmxBadge;
    b3_bdgGhostMD: TDaisyFmxBadge;
    b3_bdgGhostLG: TDaisyFmxBadge;
    b3_bdgEmptyXS: TDaisyFmxBadge;
    b3_bdgEmptySM: TDaisyFmxBadge;
    b3_bdgEmptyMD: TDaisyFmxBadge;
    b3_bdgEmptyLG: TDaisyFmxBadge;
    b3_bdgEmptyXL: TDaisyFmxBadge;
    b3_bdgIconInfo: TDaisyFmxBadge;
    b3_bdgIconSuccess: TDaisyFmxBadge;
    b3_bdgIconWarning: TDaisyFmxBadge;
    b3_bdgIconError: TDaisyFmxBadge;
    b3_bdgIconAuto: TDaisyFmxBadge;
    tabCard: TDaisyFmxTabSheet;
    b1_lblCards: TLabel;
    b1_cardDefault: TDaisyFmxCard;
    b1_btnBuyDefault: TDaisyFmxButton;
    b1_cardPrimary: TDaisyFmxCard;
    b1_btnBuyPrimary: TDaisyFmxButton;
    b1_cardBordered: TDaisyFmxCard;
    b1_btnBuyBordered: TDaisyFmxButton;
    tabChart: TDaisyFmxTabSheet;
    tabChartPages: TDaisyFmxPageControl;
    tabChartExample1: TDaisyFmxTabSheet;
    ch_lblLine: TDaisyFmxLabel;
    ch_lblArea: TDaisyFmxLabel;
    ch_chLine: TDaisyFmxChart;
    ch_chArea: TDaisyFmxChart;
    tabChartExample2: TDaisyFmxTabSheet;
    ch_lblColumn: TDaisyFmxLabel;
    ch_lblColumnStacked: TDaisyFmxLabel;
    ch_chColumn: TDaisyFmxChart;
    ch_chColumnStacked: TDaisyFmxChart;
    tabChartExample3: TDaisyFmxTabSheet;
    ch_lblBar: TDaisyFmxLabel;
    ch_lblBarLabels: TDaisyFmxLabel;
    ch_chBar: TDaisyFmxChart;
    ch_chBarLabels: TDaisyFmxChart;
    tabChartExample4: TDaisyFmxTabSheet;
    ch_lblPie: TDaisyFmxLabel;
    ch_lblPieRight: TDaisyFmxLabel;
    ch_chPie: TDaisyFmxChart;
    ch_chPieRight: TDaisyFmxChart;
    tabChartExample5: TDaisyFmxTabSheet;
    ch_lblDonut: TDaisyFmxLabel;
    ch_lblDonutThin: TDaisyFmxLabel;
    ch_chDonut: TDaisyFmxChart;
    ch_chDonutThin: TDaisyFmxChart;
    tabChartExample6: TDaisyFmxTabSheet;
    ch_lblRadial: TDaisyFmxLabel;
    ch_lblRadialSingle: TDaisyFmxLabel;
    ch_chRadial: TDaisyFmxChart;
    ch_chRadialSingle: TDaisyFmxChart;
    tabChatbubble: TDaisyFmxTabSheet;
    b4_chatStart: TDaisyFmxChatBubble;
    b4_chatEnd: TDaisyFmxChatBubble;
    b4_chatSvg: TDaisyFmxChatBubble;
    b4_chatEmoji: TDaisyFmxChatBubble;
    b4_chatPrimary: TDaisyFmxChatBubble;
    b4_chatSecondary: TDaisyFmxChatBubble;
    b4_chatAccent: TDaisyFmxChatBubble;
    b4_chatInfo: TDaisyFmxChatBubble;
    b4_chatSuccess: TDaisyFmxChatBubble;
    b4_chatWarning: TDaisyFmxChatBubble;
    b4_chatError: TDaisyFmxChatBubble;
    b4_chatNoAvatar: TDaisyFmxChatBubble;
    b4_chatNoAvatarEnd: TDaisyFmxChatBubble;
    b4_edtChatText: TDaisyFmxTextInput;
    b4_edtChatHeader: TDaisyFmxTextInput;
    b4_lblChatEdit: TDaisyFmxLabel;
    tabCountdown: TDaisyFmxTabSheet;
    b4_cdPlain: TDaisyFmxCountdown;
    b4_cdLarge: TDaisyFmxCountdown;
    b4_cdClock: TDaisyFmxCountdown;
    b4_cdLabels: TDaisyFmxCountdown;
    b4_cdBelow: TDaisyFmxCountdown;
    b4_cdBoxed: TDaisyFmxCountdown;
    b4_cdLive: TDaisyFmxCountdown;
    b4_cdMinutes: TDaisyFmxCountdown;
    tabLabel: TDaisyFmxTabSheet;
    b5_dlbHeading: TDaisyFmxLabel;
    b5_dlbBody: TDaisyFmxLabel;
    b5_dlbMuted: TDaisyFmxLabel;
    b5_dlbEmoji: TDaisyFmxLabel;
    b5_dlbWrap: TDaisyFmxLabel;
    tabList: TDaisyFmxTabSheet;
    b4_lstSecond: TDaisyFmxList;
    b4_lstThird: TDaisyFmxList;
    b4_lstWrap: TDaisyFmxList;
    tabStat: TDaisyFmxTabSheet;
    b4_statBasic: TDaisyFmxStat;
    b4_statIcons: TDaisyFmxStat;
    b4_statCentered: TDaisyFmxStat;
    b4_statVertical: TDaisyFmxStat;
    b4_statCustom: TDaisyFmxStat;
    tabStatus: TDaisyFmxTabSheet;
    b5_lblStatusSizes: TLabel;
    b5_lblStatusColors: TLabel;
    b5_lblStatusMore: TLabel;
    b5_stSizeXs: TDaisyFmxStatus;
    b5_stSizeSm: TDaisyFmxStatus;
    b5_stSizeMd: TDaisyFmxStatus;
    b5_stSizeLg: TDaisyFmxStatus;
    b5_stSizeXl: TDaisyFmxStatus;
    b5_stNeutral: TDaisyFmxStatus;
    b5_stPrimary: TDaisyFmxStatus;
    b5_stSecondary: TDaisyFmxStatus;
    b5_stAccent: TDaisyFmxStatus;
    b5_stInfo: TDaisyFmxStatus;
    b5_stSuccess: TDaisyFmxStatus;
    b5_stWarning: TDaisyFmxStatus;
    b5_stError: TDaisyFmxStatus;
    b5_stPing: TDaisyFmxStatus;
    b5_stBounce: TDaisyFmxStatus;
    b5_stEmoji: TDaisyFmxStatus;
    b5_stSvg: TDaisyFmxStatus;
    tabSVGimage: TDaisyFmxTabSheet;
    b5_svgHeart: TDaisyFmxSVGImage;
    b5_svgCheck: TDaisyFmxSVGImage;
    b5_svgSettings: TDaisyFmxSVGImage;
    b5_svgColor: TDaisyFmxSVGImage;
    b5_DaisyFmxSVGImage1: TDaisyFmxSVGImage;
    tabTable: TDaisyFmxTabSheet;
    tabTablePages: TDaisyFmxPageControl;
    tabTableExample1: TDaisyFmxTabSheet;
    b5_tbBasic: TDaisyFmxTable;
    b5_tbActive: TDaisyFmxTable;
    b5_tbBordered: TDaisyFmxTable;
    b5_tbHover: TDaisyFmxTable;
    b5_tbZebra: TDaisyFmxTable;
    b5_tbCheckbox: TDaisyFmxTable;
    tabTableExample2: TDaisyFmxTabSheet;
    b5_tbAvatar: TDaisyFmxTable;
    b5_tbFooter: TDaisyFmxTable;
    b5_tbPinRows: TDaisyFmxTable;
    b5_tbPinCols: TDaisyFmxTable;
    tabTableExample3: TDaisyFmxTabSheet;
    b5_tbXs: TDaisyFmxTable;
    b5_tbSm: TDaisyFmxTable;
    b5_tbMd: TDaisyFmxTable;
    b5_tbLg: TDaisyFmxTable;
    b5_tbXl: TDaisyFmxTable;
    b5_tbRtl: TDaisyFmxTable;
    demoActions: TActionList;
    b1_actBuyNow: TAction;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    procedure b2_AccordionToggle(Sender: TObject; AIndex: Integer);
    procedure b5_SVGActiveChange(Sender: TObject);
    procedure ScrollTopClick(Sender: TObject);
    procedure ScrollEndClick(Sender: TObject);
    procedure ScrollRevealClick(Sender: TObject);
    procedure ScrollPositionChange(Sender: TObject);
    procedure ScrollContentClick(Sender: TObject);
    procedure b5_SVGRestartClick(Sender: TObject);
    procedure b5_TableButtonClick(Sender: TObject; ARow, ACol: Integer);
    procedure b1_CardActionClick(Sender: TObject);
    procedure b4_ChatEditChange(Sender: TObject);
    procedure b4_CountdownClick(Sender: TObject);
    procedure b4_CountdownFinished(Sender: TObject);
    procedure b4_ListItemClick(Sender: TObject; AIndex, AAction: Integer);
    procedure b4_StatActionClick(Sender: TObject; AIndex: Integer);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BaseColourSelectChange(Sender: TObject);
    procedure ThemeSelectChange(Sender: TObject);
    procedure ThemeControllerChange(Sender: TObject);
    procedure TitleBarChange(Sender: TObject);
    procedure RTLChange(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
    procedure ThemeChanged(Sender: TObject);
  end;

var
  PaletteDemoForm: TPaletteDemoForm;

implementation

{$R *.fmx}

procedure TPaletteDemoForm.FormCreate(Sender: TObject);
begin
  Styler.Background := dbBase200;
  DaisyThemes.AddListener(ThemeChanged);
  Styler.ApplyTheme(dtLight);
  ThemeChanged(Self);
end;

procedure TPaletteDemoForm.FormDestroy(Sender: TObject);
begin
  DaisyRemoveThemeListener(ThemeChanged);
end;

procedure TPaletteDemoForm.FormShow(Sender: TObject);
begin
  TitleBarChange(Sender);
end;

procedure TPaletteDemoForm.ThemeChanged(Sender: TObject);
begin
  FUpdatingTheme := True;
  try
    selTheme.ItemIndex := selTheme.Items.IndexOf(DaisyThemeCaption(DaisyThemes.Current));
  finally
    FUpdatingTheme := False;
  end;
end;

procedure TPaletteDemoForm.ThemeSelectChange(Sender: TObject);
begin
  if FUpdatingTheme or (selTheme.ItemIndex < 0) then
    Exit;
  Styler.ApplyTheme(DaisyThemeFromCaption(selTheme.Items[selTheme.ItemIndex]));
end;

procedure TPaletteDemoForm.ThemeControllerChange(Sender: TObject);
begin
  ThemeChanged(Sender);
end;

procedure TPaletteDemoForm.TitleBarChange(Sender: TObject);
begin
  Styler.ThemedTitleBar := chkTitleBar.Checked;
end;

procedure TPaletteDemoForm.RTLChange(Sender: TObject);
const
  Modes: array[Boolean] of TBiDiMode = (bdLeftToRight, bdRightToLeft);
begin
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

procedure TPaletteDemoForm.b2_AccordionToggle(Sender: TObject; AIndex: Integer);
var
  LAcc: TDaisyFmxAccordion;
  LState: string;
begin
  LAcc := TDaisyFmxAccordion(Sender);
  if LAcc.Items[AIndex].Expanded then
    LState := ' opened'
  else
    LState := ' closed';
  b2_lblAccResult.Text := 'Accordion: ' + LAcc.Items[AIndex].Title + LState + ' (' + LAcc.Name + ')';
end;

procedure TPaletteDemoForm.b5_SVGActiveChange(Sender: TObject);
begin
  b5_svgClock.Active := b5_chkSVGActive.Checked;
  b5_svgBlocks.Active := b5_chkSVGActive.Checked;
  b5_svgDrizzle.Active := b5_chkSVGActive.Checked;
  b5_svgDustWind.Active := b5_chkSVGActive.Checked;
  b5_svgClearDay.Active := b5_chkSVGActive.Checked;
end;

procedure TPaletteDemoForm.b5_SVGRestartClick(Sender: TObject);
begin
  b5_svgClock.Restart;
  b5_svgBlocks.Restart;
  b5_svgDrizzle.Restart;
  b5_svgDustWind.Restart;
  b5_svgClearDay.Restart;
end;

procedure TPaletteDemoForm.b5_TableButtonClick(Sender: TObject; ARow, ACol: Integer);
var
  LTable: TDaisyFmxTable;
begin
  LTable := Sender as TDaisyFmxTable;
  lblStatusLine.Text := Format('%s: "%s" details clicked', [LTable.Name,
    LTable.Rows[ARow].CellText(1)]);
end;

procedure TPaletteDemoForm.b1_CardActionClick(Sender: TObject);
begin
  lblStatusLine.Text := 'Thanks! Your order was placed at ' + FormatDateTime('hh:nn:ss', Now) + '.';
end;

procedure TPaletteDemoForm.b4_ChatEditChange(Sender: TObject);
begin
  b4_chatStart.Text := b4_edtChatText.Text;
  b4_chatStart.Header := b4_edtChatHeader.Text;
end;

procedure TPaletteDemoForm.b4_CountdownClick(Sender: TObject);
var
  LCountdown: TDaisyFmxCountdown;
begin
  LCountdown := Sender as TDaisyFmxCountdown;
  LCountdown.Active := not LCountdown.Active;
  if LCountdown.Active then
    lblStatusLine.Text := LCountdown.Name + ' started'
  else
    lblStatusLine.Text := LCountdown.Name + ' paused';
end;

procedure TPaletteDemoForm.b4_CountdownFinished(Sender: TObject);
begin
  lblStatusLine.Text := 'Countdown finished';
end;

procedure TPaletteDemoForm.b4_ListItemClick(Sender: TObject; AIndex, AAction: Integer);
var
  LList: TDaisyFmxList;
begin
  LList := Sender as TDaisyFmxList;
  if AAction = 0 then
    lblStatusLine.Text := Format('%s: row %d clicked', [LList.Name, AIndex])
  else
    lblStatusLine.Text := Format('%s: row %d, button %d clicked', [LList.Name, AIndex, AAction]);
end;

procedure TPaletteDemoForm.b4_StatActionClick(Sender: TObject; AIndex: Integer);
var
  LStat: TDaisyFmxStat;
begin
  LStat := Sender as TDaisyFmxStat;
  lblStatusLine.Text := Format('%s: "%s" clicked', [LStat.Name, LStat.Items[AIndex].ActionCaption]);
end;


procedure TPaletteDemoForm.ScrollTopClick(Sender: TObject);
begin
  scrollVertical.ScrollTo(0, 0);
  scrollBoth.ScrollTo(0, 0);
  scrollNested.ScrollTo(0, 0);
  ScrollPositionChange(Self);
end;

procedure TPaletteDemoForm.ScrollEndClick(Sender: TObject);
begin
  scrollVertical.ScrollTo(MaxInt, MaxInt);
  scrollBoth.ScrollTo(MaxInt, MaxInt);
end;

procedure TPaletteDemoForm.ScrollRevealClick(Sender: TObject);
begin
  scrollVertical.ScrollInView(edtScrollLast);
  edtScrollLast.SetFocus;
end;

procedure TPaletteDemoForm.ScrollPositionChange(Sender: TObject);
begin
  if (scrollVertical = nil) or (scrollBoth = nil) or (lblScrollPosition = nil) then Exit;
  lblScrollPosition.Text := Format('Vertical: %d | Canvas: %d, %d',
    [scrollVertical.VertPosition, scrollBoth.HorzPosition, scrollBoth.VertPosition]);
end;

procedure TPaletteDemoForm.ScrollContentClick(Sender: TObject);
begin
  lblScrollPosition.Text := 'Clicked: ' + TDaisyFmxButton(Sender).Text;
end;

procedure TPaletteDemoForm.BaseColourSelectChange(Sender: TObject);
begin
  case BaseColourSelect.ItemIndex of
    0: Styler.Background := dbBase100;
    1: Styler.Background := dbBase200;
    2: Styler.Background := dbBase300;
  end;
end;

end.
