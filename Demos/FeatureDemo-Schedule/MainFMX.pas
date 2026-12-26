unit MainFMX;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.FMX.Control, Daisy.FMX.Alert, Daisy.FMX.Badge, Daisy.FMX.Button, Daisy.FMX.Calendar, Daisy.FMX.CheckBox, Daisy.FMX.FormStyler, Daisy.FMX.Labels, Daisy.FMX.List, Daisy.FMX.PageControl, Daisy.FMX.Panel, Daisy.FMX.RadialProgress, Daisy.FMX.ScrollBox, Daisy.FMX.Select, Daisy.FMX.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyFmxPanel;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabAgenda: TDaisyFmxTabSheet;
    pnlEvent: TDaisyFmxPanel;
    lblEventTitle: TDaisyFmxLabel;
    lblEventNote: TDaisyFmxLabel;
    bdgEvent: TDaisyFmxBadge;
    calAgenda: TDaisyFmxCalendar;
    btnDay1: TDaisyFmxButton;
    btnDay2: TDaisyFmxButton;
    btnDay3: TDaisyFmxButton;
    alertAgenda: TDaisyFmxAlert;
    lblAgendaDay: TDaisyFmxLabel;
    pnlSession0: TDaisyFmxPanel;
    bdgSessionTime0: TDaisyFmxBadge;
    lblSessionTitle0: TDaisyFmxLabel;
    lblSessionSpeaker0: TDaisyFmxLabel;
    lblSessionDesc0: TDaisyFmxLabel;
    btnSave0: TDaisyFmxButton;
    pnlSession1: TDaisyFmxPanel;
    bdgSessionTime1: TDaisyFmxBadge;
    lblSessionTitle1: TDaisyFmxLabel;
    lblSessionSpeaker1: TDaisyFmxLabel;
    lblSessionDesc1: TDaisyFmxLabel;
    btnSave1: TDaisyFmxButton;
    pnlSession2: TDaisyFmxPanel;
    bdgSessionTime2: TDaisyFmxBadge;
    lblSessionTitle2: TDaisyFmxLabel;
    lblSessionSpeaker2: TDaisyFmxLabel;
    lblSessionDesc2: TDaisyFmxLabel;
    btnSave2: TDaisyFmxButton;
    tabSaved: TDaisyFmxTabSheet;
    lblSavedTitle: TDaisyFmxLabel;
    lblSavedNote: TDaisyFmxLabel;
    scrollSaved: TDaisyFmxScrollBox;
    listSaved: TDaisyFmxList;
    pnlScheduleSummary: TDaisyFmxPanel;
    lblScheduleSummary: TDaisyFmxLabel;
    radSaved: TDaisyFmxRadialProgress;
    lblSavedCount: TDaisyFmxLabel;
    btnBrowseAgenda: TDaisyFmxButton;
    lblNoSaved: TDaisyFmxLabel;
    alertSaved: TDaisyFmxAlert;
    tabSpeakers: TDaisyFmxTabSheet;
    lblSpeakers: TDaisyFmxLabel;
    pnlSpeaker0: TDaisyFmxPanel;
    pnlAvatar0: TDaisyFmxPanel;
    lblInitials0: TDaisyFmxLabel;
    lblSpeakerName0: TDaisyFmxLabel;
    bdgSpeakerRole0: TDaisyFmxBadge;
    lblSpeakerBio0: TDaisyFmxLabel;
    btnSpeaker0: TDaisyFmxButton;
    pnlSpeaker1: TDaisyFmxPanel;
    pnlAvatar1: TDaisyFmxPanel;
    lblInitials1: TDaisyFmxLabel;
    lblSpeakerName1: TDaisyFmxLabel;
    bdgSpeakerRole1: TDaisyFmxBadge;
    lblSpeakerBio1: TDaisyFmxLabel;
    btnSpeaker1: TDaisyFmxButton;
    pnlSpeaker2: TDaisyFmxPanel;
    pnlAvatar2: TDaisyFmxPanel;
    lblInitials2: TDaisyFmxLabel;
    lblSpeakerName2: TDaisyFmxLabel;
    bdgSpeakerRole2: TDaisyFmxBadge;
    lblSpeakerBio2: TDaisyFmxLabel;
    btnSpeaker2: TDaisyFmxButton;
    alertSpeakers: TDaisyFmxAlert;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BaseColourSelectChange(Sender: TObject);
    procedure ThemeSelectChange(Sender: TObject);
    procedure ThemeControllerChange(Sender: TObject);
    procedure TitleBarChange(Sender: TObject);
    procedure RTLChange(Sender: TObject);
    procedure CalendarChange(Sender: TObject);
    procedure DayClick(Sender: TObject);
    procedure SaveSessionClick(Sender: TObject);
    procedure BrowseAgendaClick(Sender: TObject);
    procedure SpeakerClick(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
    FDay: Integer;
    FSaved: array[0..8] of Boolean;
    procedure ShowDay;
    procedure UpdateSaved;
    procedure ThemeChanged(Sender: TObject);
  end;

var
  UseCaseForm: TUseCaseForm;

implementation

{$R *.fmx}

const
  SessionTimes: array[0..8] of string = (
    '09:00 - 09:45',
    '10:15 - 11:00',
    '11:30 - 12:15',
    '09:00 - 09:45',
    '10:15 - 11:00',
    '11:30 - 12:15',
    '09:00 - 09:45',
    '10:15 - 11:00',
    '11:30 - 12:15');
  SessionTitles: array[0..8] of string = (
    'Designing native experiences',
    'Data stories that make sense',
    'From prototype to production',
    'A better onboarding journey',
    'Working with design systems',
    'The accessible desktop',
    'Building useful dashboards',
    'Collaboration by design',
    'The next release');
  SessionSpeakers: array[0..8] of string = (
    'Alex Rivera / Main stage',
    'Jordan Lee / Studio A',
    'Sam Patel / Main stage',
    'Jordan Lee / Main stage',
    'Sam Patel / Studio A',
    'Alex Rivera / Main stage',
    'Sam Patel / Main stage',
    'Alex Rivera / Studio A',
    'Jordan Lee / Main stage');
  SessionDescriptions: array[0..8] of string = (
    'Practical patterns for accessible, theme-aware desktop applications.',
    'Turn charts, lists and tables into a clear product narrative.',
    'Keep your forms editable while building a polished workflow.',
    'Small details that help people feel at home in your application.',
    'Share one visual language across screens, controls and themes.',
    'Readable interfaces, keyboard access and right-to-left layouts.',
    'Bring important signals together without overwhelming people.',
    'Connect messages, schedules and the work happening around them.',
    'Make a realistic plan and leave room for what you learn.');

procedure TUseCaseForm.FormCreate(Sender: TObject);
begin
  Styler.Background := dbBase200;
  DaisyThemes.AddListener(ThemeChanged);
  Styler.ApplyTheme(dtLight);
  ThemeChanged(Self);
  FDay := 1;
  FSaved[0] := True;
  FSaved[3] := True;
  ShowDay;
end;

procedure TUseCaseForm.FormDestroy(Sender: TObject);
begin
  DaisyRemoveThemeListener(ThemeChanged);
end;

procedure TUseCaseForm.FormShow(Sender: TObject);
begin
  TitleBarChange(Sender);
end;

procedure TUseCaseForm.ThemeChanged(Sender: TObject);
begin
  FUpdatingTheme := True;
  try
    selTheme.ItemIndex := selTheme.Items.IndexOf(DaisyThemeCaption(DaisyThemes.Current));
  finally
    FUpdatingTheme := False;
  end;
end;

procedure TUseCaseForm.ThemeSelectChange(Sender: TObject);
begin
  if not FUpdatingTheme and (selTheme.ItemIndex >= 0) then
    Styler.ApplyTheme(DaisyThemeFromCaption(selTheme.Items[selTheme.ItemIndex]));
end;

procedure TUseCaseForm.ThemeControllerChange(Sender: TObject);
begin
  ThemeChanged(Sender);
end;

procedure TUseCaseForm.TitleBarChange(Sender: TObject);
begin
  Styler.ThemedTitleBar := chkTitleBar.Checked;
end;

procedure TUseCaseForm.RTLChange(Sender: TObject);
const
  Modes: array[Boolean] of TBiDiMode = (bdLeftToRight, bdRightToLeft);
begin
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

procedure TUseCaseForm.CalendarChange(Sender: TObject);
var
  Y, M, D: Word;
begin
  DecodeDate(calAgenda.SelectedDate, Y, M, D);
  if (Y = 2026) and (M = 12) and (D >= 1) and (D <= 3) then
    FDay := D
  else
    FDay := 0;
  ShowDay;
end;

procedure TUseCaseForm.DayClick(Sender: TObject);
begin
  calAgenda.SelectedDate := EncodeDate(2026, 12, (Sender as TDaisyFmxButton).Tag);
  CalendarChange(calAgenda);
end;

procedure TUseCaseForm.ShowDay;
var
  I, Index: Integer;
  Titles, Speakers, Descriptions: array[0..2] of TDaisyFmxLabel;
  Times: array[0..2] of TDaisyFmxBadge;
  Buttons: array[0..2] of TDaisyFmxButton;
begin
  pnlSession0.Visible := FDay <> 0;
  pnlSession1.Visible := FDay <> 0;
  pnlSession2.Visible := FDay <> 0;
  if FDay = 0 then
  begin
    lblAgendaDay.Text := 'No sessions on the selected date';
    alertAgenda.Text := 'This sample conference runs from 1 to 3 December 2026.';
    Exit;
  end;
  lblAgendaDay.Text := FormatDateTime('dddd, d mmmm', calAgenda.SelectedDate);
  alertAgenda.Text := 'Add sessions to your personal schedule. Bookmarks stay in memory.';
  Titles[0] := lblSessionTitle0; Titles[1] := lblSessionTitle1; Titles[2] := lblSessionTitle2;
  Speakers[0] := lblSessionSpeaker0; Speakers[1] := lblSessionSpeaker1; Speakers[2] := lblSessionSpeaker2;
  Descriptions[0] := lblSessionDesc0; Descriptions[1] := lblSessionDesc1; Descriptions[2] := lblSessionDesc2;
  Times[0] := bdgSessionTime0; Times[1] := bdgSessionTime1; Times[2] := bdgSessionTime2;
  Buttons[0] := btnSave0; Buttons[1] := btnSave1; Buttons[2] := btnSave2;
  for I := 0 to 2 do
  begin
    Index := (FDay - 1) * 3 + I;
    Titles[I].Text := SessionTitles[Index];
    Speakers[I].Text := SessionSpeakers[Index];
    Descriptions[I].Text := SessionDescriptions[Index];
    Times[I].Text := SessionTimes[Index];
    if FSaved[Index] then
      Buttons[I].Text := 'Remove session'
    else
      Buttons[I].Text := 'Add to schedule';
  end;
end;

procedure TUseCaseForm.SaveSessionClick(Sender: TObject);
var
  Index: Integer;
begin
  if FDay = 0 then
  begin
    alertAgenda.Text := 'Choose an event date before saving a session.';
    Exit;
  end;
  Index := (FDay - 1) * 3 + (Sender as TDaisyFmxButton).Tag;
  FSaved[Index] := not FSaved[Index];
  UpdateSaved;
  ShowDay;
end;

procedure TUseCaseForm.UpdateSaved;
var
  I, Count: Integer;
  Item: TDaisyListItem;
begin
  listSaved.Items.BeginUpdate;
  try
    listSaved.Items.Clear;
    Count := 0;
    for I := 0 to High(FSaved) do
      if FSaved[I] then
      begin
        Inc(Count);
        Item := listSaved.Items.Add;
        Item.Title := SessionTitles[I];
        Item.Subtitle := IntToStr(I div 3 + 1) + ' Dec / ' + SessionTimes[I];
        Item.Description := SessionSpeakers[I];
      end;
  finally
    listSaved.Items.EndUpdate;
  end;
  scrollSaved.UpdateScrollBars;
  radSaved.Value := Count;
  radSaved.DisplayText := IntToStr(Count) + ' / 9';
  lblSavedCount.Text := IntToStr(Count) + ' sessions saved';
  lblNoSaved.Visible := Count = 0;
end;

procedure TUseCaseForm.BrowseAgendaClick(Sender: TObject);
begin
  pcMain.ActivePage := tabAgenda;
end;

procedure TUseCaseForm.SpeakerClick(Sender: TObject);
begin
  calAgenda.SelectedDate := EncodeDate(2026, 12, (Sender as TDaisyFmxButton).Tag + 1);
  CalendarChange(calAgenda);
  pcMain.ActivePage := tabAgenda;
end;

procedure TUseCaseForm.BaseColourSelectChange(Sender: TObject);
begin
  case BaseColourSelect.ItemIndex of
    0: Styler.Background := dbBase100;
    1: Styler.Background := dbBase200;
    2: Styler.Background := dbBase300;
  end;
end;

end.
