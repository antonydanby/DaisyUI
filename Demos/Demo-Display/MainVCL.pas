unit MainVCL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.StrUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.ActnList, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Daisy.Theme,
  Daisy.VCL.Control, Daisy.VCL.Button, Daisy.VCL.Panel, Daisy.VCL.Card, Daisy.VCL.Alert, Daisy.VCL.Select,
  Daisy.VCL.FormStyler, Daisy.VCL.PageControl, Daisy.VCL.CheckBox, Daisy.VCL.TextInput, Daisy.VCL.Indicator,
  Daisy.VCL.FieldSet, Daisy.VCL.Swap, Daisy.VCL.Stack, Daisy.VCL.ThemeController, System.Actions,
  Daisy.Navigation, Daisy.VCL.Breadcrumbs, Daisy.VCL.Dock, Daisy.VCL.Link, Daisy.VCL.Pagination,
  Daisy.VCL.Steps, Daisy.VCL.Badge, Daisy.VCL.Toggle, Daisy.VCL.TitleBarPanel, Vcl.TitleBarCtrls, Daisy.Items,
  Daisy.VCL.IconButton, Daisy.VCL.LoadingButton, Daisy.VCL.Dropdown, Daisy.VCL.Fab, Daisy.VCL.Accordion,
  Daisy.Toasts, Daisy.VCL.Toast, Daisy.VCL.Range, Daisy.VCL.Rating, Daisy.VCL.Loading, Daisy.Widgets,
  Daisy.VCL.Chat, Daisy.VCL.Countdown, Daisy.VCL.List, Daisy.VCL.Stat, Daisy.VCL.Labels, Daisy.VCL.Progress,
  Daisy.VCL.RadialProgress, Daisy.Menus, Daisy.VCL.Menu, Daisy.VCL.Drawer, Daisy.VCL.MenuPopup,
  Daisy.VCL.SVGImage, Daisy.VCL.Status, Daisy.VCL.Table, Daisy.VCL.AnimatedSVG, Vcl.ExtCtrls, Daisy.Charts,
  Daisy.VCL.Chart, System.Types, Daisy.VCL.ScrollBox;

