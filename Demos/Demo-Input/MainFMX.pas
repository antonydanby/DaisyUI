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
  Daisy.FMX.Loading, Daisy.Widgets, Daisy.Tables, Daisy.FMX.Labels, Daisy.FMX.SVGImage, Daisy.FMX.Status,
  Daisy.FMX.Table, Daisy.FMX.AnimatedSVG, Daisy.Menus, Daisy.TextEdit, Daisy.FMX.TextArea,
  Daisy.FMX.MenuPopup, Daisy.FMX.Menu, Daisy.FMX.MainMenu, Daisy.FMX.PopupMenu, Daisy.Calendars,
  Daisy.FMX.Calendar, Daisy.FMX.DatePicker, Daisy.FMX.Radio;

type
  TPaletteDemoForm = class(TForm)
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabCalendar: TDaisyFmxTabSheet;
    ed_lblCalSingle: TDaisyFmxLabel;
    ed_calSingle: TDaisyFmxCalendar;
    ed_lblCalRange: TDaisyFmxLabel;
    ed_calRange: TDaisyFmxCalendar;
    ed_lblCalOptions: TDaisyFmxLabel;
    ed_calOptions: TDaisyFmxCalendar;
    ed_lblFirstDay: TDaisyFmxLabel;
    ed_selFirstDay: TDaisyFmxSelect;
    ed_chkOutsideDays: TDaisyFmxCheckBox;
    ed_btnCalToday: TDaisyFmxButton;
    tabCheckbox: TDaisyFmxTabSheet;
    checkExample0: TDaisyFmxCheckBox;
    checkExample1: TDaisyFmxCheckBox;
    checkExample2: TDaisyFmxCheckBox;
    checkExample3: TDaisyFmxCheckBox;
    tabDatepicker: TDaisyFmxTabSheet;
    ed_lblCalPicker: TDaisyFmxLabel;
    ed_dpCalendar: TDaisyFmxDatePicker;
    ed_lblPlacement: TDaisyFmxLabel;
    ed_selPlacement: TDaisyFmxSelect;
    tabFieldset: TDaisyFmxTabSheet;
    b1_lblFieldSet: TLabel;
    b1_fsBasic: TDaisyFmxFieldSet;
    b1_edtFsTitle: TDaisyFmxTextInput;
    b1_fsLogin: TDaisyFmxFieldSet;
    b1_edtFsEmail: TDaisyFmxTextInput;
    b1_edtFsPassword: TDaisyFmxTextInput;
    b1_btnFsLogin: TDaisyFmxButton;
    b1_fsSoft: TDaisyFmxFieldSet;
    b1_chkFsNews: TDaisyFmxCheckBox;
    b1_chkFsTips: TDaisyFmxCheckBox;
    b1_fsOutline: TDaisyFmxFieldSet;
    tabRadio: TDaisyFmxTabSheet;
    ed_lblRadioBasic: TDaisyFmxLabel;
    ed_rbOptionA: TDaisyFmxRadio;
    ed_rbOptionB: TDaisyFmxRadio;
    ed_rbOptionC: TDaisyFmxRadio;
    ed_rbDisabled: TDaisyFmxRadio;
    ed_rbDisabledOn: TDaisyFmxRadio;
    ed_lblRadioSizes: TDaisyFmxLabel;
    ed_rbXs: TDaisyFmxRadio;
    ed_rbSm: TDaisyFmxRadio;
    ed_rbMd: TDaisyFmxRadio;
    ed_rbLg: TDaisyFmxRadio;
    ed_rbXl: TDaisyFmxRadio;
    ed_lblRadioVariants: TDaisyFmxLabel;
    ed_rbNeutral: TDaisyFmxRadio;
    ed_rbPrimary: TDaisyFmxRadio;
    ed_rbSecondary: TDaisyFmxRadio;
    ed_rbAccent: TDaisyFmxRadio;
    ed_rbInfo: TDaisyFmxRadio;
    ed_rbSuccess: TDaisyFmxRadio;
    ed_rbWarning: TDaisyFmxRadio;
    ed_rbError: TDaisyFmxRadio;
    ed_lblRadioPlan: TDaisyFmxLabel;
    ed_rbFree: TDaisyFmxRadio;
    ed_rbPro: TDaisyFmxRadio;
    ed_rbTeam: TDaisyFmxRadio;
    tabRange: TDaisyFmxTabSheet;
    b2_lblRange: TLabel;
    b2_lblRangeValue: TLabel;
    b2_rngDefault: TDaisyFmxRange;
    b2_rngPrimary: TDaisyFmxRange;
    b2_rngSecondary: TDaisyFmxRange;
    b2_rngAccent: TDaisyFmxRange;
    b2_rngInfo: TDaisyFmxRange;
    b2_rngSuccess: TDaisyFmxRange;
    b2_rngWarning: TDaisyFmxRange;
    b2_rngError: TDaisyFmxRange;
    b2_rngXS: TDaisyFmxRange;
    b2_rngSM: TDaisyFmxRange;
    b2_rngMD: TDaisyFmxRange;
    b2_rngLG: TDaisyFmxRange;
    b2_rngXL: TDaisyFmxRange;
    b2_rngSteps: TDaisyFmxRange;
    b2_rngNoFill: TDaisyFmxRange;
    b2_rngVertical: TDaisyFmxRange;
    b2_rngVerticalSteps: TDaisyFmxRange;
    tabRating: TDaisyFmxTabSheet;
    b2_lblRating: TLabel;
    b2_lblRatingValue: TLabel;
    b2_ratDefault: TDaisyFmxRating;
    b2_ratHalf: TDaisyFmxRating;
    b2_ratHeart: TDaisyFmxRating;
    b2_ratReadOnly: TDaisyFmxRating;
    b2_ratMulti: TDaisyFmxRating;
    b2_ratClear: TDaisyFmxRating;
    b2_ratXS: TDaisyFmxRating;
    b2_ratSM: TDaisyFmxRating;
    b2_ratMD: TDaisyFmxRating;
    b2_ratLG: TDaisyFmxRating;
    b2_ratXL: TDaisyFmxRating;
    b2_ratThree: TDaisyFmxRating;
    b2_ratTen: TDaisyFmxRating;
    tabSelect: TDaisyFmxTabSheet;
    b5_selBasic: TDaisyFmxSelect;
    b5_selGhost: TDaisyFmxSelect;
    b5_selLegend: TDaisyFmxSelect;
    b5_selBefore: TDaisyFmxSelect;
    b5_selAfter: TDaisyFmxSelect;
    b5_selFloating: TDaisyFmxSelect;
    b5_selXs: TDaisyFmxSelect;
    b5_selSm: TDaisyFmxSelect;
    b5_selMd: TDaisyFmxSelect;
    b5_selLg: TDaisyFmxSelect;
    b5_selXl: TDaisyFmxSelect;
    b5_selPrimary: TDaisyFmxSelect;
    b5_selSecondary: TDaisyFmxSelect;
    b5_selAccent: TDaisyFmxSelect;
    b5_selInfo: TDaisyFmxSelect;
    b5_selSuccess: TDaisyFmxSelect;
    b5_selWarning: TDaisyFmxSelect;
    b5_selError: TDaisyFmxSelect;
    b5_selDisabled: TDaisyFmxSelect;
    b5_selEmoji: TDaisyFmxSelect;
    b5_selSvg: TDaisyFmxSelect;
    b5_selSoft: TDaisyFmxSelect;
    b5_selDash: TDaisyFmxSelect;
    selEmojiOnly: TDaisyFmxSelect;
    selSVGOnly: TDaisyFmxSelect;
    selSVGCaption: TDaisyFmxSelect;
    lblImageSelectHelp: TDaisyFmxLabel;
    tabTextarea: TDaisyFmxTabSheet;
    ed_taBasic: TDaisyFmxTextArea;
    ed_taLong: TDaisyFmxTextArea;
    ed_taGhost: TDaisyFmxTextArea;
    tabTextinput: TDaisyFmxTabSheet;
    ed_tiBasic: TDaisyFmxTextInput;
    ed_tiGhost: TDaisyFmxTextInput;
    ed_tiPrimary: TDaisyFmxTextInput;
    ed_tiDisabled: TDaisyFmxTextInput;
    ed_tiSearch: TDaisyFmxTextInput;
    ed_tiEmoji: TDaisyFmxTextInput;
    ed_tiPassword: TDaisyFmxTextInput;
    ed_tiEmail: TDaisyFmxTextInput;
    ed_tiXs: TDaisyFmxTextInput;
    ed_tiSm: TDaisyFmxTextInput;
    ed_tiMd: TDaisyFmxTextInput;
    ed_tiLg: TDaisyFmxTextInput;
    ed_tiXl: TDaisyFmxTextInput;
    ed_tiLegend: TDaisyFmxTextInput;
    ed_tiFloating: TDaisyFmxTextInput;
    ed_tiBefore: TDaisyFmxTextInput;
    ed_tiAfter: TDaisyFmxTextInput;
    ed_tiSuccess: TDaisyFmxTextInput;
    ed_tiWarning: TDaisyFmxTextInput;
    ed_tiError: TDaisyFmxTextInput;
    ed_tiSoft: TDaisyFmxTextInput;
    tabToggle: TDaisyFmxTabSheet;
    ed_tgBasic: TDaisyFmxToggle;
    ed_tgChecked: TDaisyFmxToggle;
    ed_tgDisabled: TDaisyFmxToggle;
    ed_tgDisabledOn: TDaisyFmxToggle;
    ed_tgIcons: TDaisyFmxToggle;
    ed_tgXs: TDaisyFmxToggle;
    ed_tgSm: TDaisyFmxToggle;
    ed_tgMd: TDaisyFmxToggle;
    ed_tgLg: TDaisyFmxToggle;
    ed_tgXl: TDaisyFmxToggle;
    ed_tgNeutral: TDaisyFmxToggle;
    ed_tgPrimary: TDaisyFmxToggle;
    ed_tgSecondary: TDaisyFmxToggle;
    ed_tgAccent: TDaisyFmxToggle;
    ed_tgInfo: TDaisyFmxToggle;
    ed_tgSuccess: TDaisyFmxToggle;
    ed_tgWarning: TDaisyFmxToggle;
    ed_tgError: TDaisyFmxToggle;
    demoActions: TActionList;
    ed_actPrimaryToggle: TAction;
    ed_actSuccessToggle: TAction;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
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

