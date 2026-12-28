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
  Daisy.Toasts, Daisy.VCL.Toast, Daisy.VCL.Range, Daisy.VCL.Rating, Daisy.VCL.Loading, System.Types,
  Vcl.ExtCtrls, Daisy.Widgets, Daisy.VCL.Labels, Daisy.VCL.Radio;

type
  TPaletteDemoForm = class(TForm)
    tabButtonAura: TDaisyTabSheet;
    lblAuraKinds: TDaisyLabel;
    btnAuraDefault: TDaisyButton;
    btnAuraDual: TDaisyButton;
    btnAuraRainbow: TDaisyButton;
    btnAuraHolo: TDaisyButton;
    btnAuraGold: TDaisyButton;
    btnAuraSilver: TDaisyButton;
    btnAuraGlow: TDaisyButton;
    lblAuraSizes: TDaisyLabel;
    btnAuraSizeXS: TDaisyButton;
    btnAuraSizeSM: TDaisyButton;
    btnAuraSizeMD: TDaisyButton;
    btnAuraSizeLG: TDaisyButton;
    btnAuraSizeXL: TDaisyButton;
    lblAuraCustom: TDaisyLabel;
    btnAuraColour: TDaisyButton;
    btnAuraBack: TDaisyButton;
    btnAuraStatic: TDaisyButton;
    btnAuraFast: TDaisyButton;
    lblAuraCards: TDaisyLabel;
    cardAuraDefault: TDaisyCard;
    cardAuraRainbow: TDaisyCard;
    cardAuraHolo: TDaisyCard;
    cardAuraGold: TDaisyCard;
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabButton: TDaisyTabSheet;
    tabButtonPages: TDaisyPageControl;
    tabButtonExample1: TDaisyTabSheet;
    b1_lblSizes: TLabel;
    b1_btnXS: TDaisyButton;
    b1_btnSM: TDaisyButton;
    b1_btnMD: TDaisyButton;
    b1_btnLG: TDaisyButton;
    b1_btnXL: TDaisyButton;
    tabButtonExample2: TDaisyTabSheet;
    b1_lblStyles: TLabel;
    b1_btnOutline: TDaisyButton;
    b1_btnDash: TDaisyButton;
    b1_btnSoft: TDaisyButton;
    b1_btnGhost: TDaisyButton;
    b1_btnDisabled: TDaisyButton;
    tabButtonExample3: TDaisyTabSheet;
    b1_lblVariants: TLabel;
    b1_btnDefault: TDaisyButton;
    b1_btnNeutral: TDaisyButton;
    b1_btnPrimary: TDaisyButton;
    b1_btnSecondary: TDaisyButton;
    b1_btnAccent: TDaisyButton;
    b1_btnInfo: TDaisyButton;
    b1_btnSuccess: TDaisyButton;
    b1_btnWarning: TDaisyButton;
    b1_btnError: TDaisyButton;
    tabButtonCaptions: TDaisyTabSheet;
    lblCaptionAlignment: TDaisyLabel;
    btnCaptionAlign0: TDaisyButton;
    btnCaptionWrap0: TDaisyButton;
    btnCaptionAlign1: TDaisyButton;
    btnCaptionWrap1: TDaisyButton;
    btnCaptionAlign2: TDaisyButton;
    btnCaptionWrap2: TDaisyButton;
    lblCaptionWrapping: TDaisyLabel;
    btnCaptionSVG: TDaisyButton;
    btnCaptionBadge: TDaisyBadgeButton;
    btnCaptionDropdown: TDaisyDropdownMenu;
    btnCaptionLoading: TDaisyLoadingButton;
    lblCaptionOptions: TDaisyLabel;
    chkCaptionWrap: TDaisyCheckBox;
    radCaptionWrap: TDaisyRadio;
    tglCaptionWrap: TDaisyToggle;
    themeCaptionWrap: TDaisyThemeController;
    tabSquarebutton: TDaisyTabSheet;
    b2_lblSquare: TLabel;
    b2_btnSquareXS: TDaisySquareButton;
    b2_btnSquareSM: TDaisySquareButton;
    b2_btnSquareMD: TDaisySquareButton;
    b2_btnSquareLG: TDaisySquareButton;
    b2_btnSquareXL: TDaisySquareButton;
    b2_btnSquareGhost: TDaisySquareButton;
    tabCirclebutton: TDaisyTabSheet;
    b2_lblCircle: TLabel;
    b2_btnCircleXS: TDaisyCircleButton;
    b2_btnCircleSM: TDaisyCircleButton;
    b2_btnCircleMD: TDaisyCircleButton;
    b2_btnCircleLG: TDaisyCircleButton;
    b2_btnCircleXL: TDaisyCircleButton;
    b2_btnCircleGhost: TDaisyCircleButton;
    tabBadgebutton: TDaisyTabSheet;
    b3_lblButton: TLabel;
    b3_btnInbox: TDaisyBadgeButton;
    b3_btnInboxSecondary: TDaisyBadgeButton;
    b3_btnNotify: TDaisyBadgeButton;
    b3_btnBadgeIcon: TDaisyBadgeButton;
    b3_btnBadgeSmall: TDaisyBadgeButton;
    tabDropdownmenu: TDaisyTabSheet;
    b2_lblDropdown: TLabel;
    b2_lblDropResult: TLabel;
    b2_ddMenu: TDaisyDropdownMenu;
    b2_ddEnd: TDaisyDropdownMenu;
    b2_ddTop: TDaisyDropdownMenu;
    b2_ddSide: TDaisyDropdownMenu;
    tabFloatingactionbutton: TDaisyTabSheet;
    b2_lblFab: TLabel;
    b2_lblFabResult: TLabel;
    b2_lblArc: TLabel;
    b2_fabDown: TDaisyFloatingActionButton;
    b2_fabRight: TDaisyFloatingActionButton;
    b2_fabLeft: TDaisyFloatingActionButton;
    b2_fabUp: TDaisyFloatingActionButton;
    b2_fabArc: TDaisyFloatingActionButton;
    tabLoading: TDaisyTabSheet;
    b2_lblLoading: TLabel;
    b2_lblAnimation: TLabel;
    b2_lblAnimStatus: TLabel;
    b2_btnLoadSpinner: TDaisyLoadingButton;
    b2_btnLoadRing: TDaisyLoadingButton;
    b2_btnLoadDots: TDaisyLoadingButton;
    b2_btnLoadBars: TDaisyLoadingButton;
    b2_btnLoadBall: TDaisyLoadingButton;
    b2_btnLoadRight: TDaisyLoadingButton;
    b2_btnLoadReplace: TDaisyLoadingButton;
    b2_btnLoadCaption: TDaisyLoadingButton;
    b2_btnToggleLoading: TDaisyButton;
    b2_btnAnimDots: TDaisyAnimationButton;
    b2_btnAnimBars: TDaisyAnimationButton;
    b2_btnAnimBall: TDaisyAnimationButton;
    b2_lblLoadingCtl: TLabel;
    b2_lblLoadKinds: TLabel;
    b2_lblLoadSizes: TLabel;
    b2_lblLoadVariants: TLabel;
    b2_ldSpinner: TDaisyLoading;
    b2_ldRing: TDaisyLoading;
    b2_ldDots: TDaisyLoading;
    b2_ldBars: TDaisyLoading;
    b2_ldBall: TDaisyLoading;
    b2_ldInfinity: TDaisyLoading;
    b2_ldXs: TDaisyLoading;
    b2_ldSm: TDaisyLoading;
    b2_ldMd: TDaisyLoading;
    b2_ldLg: TDaisyLoading;
    b2_ldXl: TDaisyLoading;
    b2_ldNeutral: TDaisyLoading;
    b2_ldPrimary: TDaisyLoading;
    b2_ldSecondary: TDaisyLoading;
    b2_ldAccent: TDaisyLoading;
    b2_ldInfo: TDaisyLoading;
    b2_ldSuccess: TDaisyLoading;
    b2_ldWarning: TDaisyLoading;
    b2_ldError: TDaisyLoading;
    tabSwap: TDaisyTabSheet;
    b1_lblSwap: TLabel;
    b1_lblSwapText: TLabel;
    b1_lblSwapVolume: TLabel;
    b1_lblSwapRotate: TLabel;
    b1_lblSwapFlip: TLabel;
    b1_lblSwapInd: TLabel;
    b1_lblSwapResult: TLabel;
    b1_swText: TDaisySwap;
    b1_swVolume: TDaisySwap;
    b1_swRotate: TDaisySwap;
    b1_swFlip: TDaisySwap;
    b1_swInd: TDaisySwap;
    tabThemecontroller: TDaisyTabSheet;
    b1_themeCtl: TDaisyThemeController;
    lblControllerHelp: TDaisyLabel;
    demoActions: TActionList;
    b2_actToggleLoading: TAction;
    b3_actInbox: TAction;
    b3_actNotify: TAction;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
    load_XXL_01: TDaisyLoading;
    load_XXL_02: TDaisyLoading;
    load_XXL_03: TDaisyLoading;
    load_XXL_04: TDaisyLoading;
    procedure b1_SwapChange(Sender: TObject);
    procedure b2_AnimationFinished(Sender: TObject);
    procedure b2_DropdownItemClick(Sender: TObject; AItem: TDaisyItem);
    procedure b2_FabItemClick(Sender: TObject; AItem: TDaisyItem);
    procedure b2_btnToggleLoadingClick(Sender: TObject);
    procedure b3_BadgeButtonClick(Sender: TObject);
    procedure b3_InboxExecute(Sender: TObject);
    procedure b3_NotifyExecute(Sender: TObject);
    procedure BaseColourSelectChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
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

