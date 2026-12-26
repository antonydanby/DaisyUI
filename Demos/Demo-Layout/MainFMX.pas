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
  FMX.Controls.Presentation, Daisy.Widgets, Daisy.Tables, Daisy.FMX.Labels, Daisy.FMX.SVGImage,
  Daisy.FMX.Status, Daisy.FMX.Table, Daisy.FMX.AnimatedSVG, Daisy.FMX.Join, Daisy.FMX.Divider, Daisy.FMX.Hero;

type
  TPaletteDemoForm = class(TForm)
    tabDivider: TDaisyFmxTabSheet;
    lblDividerPlain: TDaisyFmxLabel;
    dividerPlain: TDaisyFmxDivider;
    lblDividerText: TDaisyFmxLabel;
    dividerText: TDaisyFmxDivider;
    lblDividerStart: TDaisyFmxLabel;
    dividerStart: TDaisyFmxDivider;
    lblDividerEnd: TDaisyFmxLabel;
    dividerEnd: TDaisyFmxDivider;
    lblDividerHorizontal: TDaisyFmxLabel;
    pnlDividerLeft: TDaisyFmxPanel;
    lblDividerLeft: TDaisyFmxLabel;
    dividerHorizontal: TDaisyFmxDivider;
    pnlDividerRight: TDaisyFmxPanel;
    lblDividerRight: TDaisyFmxLabel;
    lblDividerVariants: TDaisyFmxLabel;
    dividerNeutral: TDaisyFmxDivider;
    dividerPrimary: TDaisyFmxDivider;
    dividerSecondary: TDaisyFmxDivider;
    dividerAccent: TDaisyFmxDivider;
    dividerSuccess: TDaisyFmxDivider;
    dividerWarning: TDaisyFmxDivider;
    dividerInfo: TDaisyFmxDivider;
    dividerError: TDaisyFmxDivider;
    tabHero: TDaisyFmxTabSheet;
    lblHeroCentered: TDaisyFmxLabel;
    heroCentered: TDaisyFmxHero;
    btnHeroCentered: TDaisyFmxButton;
    lblHeroOverlay: TDaisyFmxLabel;
    heroOverlay: TDaisyFmxHero;
    btnHeroOverlay: TDaisyFmxButton;
    lblHeroFigureLeft: TDaisyFmxLabel;
    heroFigureLeft: TDaisyFmxHero;
    btnHeroFigureLeft: TDaisyFmxButton;
    lblHeroFigureRight: TDaisyFmxLabel;
    heroFigureRight: TDaisyFmxHero;
    btnHeroFigureRight: TDaisyFmxButton;
    tabJoin: TDaisyFmxTabSheet;
    lblJoinHorizontal: TDaisyFmxLabel;
    joinHorizontal: TDaisyFmxJoin;
    btnJoinH1: TDaisyFmxButton;
    btnJoinH2: TDaisyFmxButton;
    btnJoinH3: TDaisyFmxButton;
    lblJoinVertical: TDaisyFmxLabel;
    joinVertical: TDaisyFmxJoin;
    btnJoinV1: TDaisyFmxButton;
    btnJoinV2: TDaisyFmxButton;
    btnJoinV3: TDaisyFmxButton;
    lblJoinResponsive: TDaisyFmxLabel;
    joinResponsive: TDaisyFmxJoin;
    btnJoinR1: TDaisyFmxButton;
    btnJoinR2: TDaisyFmxButton;
    btnJoinR3: TDaisyFmxButton;
    btnJoinResize: TDaisyFmxButton;
    lblJoinMixed: TDaisyFmxLabel;
    joinMixed: TDaisyFmxJoin;
    edtJoinSearch: TDaisyFmxTextInput;
    selJoinCategory: TDaisyFmxSelect;
    indJoinSearch: TDaisyFmxIndicator;
    btnJoinSearch: TDaisyFmxButton;
    lblJoinRadius: TDaisyFmxLabel;
    joinRadius: TDaisyFmxJoin;
    btnJoinPill1: TDaisyFmxButton;
    btnJoinPill2: TDaisyFmxButton;
    btnJoinPill3: TDaisyFmxButton;
    lblJoinRadio: TDaisyFmxLabel;
    joinRadio: TDaisyFmxJoin;
    btnJoinChoice1: TDaisyFmxButton;
    btnJoinChoice2: TDaisyFmxButton;
    btnJoinChoice3: TDaisyFmxButton;
    lblJoinResult: TDaisyFmxLabel;
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabFormstyler: TDaisyFmxTabSheet;
    lblStylerHelp: TDaisyFmxLabel;
    stylerPreviewPanel: TDaisyFmxPanel;
    lblStylerThemeHelp: TDaisyFmxLabel;
    tabIndicator: TDaisyFmxTabSheet;
    b1_lblIndicator: TLabel;
    b1_lblIndicatorPlacement: TLabel;
    b1_lblIndicatorResult: TLabel;
    b1_indBadge: TDaisyFmxIndicator;
    b1_pnlBadge: TDaisyFmxPanel;
    b1_indStatus: TDaisyFmxIndicator;
    b1_pnlStatus: TDaisyFmxPanel;
    b1_indButton: TDaisyFmxIndicator;
    b1_pnlButton: TDaisyFmxPanel;
    b1_indLarge: TDaisyFmxIndicator;
    b1_pnlLarge: TDaisyFmxPanel;
    b1_indNew: TDaisyFmxIndicator;
    b1_pnlNew: TDaisyFmxPanel;
    b1_indP1: TDaisyFmxIndicator;
    b1_pnlP1: TDaisyFmxPanel;
    b1_indP2: TDaisyFmxIndicator;
    b1_pnlP2: TDaisyFmxPanel;
    b1_indP3: TDaisyFmxIndicator;
    b1_pnlP3: TDaisyFmxPanel;
    b1_indP4: TDaisyFmxIndicator;
    b1_pnlP4: TDaisyFmxPanel;
    b1_indP5: TDaisyFmxIndicator;
    b1_pnlP5: TDaisyFmxPanel;
    b1_indP6: TDaisyFmxIndicator;
    b1_pnlP6: TDaisyFmxPanel;
    tabPanel: TDaisyFmxTabSheet;
    b5_pnlPlain: TDaisyFmxPanel;
    b5_lblPanelTitle: TDaisyFmxLabel;
    b5_lblPanelText: TDaisyFmxLabel;
    b5_pnlPrimary: TDaisyFmxPanel;
    b5_lblPrimaryTitle: TDaisyFmxLabel;
    b5_lblPrimaryText: TDaisyFmxLabel;
    tabStack: TDaisyFmxTabSheet;
    b1_lblStack: TLabel;
    b1_lblStackBottom: TLabel;
    b1_lblStackTop: TLabel;
    b1_lblStackStart: TLabel;
    b1_lblStackEnd: TLabel;
    b1_lblStackHint: TLabel;
    b1_stkBottom: TDaisyFmxStack;
    b1_stkBottomC: TDaisyFmxCard;
    b1_stkBottomB: TDaisyFmxCard;
    b1_stkBottomA: TDaisyFmxCard;
    b1_stkTop: TDaisyFmxStack;
    b1_stkTopC: TDaisyFmxCard;
    b1_stkTopB: TDaisyFmxCard;
    b1_stkTopA: TDaisyFmxCard;
    b1_stkStart: TDaisyFmxStack;
    b1_stkStartC: TDaisyFmxCard;
    b1_stkStartB: TDaisyFmxCard;
    b1_stkStartA: TDaisyFmxCard;
    b1_stkEnd: TDaisyFmxStack;
    b1_stkEndC: TDaisyFmxCard;
    b1_stkEndB: TDaisyFmxCard;
    b1_stkEndA: TDaisyFmxCard;
    b1_stkPlainBottom: TDaisyFmxStack;
    b1_stkPlainBottomC: TDaisyFmxCard;
    b1_stkPlainBottomB: TDaisyFmxCard;
    b1_stkPlainBottomA: TDaisyFmxCard;
    b1_stkNeutralTop: TDaisyFmxStack;
    b1_stkNeutralTopC: TDaisyFmxCard;
    b1_stkNeutralTopB: TDaisyFmxCard;
    b1_stkNeutralTopA: TDaisyFmxCard;
    b1_stkPlainStart: TDaisyFmxStack;
    b1_stkPlainStartC: TDaisyFmxCard;
    b1_stkPlainStartB: TDaisyFmxCard;
    b1_stkPlainStartA: TDaisyFmxCard;
    b1_stkNeutralEnd: TDaisyFmxStack;
    b1_stkNeutralEndC: TDaisyFmxCard;
    b1_stkNeutralEndB: TDaisyFmxCard;
    b1_stkNeutralEndA: TDaisyFmxCard;
    tabTitlebarpanel: TDaisyFmxTabSheet;
    b1_tbpMain: TDaisyFmxTitleBarPanel;
    b1_badgeTitle: TDaisyFmxBadge;
    b1_edtTitleSearch: TDaisyFmxTextInput;
    b1_togTitle: TDaisyFmxToggle;
    lblTitleBarHelp: TDaisyFmxLabel;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    procedure JoinActionClick(Sender: TObject);
    procedure JoinResizeClick(Sender: TObject);
    procedure JoinSearchClick(Sender: TObject);
    procedure JoinSelectionChange(Sender: TObject);
    procedure b1_IndicatorItemClick(Sender: TObject);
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

