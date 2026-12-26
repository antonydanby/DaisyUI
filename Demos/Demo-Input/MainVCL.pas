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
  Daisy.VCL.Labels, Daisy.VCL.SVGImage, Daisy.VCL.Status, Daisy.VCL.Table, Daisy.VCL.AnimatedSVG,
  Vcl.ExtCtrls, Daisy.Menus, Daisy.TextEdit, Daisy.VCL.TextArea, Daisy.VCL.MenuPopup, Daisy.VCL.Menu,
  Daisy.VCL.MainMenu, Daisy.VCL.PopupMenu, Daisy.Calendars, Daisy.VCL.Calendar, Daisy.VCL.DatePicker,
  Daisy.VCL.Radio, System.Types;

type
  TPaletteDemoForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabCalendar: TDaisyTabSheet;
    ed_lblCalSingle: TDaisyLabel;
    ed_calSingle: TDaisyCalendar;
    ed_lblCalRange: TDaisyLabel;
    ed_calRange: TDaisyCalendar;
    ed_lblCalOptions: TDaisyLabel;
    ed_calOptions: TDaisyCalendar;
    ed_lblFirstDay: TDaisyLabel;
    ed_selFirstDay: TDaisySelect;
    ed_chkOutsideDays: TDaisyCheckBox;
    ed_btnCalToday: TDaisyButton;
    tabCheckbox: TDaisyTabSheet;
    checkExample0: TDaisyCheckBox;
    checkExample1: TDaisyCheckBox;
    checkExample2: TDaisyCheckBox;
    checkExample3: TDaisyCheckBox;
    tabDatepicker: TDaisyTabSheet;
    ed_lblCalPicker: TDaisyLabel;
    ed_dpCalendar: TDaisyDatePicker;
    ed_lblPlacement: TDaisyLabel;
    ed_selPlacement: TDaisySelect;
    tabFieldset: TDaisyTabSheet;
    b1_lblFieldSet: TLabel;
    b1_fsBasic: TDaisyFieldSet;
    b1_edtFsTitle: TDaisyTextInput;
    b1_fsLogin: TDaisyFieldSet;
    b1_edtFsEmail: TDaisyTextInput;
    b1_edtFsPassword: TDaisyTextInput;
    b1_btnFsLogin: TDaisyButton;
    b1_fsSoft: TDaisyFieldSet;
    b1_chkFsNews: TDaisyCheckBox;
    b1_chkFsTips: TDaisyCheckBox;
    b1_fsOutline: TDaisyFieldSet;
    tabRadio: TDaisyTabSheet;
    ed_lblRadioBasic: TDaisyLabel;
    ed_rbOptionA: TDaisyRadio;
    ed_rbOptionB: TDaisyRadio;
    ed_rbOptionC: TDaisyRadio;
    ed_rbDisabled: TDaisyRadio;
    ed_rbDisabledOn: TDaisyRadio;
    ed_lblRadioSizes: TDaisyLabel;
    ed_rbXs: TDaisyRadio;
    ed_rbSm: TDaisyRadio;
    ed_rbMd: TDaisyRadio;
    ed_rbLg: TDaisyRadio;
    ed_rbXl: TDaisyRadio;
    ed_lblRadioVariants: TDaisyLabel;
    ed_rbNeutral: TDaisyRadio;
    ed_rbPrimary: TDaisyRadio;
    ed_rbSecondary: TDaisyRadio;
    ed_rbAccent: TDaisyRadio;
    ed_rbInfo: TDaisyRadio;
    ed_rbSuccess: TDaisyRadio;
    ed_rbWarning: TDaisyRadio;
    ed_rbError: TDaisyRadio;
    ed_lblRadioPlan: TDaisyLabel;
    ed_rbFree: TDaisyRadio;
    ed_rbPro: TDaisyRadio;
    ed_rbTeam: TDaisyRadio;
    tabRange: TDaisyTabSheet;
    b2_lblRange: TLabel;
    b2_lblRangeValue: TLabel;
    b2_rngDefault: TDaisyRange;
    b2_rngPrimary: TDaisyRange;
    b2_rngSecondary: TDaisyRange;
    b2_rngAccent: TDaisyRange;
    b2_rngInfo: TDaisyRange;
    b2_rngSuccess: TDaisyRange;
    b2_rngWarning: TDaisyRange;
    b2_rngError: TDaisyRange;
    b2_rngXS: TDaisyRange;
    b2_rngSM: TDaisyRange;
    b2_rngMD: TDaisyRange;
    b2_rngLG: TDaisyRange;
    b2_rngXL: TDaisyRange;
    b2_rngSteps: TDaisyRange;
    b2_rngNoFill: TDaisyRange;
    b2_rngVertical: TDaisyRange;
    b2_rngVerticalSteps: TDaisyRange;
    tabRating: TDaisyTabSheet;
    b2_lblRating: TLabel;
    b2_lblRatingValue: TLabel;
    b2_ratDefault: TDaisyRating;
    b2_ratHalf: TDaisyRating;
    b2_ratHeart: TDaisyRating;
    b2_ratReadOnly: TDaisyRating;
    b2_ratMulti: TDaisyRating;
    b2_ratClear: TDaisyRating;
    b2_ratXS: TDaisyRating;
    b2_ratSM: TDaisyRating;
    b2_ratMD: TDaisyRating;
    b2_ratLG: TDaisyRating;
    b2_ratXL: TDaisyRating;
    b2_ratThree: TDaisyRating;
    b2_ratTen: TDaisyRating;
    tabSelect: TDaisyTabSheet;
    b5_selBasic: TDaisySelect;
    b5_selGhost: TDaisySelect;
    b5_selLegend: TDaisySelect;
    b5_selBefore: TDaisySelect;
    b5_selAfter: TDaisySelect;
    b5_selFloating: TDaisySelect;
    b5_selXs: TDaisySelect;
    b5_selSm: TDaisySelect;
    b5_selMd: TDaisySelect;
    b5_selLg: TDaisySelect;
    b5_selXl: TDaisySelect;
    b5_selPrimary: TDaisySelect;
    b5_selSecondary: TDaisySelect;
    b5_selAccent: TDaisySelect;
    b5_selInfo: TDaisySelect;
    b5_selSuccess: TDaisySelect;
    b5_selWarning: TDaisySelect;
    b5_selError: TDaisySelect;
    b5_selDisabled: TDaisySelect;
    b5_selEmoji: TDaisySelect;
    b5_selSvg: TDaisySelect;
    b5_selSoft: TDaisySelect;
    b5_selDash: TDaisySelect;
    selEmojiOnly: TDaisySelect;
    selSVGOnly: TDaisySelect;
    selSVGCaption: TDaisySelect;
    lblImageSelectHelp: TDaisyLabel;
    tabTextarea: TDaisyTabSheet;
    ed_taBasic: TDaisyTextArea;
    ed_taLong: TDaisyTextArea;
    ed_taGhost: TDaisyTextArea;
    tabTextinput: TDaisyTabSheet;
    ed_tiBasic: TDaisyTextInput;
    ed_tiGhost: TDaisyTextInput;
    ed_tiPrimary: TDaisyTextInput;
    ed_tiDisabled: TDaisyTextInput;
    ed_tiSearch: TDaisyTextInput;
    ed_tiEmoji: TDaisyTextInput;
    ed_tiPassword: TDaisyTextInput;
    ed_tiEmail: TDaisyTextInput;
    ed_tiXs: TDaisyTextInput;
    ed_tiSm: TDaisyTextInput;
    ed_tiMd: TDaisyTextInput;
    ed_tiLg: TDaisyTextInput;
    ed_tiXl: TDaisyTextInput;
    ed_tiLegend: TDaisyTextInput;
    ed_tiFloating: TDaisyTextInput;
    ed_tiBefore: TDaisyTextInput;
    ed_tiAfter: TDaisyTextInput;
    ed_tiSuccess: TDaisyTextInput;
    ed_tiWarning: TDaisyTextInput;
    ed_tiError: TDaisyTextInput;
    ed_tiSoft: TDaisyTextInput;
    tabToggle: TDaisyTabSheet;
    ed_tgBasic: TDaisyToggle;
    ed_tgChecked: TDaisyToggle;
    ed_tgDisabled: TDaisyToggle;
    ed_tgDisabledOn: TDaisyToggle;
    ed_tgIcons: TDaisyToggle;
    ed_tgXs: TDaisyToggle;
    ed_tgSm: TDaisyToggle;
    ed_tgMd: TDaisyToggle;
    ed_tgLg: TDaisyToggle;
    ed_tgXl: TDaisyToggle;
    ed_tgNeutral: TDaisyToggle;
    ed_tgPrimary: TDaisyToggle;
    ed_tgSecondary: TDaisyToggle;
    ed_tgAccent: TDaisyToggle;
    ed_tgInfo: TDaisyToggle;
    ed_tgSuccess: TDaisyToggle;
    ed_tgWarning: TDaisyToggle;
    ed_tgError: TDaisyToggle;
    demoActions: TActionList;
    ed_actPrimaryToggle: TAction;
    ed_actSuccessToggle: TAction;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
    procedure ed_CalendarChange(Sender: TObject);
    procedure ed_CalendarOptionChange(Sender: TObject);
    procedure ed_CalendarTodayClick(Sender: TObject);
    procedure ed_DatePickerChange(Sender: TObject);
    procedure ed_DatePlacementChange(Sender: TObject);
    procedure ed_RadioChange(Sender: TObject);
    procedure ed_ToggleActionExecute(Sender: TObject);
    procedure b2_RangeChange(Sender: TObject);
    procedure b2_RatingChange(Sender: TObject);
    procedure ImageSelectChange(Sender: TObject);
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

