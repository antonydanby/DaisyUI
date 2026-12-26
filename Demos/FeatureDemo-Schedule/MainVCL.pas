unit MainVCL;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.Theme, Daisy.Widgets, Daisy.Menus, Daisy.Tables,
  Daisy.Charts, Daisy.Navigation,
  Daisy.VCL.Control, Daisy.VCL.Alert, Daisy.VCL.Badge, Daisy.VCL.Button, Daisy.VCL.Calendar, Daisy.VCL.CheckBox, Daisy.VCL.FormStyler, Daisy.VCL.Labels, Daisy.VCL.List, Daisy.VCL.PageControl, Daisy.VCL.Panel, Daisy.VCL.RadialProgress, Daisy.VCL.ScrollBox, Daisy.VCL.Select, Daisy.VCL.ThemeController;

type
  TUseCaseForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabAgenda: TDaisyTabSheet;
    pnlEvent: TDaisyPanel;
    lblEventTitle: TDaisyLabel;
    lblEventNote: TDaisyLabel;
    bdgEvent: TDaisyBadge;
    calAgenda: TDaisyCalendar;
    btnDay1: TDaisyButton;
    btnDay2: TDaisyButton;
    btnDay3: TDaisyButton;
    alertAgenda: TDaisyAlert;
    lblAgendaDay: TDaisyLabel;
    pnlSession0: TDaisyPanel;
    bdgSessionTime0: TDaisyBadge;
    lblSessionTitle0: TDaisyLabel;
    lblSessionSpeaker0: TDaisyLabel;
    lblSessionDesc0: TDaisyLabel;
    btnSave0: TDaisyButton;
    pnlSession1: TDaisyPanel;
    bdgSessionTime1: TDaisyBadge;
    lblSessionTitle1: TDaisyLabel;
    lblSessionSpeaker1: TDaisyLabel;
    lblSessionDesc1: TDaisyLabel;
    btnSave1: TDaisyButton;
    pnlSession2: TDaisyPanel;
    bdgSessionTime2: TDaisyBadge;
    lblSessionTitle2: TDaisyLabel;
    lblSessionSpeaker2: TDaisyLabel;
    lblSessionDesc2: TDaisyLabel;
    btnSave2: TDaisyButton;
    tabSaved: TDaisyTabSheet;
    lblSavedTitle: TDaisyLabel;
    lblSavedNote: TDaisyLabel;
    scrollSaved: TDaisyScrollBox;
    listSaved: TDaisyList;
    pnlScheduleSummary: TDaisyPanel;
    lblScheduleSummary: TDaisyLabel;
    radSaved: TDaisyRadialProgress;
    lblSavedCount: TDaisyLabel;
    btnBrowseAgenda: TDaisyButton;
    lblNoSaved: TDaisyLabel;
    alertSaved: TDaisyAlert;
    tabSpeakers: TDaisyTabSheet;
    lblSpeakers: TDaisyLabel;
    pnlSpeaker0: TDaisyPanel;
    pnlAvatar0: TDaisyPanel;
    lblInitials0: TDaisyLabel;
    lblSpeakerName0: TDaisyLabel;
    bdgSpeakerRole0: TDaisyBadge;
    lblSpeakerBio0: TDaisyLabel;
    btnSpeaker0: TDaisyButton;
    pnlSpeaker1: TDaisyPanel;
    pnlAvatar1: TDaisyPanel;
    lblInitials1: TDaisyLabel;
    lblSpeakerName1: TDaisyLabel;
    bdgSpeakerRole1: TDaisyBadge;
    lblSpeakerBio1: TDaisyLabel;
    btnSpeaker1: TDaisyButton;
    pnlSpeaker2: TDaisyPanel;
    pnlAvatar2: TDaisyPanel;
    lblInitials2: TDaisyLabel;
    lblSpeakerName2: TDaisyLabel;
    bdgSpeakerRole2: TDaisyBadge;
    lblSpeakerBio2: TDaisyLabel;
    btnSpeaker2: TDaisyButton;
    alertSpeakers: TDaisyAlert;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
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

{$R *.dfm}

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
  calAgenda.SelectedDate := EncodeDate(2026, 12, (Sender as TDaisyButton).Tag);
  CalendarChange(calAgenda);
end;

procedure TUseCaseForm.ShowDay;
var
  I, Index: Integer;
  Titles, Speakers, Descriptions: array[0..2] of TDaisyLabel;
  Times: array[0..2] of TDaisyBadge;
  Buttons: array[0..2] of TDaisyButton;
begin
  pnlSession0.Visible := FDay <> 0;
  pnlSession1.Visible := FDay <> 0;
  pnlSession2.Visible := FDay <> 0;
  if FDay = 0 then
  begin
    lblAgendaDay.Caption := 'No sessions on the selected date';
    alertAgenda.Caption := 'This sample conference runs from 1 to 3 December 2026.';
    Exit;
  end;
  lblAgendaDay.Caption := FormatDateTime('dddd, d mmmm', calAgenda.SelectedDate);
  alertAgenda.Caption := 'Add sessions to your personal schedule. Bookmarks stay in memory.';
  Titles[0] := lblSessionTitle0; Titles[1] := lblSessionTitle1; Titles[2] := lblSessionTitle2;
  Speakers[0] := lblSessionSpeaker0; Speakers[1] := lblSessionSpeaker1; Speakers[2] := lblSessionSpeaker2;
  Descriptions[0] := lblSessionDesc0; Descriptions[1] := lblSessionDesc1; Descriptions[2] := lblSessionDesc2;
  Times[0] := bdgSessionTime0; Times[1] := bdgSessionTime1; Times[2] := bdgSessionTime2;
  Buttons[0] := btnSave0; Buttons[1] := btnSave1; Buttons[2] := btnSave2;
  for I := 0 to 2 do
  begin
    Index := (FDay - 1) * 3 + I;
    Titles[I].Caption := SessionTitles[Index];
    Speakers[I].Caption := SessionSpeakers[Index];
    Descriptions[I].Caption := SessionDescriptions[Index];
    Times[I].Caption := SessionTimes[Index];
    if FSaved[Index] then
      Buttons[I].Caption := 'Remove session'
    else
      Buttons[I].Caption := 'Add to schedule';
  end;
end;

procedure TUseCaseForm.SaveSessionClick(Sender: TObject);
var
  Index: Integer;
begin
  if FDay = 0 then
  begin
    alertAgenda.Caption := 'Choose an event date before saving a session.';
    Exit;
  end;
  Index := (FDay - 1) * 3 + (Sender as TDaisyButton).Tag;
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
  lblSavedCount.Caption := IntToStr(Count) + ' sessions saved';
  lblNoSaved.Visible := Count = 0;
end;

procedure TUseCaseForm.BrowseAgendaClick(Sender: TObject);
begin
  pcMain.ActivePage := tabAgenda;
end;

procedure TUseCaseForm.SpeakerClick(Sender: TObject);
begin
  calAgenda.SelectedDate := EncodeDate(2026, 12, (Sender as TDaisyButton).Tag + 1);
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
