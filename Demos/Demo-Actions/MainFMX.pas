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
  Daisy.FMX.Loading, Daisy.Widgets, Daisy.FMX.Labels, Daisy.FMX.Radio;

type
  TPaletteDemoForm = class(TForm)
    tabButtonAura: TDaisyFmxTabSheet;
    lblAuraKinds: TDaisyFmxLabel;
    btnAuraDefault: TDaisyFmxButton;
    btnAuraDual: TDaisyFmxButton;
    btnAuraRainbow: TDaisyFmxButton;
    btnAuraHolo: TDaisyFmxButton;
    btnAuraGold: TDaisyFmxButton;
    btnAuraSilver: TDaisyFmxButton;
    btnAuraGlow: TDaisyFmxButton;
    lblAuraSizes: TDaisyFmxLabel;
    btnAuraSizeXS: TDaisyFmxButton;
    btnAuraSizeSM: TDaisyFmxButton;
    btnAuraSizeMD: TDaisyFmxButton;
    btnAuraSizeLG: TDaisyFmxButton;
    btnAuraSizeXL: TDaisyFmxButton;
    lblAuraCustom: TDaisyFmxLabel;
    btnAuraColour: TDaisyFmxButton;
    btnAuraBack: TDaisyFmxButton;
    btnAuraStatic: TDaisyFmxButton;
    btnAuraFast: TDaisyFmxButton;
    lblAuraCards: TDaisyFmxLabel;
    cardAuraDefault: TDaisyFmxCard;
    cardAuraRainbow: TDaisyFmxCard;
    cardAuraHolo: TDaisyFmxCard;
    cardAuraGold: TDaisyFmxCard;
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabButton: TDaisyFmxTabSheet;
    tabButtonPages: TDaisyFmxPageControl;
    tabButtonExample1: TDaisyFmxTabSheet;
    b1_lblSizes: TLabel;
    b1_btnXS: TDaisyFmxButton;
    b1_btnSM: TDaisyFmxButton;
    b1_btnMD: TDaisyFmxButton;
    b1_btnLG: TDaisyFmxButton;
    b1_btnXL: TDaisyFmxButton;
    tabButtonExample2: TDaisyFmxTabSheet;
    b1_lblStyles: TLabel;
    b1_btnOutline: TDaisyFmxButton;
    b1_btnDash: TDaisyFmxButton;
    b1_btnSoft: TDaisyFmxButton;
    b1_btnGhost: TDaisyFmxButton;
    b1_btnDisabled: TDaisyFmxButton;
    tabButtonExample3: TDaisyFmxTabSheet;
    b1_lblVariants: TLabel;
    b1_btnDefault: TDaisyFmxButton;
    b1_btnNeutral: TDaisyFmxButton;
    b1_btnPrimary: TDaisyFmxButton;
    b1_btnSecondary: TDaisyFmxButton;
    b1_btnAccent: TDaisyFmxButton;
    b1_btnInfo: TDaisyFmxButton;
    b1_btnSuccess: TDaisyFmxButton;
    b1_btnWarning: TDaisyFmxButton;
    b1_btnError: TDaisyFmxButton;
    tabButtonCaptions: TDaisyFmxTabSheet;
    lblCaptionAlignment: TDaisyFmxLabel;
    btnCaptionAlign0: TDaisyFmxButton;
    btnCaptionWrap0: TDaisyFmxButton;
    btnCaptionAlign1: TDaisyFmxButton;
    btnCaptionWrap1: TDaisyFmxButton;
    btnCaptionAlign2: TDaisyFmxButton;
    btnCaptionWrap2: TDaisyFmxButton;
    lblCaptionWrapping: TDaisyFmxLabel;
    btnCaptionSVG: TDaisyFmxButton;
    btnCaptionBadge: TDaisyFmxBadgeButton;
    btnCaptionDropdown: TDaisyFmxDropdownMenu;
    btnCaptionLoading: TDaisyFmxLoadingButton;
    lblCaptionOptions: TDaisyFmxLabel;
    chkCaptionWrap: TDaisyFmxCheckBox;
    radCaptionWrap: TDaisyFmxRadio;
    tglCaptionWrap: TDaisyFmxToggle;
    themeCaptionWrap: TDaisyFmxThemeController;
    tabSquarebutton: TDaisyFmxTabSheet;
    b2_lblSquare: TLabel;
    b2_btnSquareXS: TDaisyFmxSquareButton;
    b2_btnSquareSM: TDaisyFmxSquareButton;
    b2_btnSquareMD: TDaisyFmxSquareButton;
    b2_btnSquareLG: TDaisyFmxSquareButton;
    b2_btnSquareXL: TDaisyFmxSquareButton;
    b2_btnSquareGhost: TDaisyFmxSquareButton;
    tabCirclebutton: TDaisyFmxTabSheet;
    b2_lblCircle: TLabel;
    b2_btnCircleXS: TDaisyFmxCircleButton;
    b2_btnCircleSM: TDaisyFmxCircleButton;
    b2_btnCircleMD: TDaisyFmxCircleButton;
    b2_btnCircleLG: TDaisyFmxCircleButton;
    b2_btnCircleXL: TDaisyFmxCircleButton;
    b2_btnCircleGhost: TDaisyFmxCircleButton;
    tabBadgebutton: TDaisyFmxTabSheet;
    b3_lblButton: TLabel;
    b3_btnInbox: TDaisyFmxBadgeButton;
    b3_btnInboxSecondary: TDaisyFmxBadgeButton;
    b3_btnNotify: TDaisyFmxBadgeButton;
    b3_btnBadgeIcon: TDaisyFmxBadgeButton;
    b3_btnBadgeSmall: TDaisyFmxBadgeButton;
    tabDropdownmenu: TDaisyFmxTabSheet;
    b2_lblDropdown: TLabel;
    b2_lblDropResult: TLabel;
    b2_ddMenu: TDaisyFmxDropdownMenu;
    b2_ddEnd: TDaisyFmxDropdownMenu;
    b2_ddTop: TDaisyFmxDropdownMenu;
    b2_ddSide: TDaisyFmxDropdownMenu;
    tabFloatingactionbutton: TDaisyFmxTabSheet;
    b2_lblFab: TLabel;
    b2_lblFabResult: TLabel;
    b2_lblArc: TLabel;
    b2_fabDown: TDaisyFmxFloatingActionButton;
    b2_fabRight: TDaisyFmxFloatingActionButton;
    b2_fabLeft: TDaisyFmxFloatingActionButton;
    b2_fabUp: TDaisyFmxFloatingActionButton;
    b2_fabArc: TDaisyFmxFloatingActionButton;
    tabLoading: TDaisyFmxTabSheet;
    b2_lblLoading: TLabel;
    b2_lblAnimation: TLabel;
    b2_lblAnimStatus: TLabel;
    b2_btnLoadSpinner: TDaisyFmxLoadingButton;
    b2_btnLoadRing: TDaisyFmxLoadingButton;
    b2_btnLoadDots: TDaisyFmxLoadingButton;
    b2_btnLoadBars: TDaisyFmxLoadingButton;
    b2_btnLoadBall: TDaisyFmxLoadingButton;
    b2_btnLoadRight: TDaisyFmxLoadingButton;
    b2_btnLoadReplace: TDaisyFmxLoadingButton;
    b2_btnLoadCaption: TDaisyFmxLoadingButton;
    b2_btnToggleLoading: TDaisyFmxButton;
    b2_btnAnimDots: TDaisyFmxAnimationButton;
    b2_btnAnimBars: TDaisyFmxAnimationButton;
    b2_btnAnimBall: TDaisyFmxAnimationButton;
    b2_lblLoadingCtl: TLabel;
    b2_lblLoadKinds: TLabel;
    b2_lblLoadSizes: TLabel;
    b2_lblLoadVariants: TLabel;
    b2_ldSpinner: TDaisyFmxLoading;
    b2_ldRing: TDaisyFmxLoading;
    b2_ldDots: TDaisyFmxLoading;
    b2_ldBars: TDaisyFmxLoading;
    b2_ldBall: TDaisyFmxLoading;
    b2_ldInfinity: TDaisyFmxLoading;
    b2_ldXs: TDaisyFmxLoading;
    b2_ldSm: TDaisyFmxLoading;
    b2_ldMd: TDaisyFmxLoading;
    b2_ldLg: TDaisyFmxLoading;
    b2_ldXl: TDaisyFmxLoading;
    b2_ldNeutral: TDaisyFmxLoading;
    b2_ldPrimary: TDaisyFmxLoading;
    b2_ldSecondary: TDaisyFmxLoading;
    b2_ldAccent: TDaisyFmxLoading;
    b2_ldInfo: TDaisyFmxLoading;
    b2_ldSuccess: TDaisyFmxLoading;
    b2_ldWarning: TDaisyFmxLoading;
    b2_ldError: TDaisyFmxLoading;
    tabSwap: TDaisyFmxTabSheet;
    b1_lblSwap: TLabel;
    b1_lblSwapText: TLabel;
    b1_lblSwapVolume: TLabel;
    b1_lblSwapRotate: TLabel;
    b1_lblSwapFlip: TLabel;
    b1_lblSwapInd: TLabel;
    b1_lblSwapResult: TLabel;
    b1_swText: TDaisyFmxSwap;
    b1_swVolume: TDaisyFmxSwap;
    b1_swRotate: TDaisyFmxSwap;
    b1_swFlip: TDaisyFmxSwap;
    b1_swInd: TDaisyFmxSwap;
    tabThemecontroller: TDaisyFmxTabSheet;
    b1_themeCtl: TDaisyFmxThemeController;
    lblControllerHelp: TDaisyFmxLabel;
    demoActions: TActionList;
    b2_actToggleLoading: TAction;
    b3_actInbox: TAction;
    b3_actNotify: TAction;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    DaisyFmxLoading1: TDaisyFmxLoading;
    load_XXL_02: TDaisyFmxLoading;
    load_XXL_03: TDaisyFmxLoading;
    load_XXL_01: TDaisyFmxLoading;
    load_XXL_04: TDaisyFmxLoading;
    procedure b1_SwapChange(Sender: TObject);
    procedure b2_AnimationFinished(Sender: TObject);
    procedure b2_DropdownItemClick(Sender: TObject; AItem: TDaisyItem);
    procedure b2_FabItemClick(Sender: TObject; AItem: TDaisyItem);
    procedure b2_btnToggleLoadingClick(Sender: TObject);
    procedure b3_BadgeButtonClick(Sender: TObject);
    procedure b3_InboxExecute(Sender: TObject);
    procedure b3_NotifyExecute(Sender: TObject);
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

