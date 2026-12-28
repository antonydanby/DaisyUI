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
  Daisy.FMX.Drawer, Daisy.TextEdit, Daisy.FMX.TextArea, Daisy.FMX.MenuPopup, Daisy.FMX.MainMenu,
  Daisy.FMX.PopupMenu, Daisy.Calendars, Daisy.FMX.Calendar, Daisy.FMX.DatePicker, Daisy.FMX.Radio;

type
  TPaletteDemoForm = class(TForm)
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabAlert: TDaisyFmxTabSheet;
    b1_lblAlerts: TLabel;
    b1_alertStatus: TDaisyFmxAlert;
    b1_alertSuccess: TDaisyFmxAlert;
    b1_alertWarning: TDaisyFmxAlert;
    b1_alertError: TDaisyFmxAlert;
    b1_alertDefault: TDaisyFmxAlert;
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
    tabProgress: TDaisyFmxTabSheet;
    b4_lblProgVariants: TDaisyFmxLabel;
    b4_prgDefault: TDaisyFmxProgress;
    b4_prgPrimary: TDaisyFmxProgress;
    b4_prgSecondary: TDaisyFmxProgress;
    b4_prgAccent: TDaisyFmxProgress;
    b4_prgInfo: TDaisyFmxProgress;
    b4_prgSuccess: TDaisyFmxProgress;
    b4_prgWarning: TDaisyFmxProgress;
    b4_prgError: TDaisyFmxProgress;
    b4_lblProgSizes: TDaisyFmxLabel;
    b4_prgXS: TDaisyFmxProgress;
    b4_prgSM: TDaisyFmxProgress;
    b4_prgMD: TDaisyFmxProgress;
    b4_prgLG: TDaisyFmxProgress;
    b4_prgXL: TDaisyFmxProgress;
    b4_lblProgLive: TDaisyFmxLabel;
    b4_prgIndeterminate: TDaisyFmxProgress;
    b4_prgLive: TDaisyFmxProgress;
    b4_btnProgAdd: TDaisyFmxButton;
    b4_btnProgReset: TDaisyFmxButton;
    tabRadialprogress: TDaisyFmxTabSheet;
    b4_lblRadial: TDaisyFmxLabel;
    b4_radDefault: TDaisyFmxRadialProgress;
    b4_radPrimary: TDaisyFmxRadialProgress;
    b4_radSecondary: TDaisyFmxRadialProgress;
    b4_radAccent: TDaisyFmxRadialProgress;
    b4_radInfo: TDaisyFmxRadialProgress;
    b4_radSuccess: TDaisyFmxRadialProgress;
    b4_radWarning: TDaisyFmxRadialProgress;
    b4_radError: TDaisyFmxRadialProgress;
    b4_lblRadialCustom: TDaisyFmxLabel;
    b4_radFilled: TDaisyFmxRadialProgress;
    b4_radThick: TDaisyFmxRadialProgress;
    b4_radText: TDaisyFmxRadialProgress;
    btnRadialAdd: TDaisyFmxButton;
    btnRadialReset: TDaisyFmxButton;
    tabToast: TDaisyFmxTabSheet;
    b2_lblToast: TLabel;
    b2_lblToastDuration: TLabel;
    b2_lblToastHorz: TLabel;
    b2_lblToastVert: TLabel;
    b2_lblToastHint: TLabel;
    b2_selToastDuration: TDaisyFmxSelect;
    b2_selToastHorz: TDaisyFmxSelect;
    b2_selToastVert: TDaisyFmxSelect;
    b2_btnToastInfo: TDaisyFmxButton;
    b2_btnToastSuccess: TDaisyFmxButton;
    b2_btnToastWarning: TDaisyFmxButton;
    b2_btnToastError: TDaisyFmxButton;
    b2_btnToastClear: TDaisyFmxButton;
    b2_toastDemo: TDaisyFmxToast;
    tabToolTip: TDaisyFmxTabSheet;
    ed_lblTipPlacement: TDaisyFmxLabel;
    ed_btnTipTop: TDaisyFmxButton;
    ed_btnTipBottom: TDaisyFmxButton;
    ed_btnTipLeft: TDaisyFmxButton;
    ed_btnTipRight: TDaisyFmxButton;
    ed_lblTipAlign: TDaisyFmxLabel;
    ed_btnTipStart: TDaisyFmxButton;
    ed_btnTipCenter: TDaisyFmxButton;
    ed_btnTipEnd: TDaisyFmxButton;
    ed_lblTipVariants: TDaisyFmxLabel;
    ed_btnTipNeutral: TDaisyFmxButton;
    ed_btnTipPrimary: TDaisyFmxButton;
    ed_btnTipSecondary: TDaisyFmxButton;
    ed_btnTipAccent: TDaisyFmxButton;
    ed_btnTipInfo: TDaisyFmxButton;
    ed_btnTipSuccess: TDaisyFmxButton;
    ed_btnTipWarning: TDaisyFmxButton;
    ed_btnTipError: TDaisyFmxButton;
    ed_lblTipContent: TDaisyFmxLabel;
    ed_btnTipOpen: TDaisyFmxButton;
    ed_btnTipEmoji: TDaisyFmxButton;
    ed_btnTipLong: TDaisyFmxButton;
    ed_btnTipSVG: TDaisyFmxButton;
    ed_btnTipSpinner: TDaisyFmxButton;
    ed_btnTipPulse: TDaisyFmxButton;
    ed_btnTipSVGOnly: TDaisyFmxButton;
    ed_lblTipOther: TDaisyFmxLabel;
    ed_tiTip: TDaisyFmxTextInput;
    ed_tgTip: TDaisyFmxToggle;
    ed_mnTipIcons: TDaisyFmxMenu;
    ed_lblTipNote: TDaisyFmxLabel;
    demoActions: TActionList;
    b2_actToggleLoading: TAction;
    b2_actToastClear: TAction;
    b4_actProgAdd: TAction;
    b4_actProgReset: TAction;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    b4_radLive: TDaisyFmxRadialProgress;
    progress_XXL_02: TDaisyFmxRadialProgress;
    load_XXL_01: TDaisyFmxLoading;
    load_XXL_02: TDaisyFmxLoading;
    load_XXL_03: TDaisyFmxLoading;
    load_XXL_04: TDaisyFmxLoading;
    procedure b2_AnimationFinished(Sender: TObject);
    procedure b2_ToastClearClick(Sender: TObject);
    procedure b2_ToastDurationChange(Sender: TObject);
    procedure b2_ToastPlacementChange(Sender: TObject);
    procedure b2_ToastPostClick(Sender: TObject);
    procedure b2_btnToggleLoadingClick(Sender: TObject);
    procedure b4_ProgressAddClick(Sender: TObject);
    procedure b4_ProgressResetClick(Sender: TObject);
    procedure b4_actProgResetUpdate(Sender: TObject);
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