type
  TPaletteDemoForm = class(TForm)
    tabScrollBox: TDaisyTabSheet;
    lblScrollHelp: TDaisyLabel;
    btnScrollTop: TDaisyButton;
    btnScrollEnd: TDaisyButton;
    btnScrollReveal: TDaisyButton;
    lblScrollVertical: TDaisyLabel;
    lblScrollBoth: TDaisyLabel;
    scrollVertical: TDaisyScrollBox;
    lblScrollWelcome: TDaisyLabel;
    edtScrollName: TDaisyTextInput;
    chkScrollUpdates: TDaisyCheckBox;
    pnlScrollMiddle: TDaisyPanel;
    lblScrollMiddle: TDaisyLabel;
    btnScrollInside: TDaisyButton;
    lblScrollBottom: TDaisyLabel;
    edtScrollLast: TDaisyTextInput;
    scrollBoth: TDaisyScrollBox;
    pnlScrollCanvas: TDaisyPanel;
    lblScrollCanvas: TDaisyLabel;
    edtScrollCanvas: TDaisyTextInput;
    btnScrollCanvas: TDaisyButton;
    scrollNested: TDaisyScrollBox;
    lblScrollNested: TDaisyLabel;
    chkScrollNested: TDaisyCheckBox;
    btnScrollNested: TDaisyButton;
    lblScrollCanvasEnd: TDaisyLabel;
    lblScrollPosition: TDaisyLabel;
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabAccordion: TDaisyTabSheet;
    b2_lblAccordion: TLabel;
    b2_lblJoined: TLabel;
    b2_lblAccResult: TLabel;
    b2_accSeparate: TDaisyAccordion;
    b2_accJoined: TDaisyAccordion;
    tabAnimatedSVG: TDaisyTabSheet;
    b5_lblAnimatedSVG: TDaisyLabel;
    b5_svgClock: TDaisyAnimatedSVG;
    b5_lblClock: TDaisyLabel;
    b5_svgBlocks: TDaisyAnimatedSVG;
    b5_lblBlocks: TDaisyLabel;
    b5_svgDrizzle: TDaisyAnimatedSVG;
    b5_lblDrizzle: TDaisyLabel;
    b5_svgDustWind: TDaisyAnimatedSVG;
    b5_lblDustWind: TDaisyLabel;
    b5_svgClearDay: TDaisyAnimatedSVG;
    b5_lblClearDay: TDaisyLabel;
    b5_chkSVGActive: TDaisyCheckBox;
    b5_btnSVGRestart: TDaisyButton;
    tabBadge: TDaisyTabSheet;
    tabBadgePages: TDaisyPageControl;
    tabBadgeExample1: TDaisyTabSheet;
    b3_lblBadge: TLabel;
    b3_lblSizes: TLabel;
    b3_lblColors: TLabel;
    b3_bdgDefault: TDaisyBadge;
    b3_bdgNeutral: TDaisyBadge;
    b3_bdgPrimary: TDaisyBadge;
    b3_bdgSecondary: TDaisyBadge;
    b3_bdgAccent: TDaisyBadge;
    b3_bdgGhost: TDaisyBadge;
    b3_bdgXS: TDaisyBadge;
    b3_bdgSM: TDaisyBadge;
    b3_bdgMD: TDaisyBadge;
    b3_bdgLG: TDaisyBadge;
    b3_bdgXL: TDaisyBadge;
    b3_bdgColNeutral: TDaisyBadge;
    b3_bdgColPrimary: TDaisyBadge;
    b3_bdgColSecondary: TDaisyBadge;
    b3_bdgColAccent: TDaisyBadge;
    b3_bdgColInfo: TDaisyBadge;
    b3_bdgColSuccess: TDaisyBadge;
    b3_bdgColWarning: TDaisyBadge;
    b3_bdgColError: TDaisyBadge;
    tabBadgeExample2: TDaisyTabSheet;
    b3_lblSoft: TLabel;
    b3_lblOutline: TLabel;
    b3_lblDash: TLabel;
    b3_bdgSoftNeutral: TDaisyBadge;
    b3_bdgSoftPrimary: TDaisyBadge;
    b3_bdgSoftSecondary: TDaisyBadge;
    b3_bdgSoftAccent: TDaisyBadge;
    b3_bdgSoftInfo: TDaisyBadge;
    b3_bdgSoftSuccess: TDaisyBadge;
    b3_bdgSoftWarning: TDaisyBadge;
    b3_bdgSoftError: TDaisyBadge;
    b3_bdgOutNeutral: TDaisyBadge;
    b3_bdgOutPrimary: TDaisyBadge;
    b3_bdgOutSecondary: TDaisyBadge;
    b3_bdgOutAccent: TDaisyBadge;
    b3_bdgOutInfo: TDaisyBadge;
    b3_bdgOutSuccess: TDaisyBadge;
    b3_bdgOutWarning: TDaisyBadge;
    b3_bdgOutError: TDaisyBadge;
    b3_bdgDashNeutral: TDaisyBadge;
    b3_bdgDashPrimary: TDaisyBadge;
    b3_bdgDashSecondary: TDaisyBadge;
    b3_bdgDashAccent: TDaisyBadge;
    b3_bdgDashInfo: TDaisyBadge;
    b3_bdgDashSuccess: TDaisyBadge;
    b3_bdgDashWarning: TDaisyBadge;
    b3_bdgDashError: TDaisyBadge;
    tabBadgeExample3: TDaisyTabSheet;
    b3_lblNeutral: TLabel;
    b3_lblGhost: TLabel;
    b3_lblEmpty: TLabel;
    b3_lblIcon: TLabel;
    b3_bdgNeutralOutline: TDaisyBadge;
    b3_bdgNeutralDash: TDaisyBadge;
    b3_bdgGhostMD: TDaisyBadge;
    b3_bdgGhostLG: TDaisyBadge;
    b3_bdgEmptyXS: TDaisyBadge;
    b3_bdgEmptySM: TDaisyBadge;
    b3_bdgEmptyMD: TDaisyBadge;
    b3_bdgEmptyLG: TDaisyBadge;
    b3_bdgEmptyXL: TDaisyBadge;
    b3_bdgIconInfo: TDaisyBadge;
    b3_bdgIconSuccess: TDaisyBadge;
    b3_bdgIconWarning: TDaisyBadge;
    b3_bdgIconError: TDaisyBadge;
    b3_bdgIconAuto: TDaisyBadge;
    tabCard: TDaisyTabSheet;
    b1_lblCards: TLabel;
    b1_cardDefault: TDaisyCard;
    b1_btnBuyDefault: TDaisyButton;
    b1_cardPrimary: TDaisyCard;
    b1_btnBuyPrimary: TDaisyButton;
    b1_cardBordered: TDaisyCard;
    b1_btnBuyBordered: TDaisyButton;
    tabChart: TDaisyTabSheet;
    tabChartPages: TDaisyPageControl;
    tabChartExample1: TDaisyTabSheet;
    ch_lblLine: TDaisyLabel;
    ch_lblArea: TDaisyLabel;
    ch_chLine: TDaisyChart;
    ch_chArea: TDaisyChart;
    tabChartExample2: TDaisyTabSheet;
    ch_lblColumn: TDaisyLabel;
    ch_lblColumnStacked: TDaisyLabel;
    ch_chColumn: TDaisyChart;
    ch_chColumnStacked: TDaisyChart;
    tabChartExample3: TDaisyTabSheet;
    ch_lblBar: TDaisyLabel;
    ch_lblBarLabels: TDaisyLabel;
    ch_chBar: TDaisyChart;
    ch_chBarLabels: TDaisyChart;
    tabChartExample4: TDaisyTabSheet;
    ch_lblPie: TDaisyLabel;
    ch_lblPieRight: TDaisyLabel;
    ch_chPie: TDaisyChart;
    ch_chPieRight: TDaisyChart;
    tabChartExample5: TDaisyTabSheet;
    ch_lblDonut: TDaisyLabel;
    ch_lblDonutThin: TDaisyLabel;
    ch_chDonut: TDaisyChart;
    ch_chDonutThin: TDaisyChart;
    tabChartExample6: TDaisyTabSheet;
    ch_lblRadial: TDaisyLabel;
    ch_lblRadialSingle: TDaisyLabel;
    ch_chRadial: TDaisyChart;
    ch_chRadialSingle: TDaisyChart;
    tabChatbubble: TDaisyTabSheet;
    b4_chatStart: TDaisyChatBubble;
    b4_chatEnd: TDaisyChatBubble;
    b4_chatSvg: TDaisyChatBubble;
    b4_chatEmoji: TDaisyChatBubble;
    b4_chatPrimary: TDaisyChatBubble;
    b4_chatSecondary: TDaisyChatBubble;
    b4_chatAccent: TDaisyChatBubble;
    b4_chatInfo: TDaisyChatBubble;
    b4_chatSuccess: TDaisyChatBubble;
    b4_chatWarning: TDaisyChatBubble;
    b4_chatError: TDaisyChatBubble;
    b4_chatNoAvatar: TDaisyChatBubble;
    b4_chatNoAvatarEnd: TDaisyChatBubble;
    b4_edtChatText: TDaisyTextInput;
    b4_edtChatHeader: TDaisyTextInput;
    b4_lblChatEdit: TDaisyLabel;
    tabCountdown: TDaisyTabSheet;
    b4_cdPlain: TDaisyCountdown;
    b4_cdLarge: TDaisyCountdown;
    b4_cdClock: TDaisyCountdown;
    b4_cdLabels: TDaisyCountdown;
    b4_cdBelow: TDaisyCountdown;
    b4_cdBoxed: TDaisyCountdown;
    b4_cdLive: TDaisyCountdown;
    b4_cdMinutes: TDaisyCountdown;
    tabLabel: TDaisyTabSheet;
    b5_dlbHeading: TDaisyLabel;
    b5_dlbBody: TDaisyLabel;
    b5_dlbMuted: TDaisyLabel;
    b5_dlbEmoji: TDaisyLabel;
    b5_dlbWrap: TDaisyLabel;
    tabList: TDaisyTabSheet;
    b4_lstSecond: TDaisyList;
    b4_lstThird: TDaisyList;
    b4_lstWrap: TDaisyList;
    tabStat: TDaisyTabSheet;
    b4_statBasic: TDaisyStat;
    b4_statIcons: TDaisyStat;
    b4_statCentered: TDaisyStat;
    b4_statVertical: TDaisyStat;
    b4_statCustom: TDaisyStat;
    tabStatus: TDaisyTabSheet;
    b5_lblStatusSizes: TLabel;
    b5_lblStatusColors: TLabel;
    b5_lblStatusMore: TLabel;
    b5_stSizeXs: TDaisyStatus;
    b5_stSizeSm: TDaisyStatus;
    b5_stSizeMd: TDaisyStatus;
    b5_stSizeLg: TDaisyStatus;
    b5_stSizeXl: TDaisyStatus;
    b5_stNeutral: TDaisyStatus;
    b5_stPrimary: TDaisyStatus;
    b5_stSecondary: TDaisyStatus;
    b5_stAccent: TDaisyStatus;
    b5_stInfo: TDaisyStatus;
    b5_stSuccess: TDaisyStatus;
    b5_stWarning: TDaisyStatus;
    b5_stError: TDaisyStatus;
    b5_stPing: TDaisyStatus;
    b5_stBounce: TDaisyStatus;
    b5_stEmoji: TDaisyStatus;
    b5_stSvg: TDaisyStatus;
    tabSVGimage: TDaisyTabSheet;
    b5_svgHeart: TDaisySVGImage;
    b5_svgCheck: TDaisySVGImage;
    b5_svgSettings: TDaisySVGImage;
    b5_svgColor: TDaisySVGImage;
    b5_DaisySVGImage1: TDaisySVGImage;
    tabTable: TDaisyTabSheet;
    tabTablePages: TDaisyPageControl;
    tabTableExample1: TDaisyTabSheet;
    b5_tbBasic: TDaisyTable;
    b5_tbActive: TDaisyTable;
    b5_tbBordered: TDaisyTable;
    b5_tbHover: TDaisyTable;
    b5_tbZebra: TDaisyTable;
    b5_tbCheckbox: TDaisyTable;
    tabTableExample2: TDaisyTabSheet;
    b5_tbAvatar: TDaisyTable;
    b5_tbFooter: TDaisyTable;
    b5_tbPinRows: TDaisyTable;
    b5_tbPinCols: TDaisyTable;
    tabTableExample3: TDaisyTabSheet;
    b5_tbXs: TDaisyTable;
    b5_tbSm: TDaisyTable;
    b5_tbMd: TDaisyTable;
    b5_tbLg: TDaisyTable;
    b5_tbXl: TDaisyTable;
    b5_tbRtl: TDaisyTable;
    demoActions: TActionList;
    b1_actBuyNow: TAction;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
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