procedure TPaletteDemoForm.b1_SwapChange(Sender: TObject);
begin
  if Sender is TDaisyFmxSwap then
    b1_lblSwapResult.Text := TDaisyFmxSwap(Sender).Name + ' is now ' +
      IfThen(TDaisyFmxSwap(Sender).Active, 'on', 'off');
end;

procedure TPaletteDemoForm.b2_AnimationFinished(Sender: TObject);
begin
  b2_lblAnimStatus.Text := 'Animation finished: ' + TDaisyFmxAnimationButton(Sender).Name;
end;

procedure TPaletteDemoForm.b2_DropdownItemClick(Sender: TObject; AItem: TDaisyItem);
begin
  b2_lblDropResult.Text := 'Selected: ' + AItem.Caption + ' (from ' + TComponent(Sender).Name + ')';
end;

procedure TPaletteDemoForm.b2_FabItemClick(Sender: TObject; AItem: TDaisyItem);
var
  LText: string;
begin
  LText := AItem.Description;
  if LText = '' then
    LText := 'item ' + IntToStr(AItem.Index + 1);
  b2_lblFabResult.Text := 'FAB action: ' + LText + ' (' + TComponent(Sender).Name + ')';
end;

procedure TPaletteDemoForm.b2_btnToggleLoadingClick(Sender: TObject);
var
  LLoad: TDaisyFmxLoadingButton;
begin
  for LLoad in [b2_btnLoadSpinner, b2_btnLoadRing, b2_btnLoadDots, b2_btnLoadBars, b2_btnLoadBall,
    b2_btnLoadRight, b2_btnLoadReplace, b2_btnLoadCaption] do
    LLoad.Loading := not LLoad.Loading;
end;

procedure TPaletteDemoForm.b3_BadgeButtonClick(Sender: TObject);
var
  LButton: TDaisyFmxBadgeButton;
begin
  LButton := Sender as TDaisyFmxBadgeButton;
  lblStatusLine.Text := Format('%s clicked (badge: %s)', [LButton.Text, LButton.BadgeText]);
end;

procedure TPaletteDemoForm.b3_InboxExecute(Sender: TObject);
begin
  lblStatusLine.Text := Format('%s clicked (badge: %s)', [b3_actInbox.Text, b3_btnInbox.BadgeText]);
end;

procedure TPaletteDemoForm.b3_NotifyExecute(Sender: TObject);
begin
  lblStatusLine.Text := Format('%s clicked (badge: %s)', [b3_actNotify.Text, b3_btnNotify.BadgeText]);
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
