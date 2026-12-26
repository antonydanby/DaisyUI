unit MainVCL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.StrUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.ActnList, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Daisy.Theme,
  Daisy.VCL.Control, Daisy.VCL.Button, Daisy.VCL.Panel, Daisy.VCL.Card, Daisy.VCL.Alert, Daisy.VCL.Select,
  Daisy.VCL.FormStyler, Daisy.VCL.PageControl, Daisy.VCL.CheckBox, Daisy.VCL.TextInput, Daisy.VCL.Indicator,
  Daisy.VCL.FieldSet, Daisy.VCL.Swap, Daisy.VCL.Stack, Daisy.VCL.ThemeController, System.Actions,
  Daisy.Navigation, Daisy.VCL.Breadcrumbs, Daisy.VCL.Dock, Daisy.VCL.Link, Daisy.VCL.Pagination,
  Daisy.VCL.Steps, Daisy.VCL.Badge, Daisy.VCL.Toggle, Daisy.VCL.TitleBarPanel, Vcl.TitleBarCtrls,
  Daisy.Widgets, Daisy.VCL.Labels, Daisy.VCL.SVGImage, Daisy.VCL.Status, Daisy.VCL.Table,
  Daisy.VCL.AnimatedSVG, System.Types, Vcl.ExtCtrls, Daisy.VCL.Join, Daisy.VCL.Divider, Daisy.VCL.Hero,
  Vcl.Imaging.pngimage, Vcl.Imaging.jpeg;