procedure TPaletteDemoForm.b1_IndicatorItemClick(Sender: TObject);
begin
  b1_lblIndicatorResult.Text := 'Inbox clicked at ' + FormatDateTime('hh:nn:ss', Now);
end;


procedure TPaletteDemoForm.JoinActionClick(Sender: TObject);
begin
  lblJoinResult.Text := 'Action: ' + TDaisyFmxButton(Sender).Text;
end;

procedure TPaletteDemoForm.JoinResizeClick(Sender: TObject);
begin
  if joinResponsive.Width > 360 then joinResponsive.Width := 280
  else joinResponsive.Width := 500;
end;

procedure TPaletteDemoForm.JoinSearchClick(Sender: TObject);
begin
  lblJoinResult.Text := 'Search: ' + edtJoinSearch.Text + ' in ' +
    selJoinCategory.Items[selJoinCategory.ItemIndex];
end;

procedure TPaletteDemoForm.JoinSelectionChange(Sender: TObject);
const
  Sizes: array[0..2] of string = ('Small', 'Medium', 'Large');
begin
  if (joinRadio.SelectedIndex >= Low(Sizes)) and (joinRadio.SelectedIndex <= High(Sizes)) then
    lblJoinResult.Text := 'Selected size: ' + Sizes[joinRadio.SelectedIndex];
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
