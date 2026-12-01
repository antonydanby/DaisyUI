program UseCaseDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
{$IFDEF DEMO_FMX}
  FMX.Forms, FMX.Types, MainFMX,
{$IFDEF DEMO_APPLICATION}
  Daisy.FMX.Menu,
{$ENDIF}
{$ELSE}
  Vcl.Forms, MainVCL,
{$IFDEF DEMO_APPLICATION}
  Daisy.VCL.Menu,
{$ENDIF}
{$ENDIF}
  Daisy.Theme, Daisy.Tooltips;

{$IFDEF DEMO_APPLICATION}
type
{$IFDEF DEMO_FMX}
  TMenuAccess = class(TDaisyFmxMenu);
  TMenuTestRect = TRectF;
{$ELSE}
  TMenuAccess = class(TDaisyMenu);
  TMenuTestRect = TRect;
{$ENDIF}
{$ENDIF}

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 5 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(10);
  end;
end;

{$IFDEF DEMO_APPLICATION}
procedure CheckRailIcons(F: TUseCaseForm);
var
  Target, CursorRect: TMenuTestRect;
  Placement: TDaisyHintPlacement;
  I, X, Y, RowStep: Integer;
begin
  RowStep := 0;
  X := Round(F.menuNavigation.Width / 2);
  for I := 0 to 2 do
  begin
    Y := 24 + I * RowStep;
    TMenuAccess(F.menuNavigation).MouseMove([], X, Y);
    Target := Default(TMenuTestRect);
    CursorRect := Target;
    Placement := Default(TDaisyHintPlacement);
    TMenuAccess(F.menuNavigation).DescribeHint(Target, Placement, CursorRect);
    Check((Target.Width >= 16) and (Target.Left >= 0) and
      (Target.Right <= F.menuNavigation.Width),
      Format('Collapsed icon row extends outside the menu: right %.0f, width %.0f',
        [Double(Target.Right), Double(F.menuNavigation.Width)]));
    RowStep := Round(Target.Height) + 2;
{$IFDEF DEMO_FMX}
    TMenuAccess(F.menuNavigation).MouseUp(TMouseButton.mbLeft, [], X, Y);
{$ELSE}
    TMenuAccess(F.menuNavigation).MouseDown(TMouseButton.mbLeft, [], X, Y);
{$ENDIF}
    Check(F.pcMain.ActivePageIndex = I, 'Collapsed sidebar icon did not navigate');
  end;
end;
{$ENDIF}