{$R *.dfm}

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
  if BiDiMode = Modes[chkRTL.Checked] then
    Exit;
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

procedure TPaletteDemoForm.b2_AccordionToggle(Sender: TObject; AIndex: Integer);
var
  LAcc: TDaisyAccordion;
begin
  LAcc := TDaisyAccordion(Sender);
  b2_lblAccResult.Caption := 'Accordion: ' + LAcc.Items[AIndex].Title + IfThen(LAcc.Items[AIndex].Expanded,
    ' opened', ' closed') + ' (' + LAcc.Name + ')';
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
  LTable: TDaisyTable;
begin
  LTable := Sender as TDaisyTable;
  lblStatusLine.Caption := Format('%s: "%s" details clicked', [LTable.Name,
    LTable.Rows[ARow].CellText(1)]);
end;

procedure TPaletteDemoForm.b1_CardActionClick(Sender: TObject);
begin
  lblStatusLine.Caption := 'Thanks! Your order was placed at ' + FormatDateTime('hh:nn:ss', Now) + '.';
end;

procedure TPaletteDemoForm.b4_ChatEditChange(Sender: TObject);
begin
  b4_chatStart.Caption := b4_edtChatText.Text;
  b4_chatStart.Header := b4_edtChatHeader.Text;
end;

procedure TPaletteDemoForm.b4_CountdownClick(Sender: TObject);
var
  LCountdown: TDaisyCountdown;