procedure TPaletteDemoForm.ImageSelectChange(Sender: TObject);
var
  LSelect: TDaisySelect;
begin
  LSelect := TDaisySelect(Sender);
  lblStatusLine.Caption := Format('%s: item %d selected', [LSelect.Legend, LSelect.ItemIndex + 1]);
end;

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

procedure TPaletteDemoForm.ed_CalendarChange(Sender: TObject);
var
  LCalendar: TDaisyCalendar;
begin
  LCalendar := Sender as TDaisyCalendar;
  if LCalendar.SelectionMode = csRange then
    lblStatusLine.Caption := Format('%s: %s to %s', [LCalendar.Name,
      DateToStr(LCalendar.RangeStart), DateToStr(LCalendar.RangeEnd)])
  else
    lblStatusLine.Caption := Format('%s: %s', [LCalendar.Name, DateToStr(LCalendar.SelectedDate)]);
end;

procedure TPaletteDemoForm.ed_CalendarOptionChange(Sender: TObject);
begin
  ed_calOptions.FirstDayOfWeek := TDaisyWeekDay(ed_selFirstDay.ItemIndex);
  ed_calOptions.ShowOutsideDays := ed_chkOutsideDays.Checked;
end;

procedure TPaletteDemoForm.ed_CalendarTodayClick(Sender: TObject);
begin
  ed_calOptions.GoToday;
