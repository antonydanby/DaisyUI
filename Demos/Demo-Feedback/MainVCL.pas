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
  Daisy.VCL.RadialProgress, Daisy.Menus, Daisy.VCL.Menu, Daisy.VCL.Drawer, Daisy.VCL.MenuPopup, Vcl.ExtCtrls,
  Daisy.TextEdit, Daisy.VCL.TextArea, Daisy.VCL.MainMenu, Daisy.VCL.PopupMenu, Daisy.Calendars,
  Daisy.VCL.Calendar, Daisy.VCL.DatePicker, Daisy.VCL.Radio, System.Types;

type
  TPaletteDemoForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabAlert: TDaisyTabSheet;
    b1_lblAlerts: TLabel;
    b1_alertStatus: TDaisyAlert;
    b1_alertSuccess: TDaisyAlert;
    b1_alertWarning: TDaisyAlert;
    b1_alertError: TDaisyAlert;
    b1_alertDefault: TDaisyAlert;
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
    tabProgress: TDaisyTabSheet;
    b4_lblProgVariants: TDaisyLabel;
    b4_prgDefault: TDaisyProgress;
    b4_prgPrimary: TDaisyProgress;
    b4_prgSecondary: TDaisyProgress;
    b4_prgAccent: TDaisyProgress;
    b4_prgInfo: TDaisyProgress;
    b4_prgSuccess: TDaisyProgress;
    b4_prgWarning: TDaisyProgress;
    b4_prgError: TDaisyProgress;
    b4_lblProgSizes: TDaisyLabel;
    b4_prgXS: TDaisyProgress;
    b4_prgSM: TDaisyProgress;
    b4_prgMD: TDaisyProgress;
    b4_prgLG: TDaisyProgress;
    b4_prgXL: TDaisyProgress;
    b4_lblProgLive: TDaisyLabel;
    b4_prgIndeterminate: TDaisyProgress;
    b4_prgLive: TDaisyProgress;
    b4_btnProgAdd: TDaisyButton;
    b4_btnProgReset: TDaisyButton;
    tabRadialprogress: TDaisyTabSheet;
    b4_lblRadial: TDaisyLabel;
    b4_radDefault: TDaisyRadialProgress;
    b4_radPrimary: TDaisyRadialProgress;
    b4_radSecondary: TDaisyRadialProgress;
    b4_radAccent: TDaisyRadialProgress;
    b4_radInfo: TDaisyRadialProgress;
    b4_radSuccess: TDaisyRadialProgress;
    b4_radWarning: TDaisyRadialProgress;
    b4_radError: TDaisyRadialProgress;
    b4_lblRadialCustom: TDaisyLabel;
    b4_radFilled: TDaisyRadialProgress;
    b4_radThick: TDaisyRadialProgress;
    b4_radText: TDaisyRadialProgress;
    b4_radLive: TDaisyRadialProgress;
    btnRadialAdd: TDaisyButton;
    btnRadialReset: TDaisyButton;
    tabToast: TDaisyTabSheet;
    b2_lblToast: TLabel;
    b2_lblToastDuration: TLabel;
    b2_lblToastHorz: TLabel;
    b2_lblToastVert: TLabel;
    b2_lblToastHint: TLabel;
    b2_selToastDuration: TDaisySelect;
    b2_selToastHorz: TDaisySelect;
    b2_selToastVert: TDaisySelect;
    b2_btnToastInfo: TDaisyButton;
    b2_btnToastSuccess: TDaisyButton;
    b2_btnToastWarning: TDaisyButton;
    b2_btnToastError: TDaisyButton;
    b2_btnToastClear: TDaisyButton;
    b2_toastDemo: TDaisyToast;
    tabToolTip: TDaisyTabSheet;
    ed_lblTipPlacement: TDaisyLabel;
    ed_btnTipTop: TDaisyButton;
    ed_btnTipBottom: TDaisyButton;
    ed_btnTipLeft: TDaisyButton;
    ed_btnTipRight: TDaisyButton;
    ed_lblTipAlign: TDaisyLabel;
    ed_btnTipStart: TDaisyButton;
    ed_btnTipCenter: TDaisyButton;
    ed_btnTipEnd: TDaisyButton;
    ed_lblTipVariants: TDaisyLabel;
    ed_btnTipNeutral: TDaisyButton;
    ed_btnTipPrimary: TDaisyButton;
    ed_btnTipSecondary: TDaisyButton;
    ed_btnTipAccent: TDaisyButton;
    ed_btnTipInfo: TDaisyButton;
    ed_btnTipSuccess: TDaisyButton;
    ed_btnTipWarning: TDaisyButton;
    ed_btnTipError: TDaisyButton;
    ed_lblTipContent: TDaisyLabel;
    ed_btnTipOpen: TDaisyButton;
    ed_btnTipEmoji: TDaisyButton;
    ed_btnTipLong: TDaisyButton;
    ed_btnTipSVG: TDaisyButton;
    ed_btnTipSpinner: TDaisyButton;
    ed_btnTipPulse: TDaisyButton;
    ed_btnTipSVGOnly: TDaisyButton;
    ed_lblTipOther: TDaisyLabel;
    ed_tiTip: TDaisyTextInput;
    ed_tgTip: TDaisyToggle;
    ed_mnTipIcons: TDaisyMenu;
    ed_lblTipNote: TDaisyLabel;
    demoActions: TActionList;
    b2_actToggleLoading: TAction;
    b2_actToastClear: TAction;
    b4_actProgAdd: TAction;
    b4_actProgReset: TAction;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
    progress_XXL_02: TDaisyRadialProgress;
    load_XXL_01: TDaisyLoading;
    load_XXL_02: TDaisyLoading;
    load_XXL_03: TDaisyLoading;
    load_XXL_04: TDaisyLoading;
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

procedure TPaletteDemoForm.b2_AnimationFinished(Sender: TObject);
begin
  b2_lblAnimStatus.Caption := 'Animation finished: ' + TDaisyAnimationButton(Sender).Name;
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
  LLoad: TDaisyLoadingButton;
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