procedure TPaletteDemoForm.b2_AnimationFinished(Sender: TObject);
begin
  b2_lblAnimStatus.Text := 'Animation finished: ' + TDaisyFmxAnimationButton(Sender).Name;
end;

procedure TPaletteDemoForm.b2_ToastClearClick(Sender: TObject);
begin
  b2_toastDemo.Clear;
end;

procedure TPaletteDemoForm.b2_ToastDurationChange(Sender: TObject);
begin
  b2_toastDemo.Duration := TDaisyToastDuration(b2_selToastDuration.ItemIndex);
end;

procedure TPaletteDemoForm.b2_ToastPlacementChange(Sender: TObject);
begin
  b2_toastDemo.HorizontalPlacement := TDaisyToastHPlacement(b2_selToastHorz.ItemIndex);
  b2_toastDemo.VerticalPlacement := TDaisyToastVPlacement(b2_selToastVert.ItemIndex);
end;

procedure TPaletteDemoForm.b2_ToastPostClick(Sender: TObject);
const
  CNames: array[0..3] of string = ('Information', 'Success', 'Warning', 'Error');
var
  LIndex: Integer;
begin
  LIndex := (Sender as TComponent).Tag;
  b2_toastDemo.Post(CNames[LIndex] + ' message at ' + FormatDateTime('hh:nn:ss', Now),
    TDaisyVariant(Ord(dvInfo) + LIndex));
end;

procedure TPaletteDemoForm.b2_btnToggleLoadingClick(Sender: TObject);
var
  LLoad: TDaisyFmxLoadingButton;
begin
  for LLoad in [b2_btnLoadSpinner, b2_btnLoadRing, b2_btnLoadDots, b2_btnLoadBars, b2_btnLoadBall,
    b2_btnLoadRight, b2_btnLoadReplace, b2_btnLoadCaption] do
    LLoad.Loading := not LLoad.Loading;
end;

procedure TPaletteDemoForm.b4_ProgressAddClick(Sender: TObject);
begin
  if b4_prgLive.Value >= b4_prgLive.Max then
    b4_prgLive.Value := b4_prgLive.Min
  else
    b4_prgLive.Value := b4_prgLive.Value + 10;
  b4_radLive.Value := b4_prgLive.Value;
end;

procedure TPaletteDemoForm.b4_ProgressResetClick(Sender: TObject);
begin
  b4_prgLive.Value := b4_prgLive.Min;
  b4_radLive.Value := b4_prgLive.Min;
end;

procedure TPaletteDemoForm.b4_actProgResetUpdate(Sender: TObject);
begin
  b4_actProgReset.Enabled := b4_prgLive.Value > b4_prgLive.Min;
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