end;

procedure TPaletteDemoForm.ed_DatePickerChange(Sender: TObject);
begin
  if ed_dpCalendar.Date = 0 then
    lblStatusLine.Caption := 'dpCalendar: no date'
  else
    lblStatusLine.Caption := 'dpCalendar: ' + DateToStr(ed_dpCalendar.Date);
end;

procedure TPaletteDemoForm.ed_DatePlacementChange(Sender: TObject);
begin
  ed_dpCalendar.PopupPlacement := TDaisyPopupPlacement(ed_selPlacement.ItemIndex);
end;

procedure TPaletteDemoForm.ed_RadioChange(Sender: TObject);
var
  LRadio: TDaisyRadio;
begin
  LRadio := Sender as TDaisyRadio;
  if LRadio.Checked then
    lblStatusLine.Caption := Format('%s: "%s" selected', [LRadio.Name, LRadio.Caption]);
end;

procedure TPaletteDemoForm.ed_ToggleActionExecute(Sender: TObject);
begin
  lblStatusLine.Caption := Format('%s: %s', [(Sender as TAction).Name,
    BoolToStr((Sender as TAction).Checked, True)]);
end;

procedure TPaletteDemoForm.b2_RangeChange(Sender: TObject);
begin
  b2_lblRangeValue.Caption := 'Value: ' + FloatToStr(b2_rngDefault.Value);
end;

procedure TPaletteDemoForm.b2_RatingChange(Sender: TObject);
begin
  b2_lblRatingValue.Caption := 'Rating: ' + FloatToStr(b2_ratDefault.Value) + ' / ' +
    IntToStr(b2_ratDefault.Count);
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