procedure TPaletteDemoForm.b1_SwapChange(Sender: TObject);
begin
  if Sender is TDaisySwap then
    b1_lblSwapResult.Caption := TDaisySwap(Sender).Name + ' is now ' +
      IfThen(TDaisySwap(Sender).Active, 'on', 'off');
end;

procedure TPaletteDemoForm.b2_AnimationFinished(Sender: TObject);
begin
  b2_lblAnimStatus.Caption := 'Animation finished: ' + TDaisyAnimationButton(Sender).Name;
end;

procedure TPaletteDemoForm.b2_DropdownItemClick(Sender: TObject; AItem: TDaisyItem);
begin
  b2_lblDropResult.Caption := 'Selected: ' + AItem.Caption + ' (from ' + TComponent(Sender).Name + ')';
end;

procedure TPaletteDemoForm.b2_FabItemClick(Sender: TObject; AItem: TDaisyItem);
begin
  b2_lblFabResult.Caption := 'FAB action: ' + IfThen(AItem.Description <> '', AItem.Description,
    'item ' + IntToStr(AItem.Index + 1)) + ' (' + TComponent(Sender).Name + ')';
end;

procedure TPaletteDemoForm.b2_btnToggleLoadingClick(Sender: TObject);
var
  LLoad: TDaisyLoadingButton;
begin
  for LLoad in [b2_btnLoadSpinner, b2_btnLoadRing, b2_btnLoadDots, b2_btnLoadBars, b2_btnLoadBall,
    b2_btnLoadRight, b2_btnLoadReplace, b2_btnLoadCaption] do
    LLoad.Loading := not LLoad.Loading;
end;

procedure TPaletteDemoForm.b3_BadgeButtonClick(Sender: TObject);
var
  LButton: TDaisyBadgeButton;
begin
  LButton := Sender as TDaisyBadgeButton;
  lblStatusLine.Caption := Format('%s clicked (badge: %s)', [LButton.Caption, LButton.BadgeText]);
end;

procedure TPaletteDemoForm.b3_InboxExecute(Sender: TObject);
begin
  lblStatusLine.Caption := Format('%s clicked (badge: %s)', [b3_actInbox.Caption, b3_btnInbox.BadgeText]);
end;

procedure TPaletteDemoForm.b3_NotifyExecute(Sender: TObject);
begin
  lblStatusLine.Caption := Format('%s clicked (badge: %s)', [b3_actNotify.Caption, b3_btnNotify.BadgeText]);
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