{$R *.fmx}

procedure TPaletteDemoForm.ImageSelectChange(Sender: TObject);
var
  LSelect: TDaisyFmxSelect;
begin
  LSelect := TDaisyFmxSelect(Sender);
  lblStatusLine.Text := Format('%s: item %d selected', [LSelect.Legend, LSelect.ItemIndex + 1]);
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
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

procedure TPaletteDemoForm.ed_CalendarChange(Sender: TObject);
var
  LCalendar: TDaisyFmxCalendar;
begin
  LCalendar := Sender as TDaisyFmxCalendar;
  if LCalendar.SelectionMode = csRange then
    lblStatusLine.Text := Format('%s: %s to %s', [LCalendar.Name,
      DateToStr(LCalendar.RangeStart), DateToStr(LCalendar.RangeEnd)])
  else
    lblStatusLine.Text := Format('%s: %s', [LCalendar.Name, DateToStr(LCalendar.SelectedDate)]);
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
    lblStatusLine.Text := 'dpCalendar: no date'
  else
    lblStatusLine.Text := 'dpCalendar: ' + DateToStr(ed_dpCalendar.Date);
end;

procedure TPaletteDemoForm.ed_DatePlacementChange(Sender: TObject);
begin
  ed_dpCalendar.PopupPlacement := TDaisyPopupPlacement(ed_selPlacement.ItemIndex);
end;

procedure TPaletteDemoForm.ed_RadioChange(Sender: TObject);
var
  LRadio: TDaisyFmxRadio;
begin
  LRadio := Sender as TDaisyFmxRadio;
  if LRadio.Checked then
    lblStatusLine.Text := Format('%s: "%s" selected', [LRadio.Name, LRadio.Text]);
end;

procedure TPaletteDemoForm.ed_ToggleActionExecute(Sender: TObject);
begin
  lblStatusLine.Text := Format('%s: %s', [(Sender as TAction).Name,
    BoolToStr((Sender as TAction).Checked, True)]);
end;

procedure TPaletteDemoForm.b2_RangeChange(Sender: TObject);
begin
  b2_lblRangeValue.Text := 'Value: ' + FloatToStr(b2_rngDefault.Value);
end;

procedure TPaletteDemoForm.b2_RatingChange(Sender: TObject);
begin
  b2_lblRatingValue.Text := 'Rating: ' + FloatToStr(b2_ratDefault.Value) + ' / ' +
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