procedure TestDemo;
var
  F: TUseCaseForm;
  I, Before: Integer;
  OriginalX: Double;
{$IFDEF DEMO_SCHEDULE}
  SaveButton: TObject;
{$ENDIF}
begin
  F := TUseCaseForm.Create(nil);
  try
    F.Show;
    Pump;
    for I := 0 to F.pcMain.PageCount - 1 do
    begin
      F.pcMain.ActivePageIndex := I;
      Pump;
    end;
    for I := 0 to F.selTheme.Items.Count - 1 do
    begin
      F.selTheme.ItemIndex := I;
      Check(Ord(DaisyThemes.Current) = I + 1, 'Theme selection did not apply');
    end;
    F.selTheme.ItemIndex := 0;
    F.themeCtl.Checked := True;
    Check(DaisyThemes.Current = dtDark, 'Dark switch did not apply');
    F.themeCtl.Checked := False;
    Check(DaisyThemes.Current = dtLight, 'Light switch did not apply');
    F.chkTitleBar.Checked := False;
    Check(not F.Styler.ThemedTitleBar, 'Title-bar switch did not turn off');
    F.chkTitleBar.Checked := True;
    Check(F.Styler.ThemedTitleBar, 'Title-bar switch did not turn on');
{$IFDEF DEMO_FMX}
    OriginalX := F.selTheme.Position.X;
{$ELSE}
    OriginalX := F.selTheme.Left;
{$ENDIF}
    F.chkRTL.Checked := True;
    Pump;
    F.chkRTL.Checked := False;
    Pump;
{$IFDEF DEMO_FMX}
    Check(Abs(F.selTheme.Position.X - OriginalX) < 1, 'RTL roundtrip moved the header');
{$ELSE}
    Check(Abs(F.selTheme.Left - OriginalX) < 1, 'RTL roundtrip moved the header');
{$ENDIF}
{$IFDEF DEMO_DASHBOARD}
    F.selPeriod.ItemIndex := 1;
    Check(F.statOverview.Items[0].Value = '$43,520', 'Period did not update revenue');
    F.selPeriod.ItemIndex := 0;
    Check(F.statOverview.Items[0].Value = '$48,920', 'Period reset did not restore revenue');
    F.OrderClick(F.tblOrders, 1);
    Check(not F.btnApprove.Enabled, 'Paid orders should not be approved again');
    F.OrderClick(F.tblOrders, 2);
    F.ApproveClick(F.btnApprove);
    Check(F.tblOrders.Rows[2].Cells[4] = 'Paid', 'Selected order was not approved');
    Check(F.tblOrders.Rows[0].Cells[4] = 'Review', 'Approval changed an unselected order');
    F.TicketClick(F.listTickets, 1, 0);
    F.ResolveClick(F.btnResolve);
    Check(F.listTickets.Items[1].Subtitle = 'Resolved', 'Selected ticket was not resolved');
    Check(not F.btnResolve.Enabled, 'Resolved ticket action remained enabled');
{$ENDIF}
{$IFDEF DEMO_LOGIN}
    F.edtEmail.Text := 'not-an-address';
    F.SignInClick(F.btnSignIn);
    Check(F.alertSignIn.Variant = dvWarning, 'Invalid email was accepted');
    F.edtEmail.Text := 'tester@example.test';
    F.edtPassword.Text := '';
    F.SignInClick(F.btnSignIn);
    Check(F.alertSignIn.Variant = dvWarning, 'Empty password was accepted');
    F.chkShowPassword.Checked := True;
    Check(F.edtPassword.PasswordChar = #0, 'Show password did not reveal the field');
    F.edtPassword.Text := 'local-example';
    F.chkRemember.Checked := True;
    F.SignInClick(F.btnSignIn);
    Check(F.alertSignIn.Variant = dvSuccess, 'Local sign-in validation failed');
    Check(F.edtPassword.Text = '', 'Sign-in left the password in the field');
    Check(F.edtPassword.PasswordChar = '*', 'Password masking was not restored');
    F.ShowCreateClick(F.btnCreateAccount);
    Check(F.pcMain.ActivePage = F.tabCreate, 'Create-account navigation failed');
    F.edtName.Text := 'Example User';
    F.edtNewEmail.Text := 'tester@example.test';
    F.edtNewPassword.Text := 'local-example';
    F.edtConfirm.Text := 'different';
    F.RegisterClick(F.btnRegister);
    Check(F.alertRegister.Variant = dvWarning, 'Mismatched passwords were accepted');
    F.edtConfirm.Text := 'local-example';
    F.RegisterClick(F.btnRegister);
    Check(F.alertRegister.Variant = dvWarning, 'Unchecked terms were accepted');
    F.chkTerms.Checked := True;
    F.RegisterClick(F.btnRegister);
    Check(F.alertRegister.Variant = dvSuccess, 'Account form did not validate');
    Check((F.edtNewPassword.Text = '') and (F.edtConfirm.Text = ''), 'Registration retained passwords');
    F.ShowResetClick(F.btnForgot);
    Check(F.pcMain.ActivePage = F.tabReset, 'Reset navigation failed');
    F.edtResetEmail.Text := 'bad';
    F.ResetClick(F.btnReset);
    Check(F.alertReset.Variant = dvWarning, 'Invalid recovery email was accepted');
    F.edtResetEmail.Text := 'tester@example.test';
    F.ResetClick(F.btnReset);
    Check(F.alertReset.Variant = dvSuccess, 'Recovery form did not validate');
{$ENDIF}
{$IFDEF DEMO_APPLICATION}
    F.drawerNavigation.Animated := True;
    F.ToggleNavigation(F.btnNavigation);
    for I := 1 to 8 do Pump;
    Check(not F.drawerNavigation.Open and F.menuNavigation.IconsOnly, 'Sidebar did not collapse to a rail');
    CheckRailIcons(F);
    F.ToggleNavigation(F.btnNavigation);
    for I := 1 to 8 do Pump;
    Check(F.drawerNavigation.Open and not F.menuNavigation.IconsOnly, 'Sidebar did not expand');
    F.pcMain.ActivePage := F.tabProjects;
    Check(F.menuNavigation.Items[1].Active and not F.menuNavigation.Items[0].Active,
      'Tab selection did not update sidebar highlighting');
    F.NavigationClick(F.menuNavigation, F.menuNavigation.Items[2]);
    Check(F.pcMain.ActivePage = F.tabInbox, 'Sidebar navigation did not select the inbox');
    Before := F.tblProjects.Rows.Count;
    F.edtProjectName.Text := '';
    F.AddProjectClick(F.btnAddProject);
    Check(F.tblProjects.Rows.Count = Before, 'Empty project name created a row');
    F.selPriority.ItemIndex := 1;
    F.edtProjectName.Text := '  New local project  ';
    F.AddProjectClick(F.btnAddProject);
    Check(F.tblProjects.Rows.Count = Before + 1, 'Project was not added');
    Check(F.tblProjects.Rows[Before].Cells[0] = 'New local project', 'Project name was not trimmed');
    Check(F.tblProjects.Rows[Before].Cells[3] = 'High priority', 'Priority was not retained');
    F.ThreadClick(F.listThreads, 1, 0);
    F.edtReply.Text := 'A local reply';
    F.SendReplyClick(F.btnSendReply);
{$IFDEF DEMO_FMX}
    Check(F.chatReply.Text = 'A local reply', 'Reply preview did not update');
{$ELSE}
    Check(F.chatReply.Caption = 'A local reply', 'Reply preview did not update');
{$ENDIF}
    Check(F.edtReply.Text = '', 'Reply input was not cleared');
{$ENDIF}
{$IFDEF DEMO_SCHEDULE}
    Check(F.listSaved.Items.Count = 2, 'Initial schedule is not populated');
    F.calAgenda.SelectedDate := EncodeDate(2026, 12, 2);
    F.CalendarChange(F.calAgenda);
    F.SaveSessionClick(F.btnSave0);
    Check(F.listSaved.Items.Count = 1, 'Saved session was not removed');
    F.SaveSessionClick(F.btnSave0);
    Check(F.listSaved.Items.Count = 2, 'Session was not saved');
    F.SaveSessionClick(F.btnSave1);
    Check((F.listSaved.Items.Count = 3) and (F.radSaved.Value = 3), 'Saved count and progress disagree');
    F.calAgenda.SelectedDate := EncodeDate(2026, 12, 4);
    F.CalendarChange(F.calAgenda);
    Check(not F.pnlSession0.Visible, 'Sessions were shown outside the event dates');
    F.SaveSessionClick(F.btnSave0);
    Check(F.listSaved.Items.Count = 3, 'Unsupported date changed the schedule');
    F.SpeakerClick(F.btnSpeaker2);
    Check(F.pcMain.ActivePage = F.tabAgenda, 'Speaker link did not open the agenda');
    Check(F.calAgenda.SelectedDate = EncodeDate(2026, 12, 3), 'Speaker link selected the wrong day');
    for I := 0 to 8 do
    begin
      F.calAgenda.SelectedDate := EncodeDate(2026, 12, I div 3 + 1);
      F.CalendarChange(F.calAgenda);
      case I mod 3 of
        0: SaveButton := F.btnSave0;
        1: SaveButton := F.btnSave1;
      else
        SaveButton := F.btnSave2;
      end;
      Before := F.listSaved.Items.Count;
      F.SaveSessionClick(SaveButton);
      if F.listSaved.Items.Count < Before then
        F.SaveSessionClick(SaveButton);
    end;
    F.pcMain.ActivePage := F.tabSaved;
    Pump;
    Check((F.listSaved.Items.Count = 9) and (F.radSaved.Value = 9),
      'Saving all sessions lost entries or progress');
    Check(F.listSaved.Height > F.scrollSaved.Height,
      'Saved sessions did not expand into the scrollable area');
{$IFDEF DEMO_FMX}
    F.scrollSaved.ViewportPosition := PointF(0, F.listSaved.Height);
    Pump;
    Check(F.scrollSaved.ViewportPosition.Y > 0, 'Saved sessions cannot scroll');
{$ELSE}
    F.scrollSaved.VertScrollBar.Position := F.scrollSaved.VertScrollBar.Range;
    Check(F.scrollSaved.VertScrollBar.Position > 0, 'Saved sessions cannot scroll');
{$ENDIF}
    for I := 0 to 8 do
    begin
      F.calAgenda.SelectedDate := EncodeDate(2026, 12, I div 3 + 1);
      F.CalendarChange(F.calAgenda);
      case I mod 3 of
        0: F.SaveSessionClick(F.btnSave0);
        1: F.SaveSessionClick(F.btnSave1);
        2: F.SaveSessionClick(F.btnSave2);
      end;
    end;
    Pump;
    Check((F.listSaved.Items.Count = 0) and (F.radSaved.Value = 0) and
      F.lblNoSaved.Visible, 'Removing all sessions did not show the empty schedule');
{$ENDIF}
    F.pcMain.ActivePageIndex := 0;
    Pump;
  finally
    F.Free;
  end;
  Pump;
end;

begin
  try
    Application.Initialize;
    TestDemo;
    Writeln('Use-case demo checks passed.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