begin
  LCountdown := Sender as TDaisyCountdown;
  LCountdown.Active := not LCountdown.Active;
  if LCountdown.Active then
    lblStatusLine.Caption := LCountdown.Name + ' started'
  else
    lblStatusLine.Caption := LCountdown.Name + ' paused';
end;

procedure TPaletteDemoForm.b4_CountdownFinished(Sender: TObject);
begin
  lblStatusLine.Caption := 'Countdown finished';
end;

procedure TPaletteDemoForm.b4_ListItemClick(Sender: TObject; AIndex, AAction: Integer);
var
  LList: TDaisyList;
begin
  LList := Sender as TDaisyList;
  if AAction = 0 then
    lblStatusLine.Caption := Format('%s: row %d clicked', [LList.Name, AIndex])
  else
    lblStatusLine.Caption := Format('%s: row %d, button %d clicked', [LList.Name, AIndex, AAction]);
end;

procedure TPaletteDemoForm.b4_StatActionClick(Sender: TObject; AIndex: Integer);
var
  LStat: TDaisyStat;
begin
  LStat := Sender as TDaisyStat;
  lblStatusLine.Caption := Format('%s: "%s" clicked', [LStat.Name, LStat.Items[AIndex].ActionCaption]);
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
  lblScrollPosition.Caption := Format('Vertical: %d | Canvas: %d, %d',
    [scrollVertical.VertPosition, scrollBoth.HorzPosition, scrollBoth.VertPosition]);
end;

procedure TPaletteDemoForm.ScrollContentClick(Sender: TObject);
begin
  lblScrollPosition.Caption := 'Clicked: ' + TDaisyButton(Sender).Caption;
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