type
  TPaletteDemoForm = class(TForm)
    tabDivider: TDaisyTabSheet;
    lblDividerPlain: TDaisyLabel;
    dividerPlain: TDaisyDivider;
    lblDividerText: TDaisyLabel;
    dividerText: TDaisyDivider;
    lblDividerStart: TDaisyLabel;
    dividerStart: TDaisyDivider;
    lblDividerEnd: TDaisyLabel;
    dividerEnd: TDaisyDivider;
    lblDividerHorizontal: TDaisyLabel;
    pnlDividerLeft: TDaisyPanel;
    lblDividerLeft: TDaisyLabel;
    dividerHorizontal: TDaisyDivider;
    pnlDividerRight: TDaisyPanel;
    lblDividerRight: TDaisyLabel;
    lblDividerVariants: TDaisyLabel;
    dividerNeutral: TDaisyDivider;
    dividerPrimary: TDaisyDivider;
    dividerSecondary: TDaisyDivider;
    dividerAccent: TDaisyDivider;
    dividerSuccess: TDaisyDivider;
    dividerWarning: TDaisyDivider;
    dividerInfo: TDaisyDivider;
    dividerError: TDaisyDivider;
    tabHero: TDaisyTabSheet;
    lblHeroCentered: TDaisyLabel;
    heroCentered: TDaisyHero;
    btnHeroCentered: TDaisyButton;
    lblHeroOverlay: TDaisyLabel;
    heroOverlay: TDaisyHero;
    btnHeroOverlay: TDaisyButton;
    lblHeroFigureLeft: TDaisyLabel;
    heroFigureLeft: TDaisyHero;
    btnHeroFigureLeft: TDaisyButton;
    lblHeroFigureRight: TDaisyLabel;
    heroFigureRight: TDaisyHero;
    btnHeroFigureRight: TDaisyButton;
    tabJoin: TDaisyTabSheet;
    lblJoinHorizontal: TDaisyLabel;
    joinHorizontal: TDaisyJoin;
    btnJoinH1: TDaisyButton;
    btnJoinH2: TDaisyButton;
    btnJoinH3: TDaisyButton;
    lblJoinVertical: TDaisyLabel;
    joinVertical: TDaisyJoin;
    btnJoinV1: TDaisyButton;
    btnJoinV2: TDaisyButton;
    btnJoinV3: TDaisyButton;
    lblJoinResponsive: TDaisyLabel;
    joinResponsive: TDaisyJoin;
    btnJoinR1: TDaisyButton;
    btnJoinR2: TDaisyButton;
    btnJoinR3: TDaisyButton;
    btnJoinResize: TDaisyButton;
    lblJoinMixed: TDaisyLabel;
    joinMixed: TDaisyJoin;
    edtJoinSearch: TDaisyTextInput;
    selJoinCategory: TDaisySelect;
    indJoinSearch: TDaisyIndicator;
    btnJoinSearch: TDaisyButton;
    lblJoinRadius: TDaisyLabel;
    joinRadius: TDaisyJoin;
    btnJoinPill1: TDaisyButton;
    btnJoinPill2: TDaisyButton;
    btnJoinPill3: TDaisyButton;
    lblJoinRadio: TDaisyLabel;
    joinRadio: TDaisyJoin;
    btnJoinChoice1: TDaisyButton;
    btnJoinChoice2: TDaisyButton;
    btnJoinChoice3: TDaisyButton;
    lblJoinResult: TDaisyLabel;
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabFormstyler: TDaisyTabSheet;
    lblStylerHelp: TDaisyLabel;
    stylerPreviewPanel: TDaisyPanel;
    lblStylerThemeHelp: TDaisyLabel;
    tabIndicator: TDaisyTabSheet;
    b1_lblIndicator: TLabel;
    b1_lblIndicatorPlacement: TLabel;
    b1_lblIndicatorResult: TLabel;
    b1_indBadge: TDaisyIndicator;
    b1_pnlBadge: TDaisyPanel;
    b1_indStatus: TDaisyIndicator;
    b1_pnlStatus: TDaisyPanel;
    b1_indButton: TDaisyIndicator;
    b1_pnlButton: TDaisyPanel;
    b1_indLarge: TDaisyIndicator;
    b1_pnlLarge: TDaisyPanel;
    b1_indNew: TDaisyIndicator;
    b1_pnlNew: TDaisyPanel;
    b1_indP1: TDaisyIndicator;
    b1_pnlP1: TDaisyPanel;
    b1_indP2: TDaisyIndicator;
    b1_pnlP2: TDaisyPanel;
    b1_indP3: TDaisyIndicator;
    b1_pnlP3: TDaisyPanel;
    b1_indP4: TDaisyIndicator;
    b1_pnlP4: TDaisyPanel;
    b1_indP5: TDaisyIndicator;
    b1_pnlP5: TDaisyPanel;
    b1_indP6: TDaisyIndicator;
    b1_pnlP6: TDaisyPanel;
    tabPanel: TDaisyTabSheet;
    b5_pnlPlain: TDaisyPanel;
    b5_lblPanelTitle: TDaisyLabel;
    b5_lblPanelText: TDaisyLabel;
    b5_pnlPrimary: TDaisyPanel;
    b5_lblPrimaryTitle: TDaisyLabel;
    b5_lblPrimaryText: TDaisyLabel;
    tabStack: TDaisyTabSheet;
    b1_lblStack: TLabel;
    b1_lblStackHint: TLabel;
    b1_lblStackBottom: TLabel;
    b1_lblStackTop: TLabel;
    b1_lblStackStart: TLabel;
    b1_lblStackEnd: TLabel;
    b1_stkBottom: TDaisyStack;
    b1_stkBottomC: TDaisyCard;
    b1_stkBottomB: TDaisyCard;
    b1_stkBottomA: TDaisyCard;
    b1_stkTop: TDaisyStack;
    b1_stkTopC: TDaisyCard;
    b1_stkTopB: TDaisyCard;
    b1_stkTopA: TDaisyCard;
    b1_stkStart: TDaisyStack;
    b1_stkStartC: TDaisyCard;
    b1_stkStartB: TDaisyCard;
    b1_stkStartA: TDaisyCard;
    b1_stkEnd: TDaisyStack;
    b1_stkEndC: TDaisyCard;
    b1_stkEndB: TDaisyCard;
    b1_stkEndA: TDaisyCard;
    b1_stkPlainBottom: TDaisyStack;
    b1_stkPlainBottomC: TDaisyCard;
    b1_stkPlainBottomB: TDaisyCard;
    b1_stkPlainBottomA: TDaisyCard;
    b1_stkNeutralTop: TDaisyStack;
    b1_stkNeutralTopC: TDaisyCard;
    b1_stkNeutralTopB: TDaisyCard;
    b1_stkNeutralTopA: TDaisyCard;
    b1_stkPlainStart: TDaisyStack;
    b1_stkPlainStartC: TDaisyCard;
    b1_stkPlainStartB: TDaisyCard;
    b1_stkPlainStartA: TDaisyCard;
    b1_stkNeutralEnd: TDaisyStack;
    b1_stkNeutralEndC: TDaisyCard;
    b1_stkNeutralEndB: TDaisyCard;
    b1_stkNeutralEndA: TDaisyCard;
    tabTitlebarpanel: TDaisyTabSheet;
    b1_tbpMain: TDaisyTitleBarPanel;
    b1_badgeTitle: TDaisyBadge;
    b1_edtTitleSearch: TDaisyTextInput;
    b1_togTitle: TDaisyToggle;
    lblTitleBarHelp: TDaisyLabel;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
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

procedure TPaletteDemoForm.b1_IndicatorItemClick(Sender: TObject);
begin
  b1_lblIndicatorResult.Caption := 'Inbox clicked at ' + FormatDateTime('hh:nn:ss', Now);
end;


procedure TPaletteDemoForm.JoinActionClick(Sender: TObject);
begin
  lblJoinResult.Caption := 'Action: ' + TDaisyButton(Sender).Caption;
end;

procedure TPaletteDemoForm.JoinResizeClick(Sender: TObject);
begin
  if joinResponsive.Width > 360 then joinResponsive.Width := 280
  else joinResponsive.Width := 500;
end;

procedure TPaletteDemoForm.JoinSearchClick(Sender: TObject);
begin
  lblJoinResult.Caption := 'Search: ' + edtJoinSearch.Text + ' in ' +
    selJoinCategory.Items[selJoinCategory.ItemIndex];
end;

procedure TPaletteDemoForm.JoinSelectionChange(Sender: TObject);
const
  Sizes: array[0..2] of string = ('Small', 'Medium', 'Large');
begin
  if (joinRadio.SelectedIndex >= Low(Sizes)) and (joinRadio.SelectedIndex <= High(Sizes)) then
    lblJoinResult.Caption := 'Selected size: ' + Sizes[joinRadio.SelectedIndex];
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
