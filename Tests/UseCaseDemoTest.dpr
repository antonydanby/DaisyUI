program UseCaseDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
  Winapi.Windows, Winapi.Dwmapi,
{$IFDEF DEMO_FMX}
  FMX.Forms, FMX.Types, FMX.Platform.Win, Daisy.FMX.PageControl, MainFMX,
{$IFDEF DEMO_APPLICATION}
  Daisy.FMX.Menu, FMX.Graphics,
{$ENDIF}
{$ELSE}
  Vcl.Forms, Daisy.VCL.PageControl, MainVCL,
{$IFDEF DEMO_APPLICATION}
  Daisy.VCL.Menu, Vcl.Graphics,
{$ENDIF}
{$ENDIF}
  Daisy.Theme, Daisy.Tooltips;

type
{$IFDEF DEMO_FMX}
  TTestSheet = TDaisyFmxTabSheet;
{$ELSE}
  TTestSheet = TDaisyTabSheet;
{$ENDIF}

{$IFDEF DEMO_APPLICATION}
type
{$IFDEF DEMO_FMX}
  TTestMenu = TDaisyFmxMenu;
  TMenuTestRect = TRectF;
{$ELSE}
  TTestMenu = TDaisyMenu;
  TMenuTestRect = TRect;
{$ENDIF}
  TMenuAccess = class(TTestMenu);
  TMenuWithoutResize = class(TTestMenu)
  protected
    procedure Resize; override;
  end;
{$ENDIF}

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure TestThemeSelector(F: TUseCaseForm);
var
  I: Integer;
  Kind: TDaisyThemeKind;
begin
  Check(F.selTheme.Items.Count = Ord(High(TDaisyThemeKind)), 'Theme selector count');
  for I := 0 to F.selTheme.Items.Count - 1 do
  begin
    if I > 0 then
      Check(CompareText(F.selTheme.Items[I - 1], F.selTheme.Items[I]) < 0,
        'Theme selector is not alphabetically ordered');
    F.selTheme.ItemIndex := I;
    Check(DaisyThemeCaption(DaisyThemes.Current) = F.selTheme.Items[I],
      'Theme selector applied the wrong theme: ' + F.selTheme.Items[I]);
  end;
  for Kind := Succ(dtInherit) to High(TDaisyThemeKind) do
  begin
    DaisyThemes.Current := Kind;
    Check(F.selTheme.ItemIndex = F.selTheme.Items.IndexOf(DaisyThemeCaption(Kind)),
      'Theme selector did not follow the global theme: ' + DaisyThemeCaption(Kind));
  end;
  DaisyThemes.Current := dtLight;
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

function PrintWindow(AWnd: HWND; DC: HDC; Flags: UINT): BOOL; stdcall;
  external 'user32.dll' name 'PrintWindow';

procedure CheckTitleBar(F: TUseCaseForm; AEnabled: Boolean; const AContext: string);
var
  Wnd: HWND;
  Theme: TDaisyTheme;
  CaptionColor, FormColor, Dark: DWORD;
  Bounds: TRect;
  Origin: TPoint;
  WindowDC, DC: HDC;
  Bitmap: HBITMAP;
  Previous: HGDIOBJ;
  Info: TBitmapInfo;
  Header: TBitmapFileHeader;
  Bits: Pointer;
  Stream: TFileStream;

  function ColorRef(AColor: TAlphaColor): DWORD;
  begin
    Result := RGB(TAlphaColorRec(AColor).R, TAlphaColorRec(AColor).G,
      TAlphaColorRec(AColor).B);
  end;

begin
  if not TOSVersion.Check(10) or (TOSVersion.Build < 22000) then
    Exit;
{$IFDEF DEMO_FMX}
  Wnd := FormToHWND(F);
{$ELSE}
  Wnd := F.Handle;
{$ENDIF}
  Check(DwmGetWindowAttribute(Wnd, DWMWA_USE_IMMERSIVE_DARK_MODE, @Dark, SizeOf(Dark)) >= 0,
    AContext + ': cannot read title-bar dark mode');
  Check(GetWindowRect(Wnd, Bounds), 'Cannot measure demo window');
  Origin := Point(0, 0);
  Check(ClientToScreen(Wnd, Origin), 'Cannot measure demo caption');
  WindowDC := GetWindowDC(Wnd);
  Check(WindowDC <> 0, 'Cannot access demo window');
  try
    Info := Default(TBitmapInfo);
    Info.bmiHeader.biSize := SizeOf(TBitmapInfoHeader);
    Info.bmiHeader.biWidth := Bounds.Width;
    Info.bmiHeader.biHeight := -Bounds.Height;
    Info.bmiHeader.biPlanes := 1;
    Info.bmiHeader.biBitCount := 32;
    Bitmap := CreateDIBSection(WindowDC, Info, DIB_RGB_COLORS, Bits, 0, 0);
    Check(Bitmap <> 0, 'Cannot create caption screenshot');
    try
      DC := CreateCompatibleDC(WindowDC);
      Check(DC <> 0, 'Cannot create caption drawing context');
      try
        Previous := SelectObject(DC, Bitmap);
        try
          Check(PrintWindow(Wnd, DC, 2), 'Cannot capture demo caption');
          CaptionColor := GetPixel(DC, Bounds.Width div 2, (Origin.Y - Bounds.Top) div 2);
          FormColor := GetPixel(DC, Bounds.Width - 16, Origin.Y - Bounds.Top + 8);
          Info.bmiHeader.biHeight := -(Origin.Y - Bounds.Top);
          Info.bmiHeader.biSizeImage := Bounds.Width * -Info.bmiHeader.biHeight * 4;
          Header := Default(TBitmapFileHeader);
          Header.bfType := $4D42;
          Header.bfOffBits := SizeOf(Header) + SizeOf(Info.bmiHeader);
          Header.bfSize := Header.bfOffBits + Info.bmiHeader.biSizeImage;
          Stream := TFileStream.Create(ExtractFilePath(ParamStr(0)) + AContext + '-caption.bmp', fmCreate);
          try
            Stream.WriteBuffer(Header, SizeOf(Header));
            Stream.WriteBuffer(Info.bmiHeader, SizeOf(Info.bmiHeader));
            Stream.WriteBuffer(Bits^, Info.bmiHeader.biSizeImage);
          finally
            Stream.Free;
          end;
        finally
          SelectObject(DC, Previous);
        end;
      finally
        DeleteDC(DC);
      end;
    finally
      DeleteObject(Bitmap);
    end;
  finally
    ReleaseDC(Wnd, WindowDC);
  end;
  Theme := DaisyGetTheme(dtInherit);
  Check(FormColor = ColorRef(Theme.Base200),
    AContext + ': form background does not match Base-200');
  if AEnabled then
  begin
    Check(CaptionColor = ColorRef(Theme.Base200),
      AContext + ': title-bar colour ' + IntToHex(CaptionColor, 8) +
      ' does not match theme ' + IntToHex(ColorRef(Theme.Base200), 8));
    Check(Dark = DWORD(Ord(Theme.IsDark)), AContext + ': title-bar dark mode does not match theme');
  end
  else
  begin
    Check(Dark = 0,
      AContext + ': title-bar switch left dark mode enabled');
  end;
end;

{$IFDEF DEMO_APPLICATION}
procedure TMenuWithoutResize.Resize;
begin
  // Verify drawing and hit testing do not depend on receiving Resize.
end;

procedure CheckRailIcons(F: TUseCaseForm; Menu: TTestMenu);
var
  Target, CursorRect: TMenuTestRect;
  Placement: TDaisyHintPlacement;
  I, X, Y, RowStep, PX, PY, InkCount: Integer;
  Bitmap: TBitmap;
  Background: Cardinal;
{$IFDEF DEMO_FMX}
  Data: TBitmapData;
{$ENDIF}
begin
  RowStep := 0;
  X := Round(Menu.Width / 2);
  for I := 0 to 2 do
  begin
    Y := 24 + I * RowStep;
    Check(Menu.Items[I].Icon.IconPath <> '', 'Sidebar SVG geometry is missing');
    TMenuAccess(Menu).MouseMove([], X, Y);
    Target := Default(TMenuTestRect);
    CursorRect := Target;
    Placement := Default(TDaisyHintPlacement);
    TMenuAccess(Menu).DescribeHint(Target, Placement, CursorRect);
    RowStep := Round(Target.Height) + 2;
{$IFDEF DEMO_FMX}
    Bitmap := Menu.MakeScreenshot;
{$ELSE}
    Bitmap := TBitmap.Create;
    Bitmap.SetSize(Menu.Width, Menu.Height);
    Menu.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
    try
      InkCount := 0;
{$IFDEF DEMO_FMX}
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot read collapsed menu pixels');
      try
        Background := Data.GetPixel(X, Round(Target.Top) + 3);
{$ELSE}
        Background := Cardinal(ColorToRGB(Bitmap.Canvas.Pixels[X, Round(Target.Top) + 3]));
{$ENDIF}
        for PY := Round(Target.CenterPoint.Y) - 8 to Round(Target.CenterPoint.Y) + 7 do
          for PX := X - 8 to X + 7 do
{$IFDEF DEMO_FMX}
            if Data.GetPixel(PX, PY) <> Background then
{$ELSE}
            if Cardinal(ColorToRGB(Bitmap.Canvas.Pixels[PX, PY])) <> Background then
{$ENDIF}
              Inc(InkCount);
{$IFDEF DEMO_FMX}
      finally
        Bitmap.Unmap(Data);
      end;
{$ENDIF}
      if InkCount < 12 then
        Bitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + 'CollapsedMenu.bmp');
      Check(InkCount >= 12, Format('Collapsed sidebar row %d has no visible icon (%d pixels)',
        [I, InkCount]));
    finally
      Bitmap.Free;
    end;
    Check((Target.Width >= 16) and (Target.Left >= 0) and
      (Target.Right <= Menu.Width),
      Format('Collapsed icon row extends outside the menu: right %.0f, width %.0f',
        [Double(Target.Right), Double(Menu.Width)]));
{$IFDEF DEMO_FMX}
    TMenuAccess(Menu).MouseUp(TMouseButton.mbLeft, [], X, Y);
{$ELSE}
    TMenuAccess(Menu).MouseDown(TMouseButton.mbLeft, [], X, Y);
{$ENDIF}
    Check(F.pcMain.ActivePageIndex = I, 'Collapsed sidebar icon did not navigate');
  end;
end;

procedure TestRailWithoutResize(F: TUseCaseForm);
const
  Widths: array[0..3] of Integer = (48, 96, 64, 48);
var
  Menu: TMenuWithoutResize;
  W: Integer;
begin
  Menu := TMenuWithoutResize.Create(F);
  try
    Menu.Parent := F;
    Menu.AutoFit := False;
    Menu.AutoActive := False;
    Menu.Items.Assign(F.menuNavigation.Items);
    Menu.IconsOnly := True;
    Menu.OnItemClick := F.NavigationClick;
    for W in Widths do
    begin
      Menu.SetBounds(0, 140, W, 250);
      Pump;
      CheckRailIcons(F, Menu);
    end;
  finally
    Menu.Free;
  end;
end;

procedure TestNavigationRail(F: TUseCaseForm);
var
  Scenario, N: Integer;
begin
  F.drawerNavigation.Animated := True;
  for Scenario := 0 to 3 do
  begin
    F.themeCtl.Checked := Odd(Scenario);
    F.chkRTL.Checked := Scenario >= 2;
    Pump;
    F.btnNavigation.Click;
    for N := 1 to 8 do Pump;
    Check(not F.drawerNavigation.Open and F.menuNavigation.IconsOnly,
      'Sidebar did not collapse to a rail');
    CheckRailIcons(F, F.menuNavigation);
    F.Width := F.Width + 32;
    Pump;
    CheckRailIcons(F, F.menuNavigation);
    F.Width := F.Width - 32;
    if Scenario = 0 then
    begin
      F.WindowState := TWindowState.wsMinimized;
      Pump;
      F.WindowState := TWindowState.wsNormal;
      Pump;
      CheckRailIcons(F, F.menuNavigation);
    end;
    // Reverse an in-flight expansion, rather than only testing settled states.
    F.btnNavigation.Click;
    Pump;
    F.btnNavigation.Click;
    for N := 1 to 8 do Pump;
    CheckRailIcons(F, F.menuNavigation);
    F.btnNavigation.Click;
    for N := 1 to 8 do Pump;
    Check(F.drawerNavigation.Open and not F.menuNavigation.IconsOnly,
      'Sidebar did not expand');
  end;
  F.themeCtl.Checked := False;
  F.chkRTL.Checked := False;
  Pump;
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
  if not TOSVersion.Check(10) or (TOSVersion.Build < 22000) then
    Writeln('SKIP rendered title-bar colour checks: Windows 11 is required');
  F := TUseCaseForm.Create(nil);
  try
    Check(F.Styler.Background = dbBase200, 'Demo background must start at Base-200');
    Check(F.FindComponent('selBackground') = nil, 'Removed background selector is still present');
    if ParamStr(1) = '--startup-only' then
      Exit;
    TestThemeSelector(F);
    if ParamStr(1) = '--theme-selector-only' then
      Exit;
    Check(F.Styler.Background = dbBase200, 'Feature-demo form does not use Base-200');
    Pump;
    F.Show;
    CheckTitleBar(F, True, 'First-show');
    Pump;
    CheckTitleBar(F, True, 'Startup');
{$IFDEF DEMO_APPLICATION}
    TestNavigationRail(F);
    TestRailWithoutResize(F);
{$ENDIF}
    for I := 0 to F.pcMain.PageCount - 1 do
    begin
      Check((F.pcMain.Pages[I].TabOrder = I) and (F.pcMain.Pages[I].PageIndex = I),
        'Persisted feature-demo tabs disagree with their visual order');
      F.pcMain.ActivePageIndex := I;
      Pump;
    end;
    for I := 0 to F.selTheme.Items.Count - 1 do
    begin
      F.selTheme.ItemIndex := I;
      Check(DaisyThemeCaption(DaisyThemes.Current) = F.selTheme.Items[I], 'Theme selection did not apply');
      Pump;
      CheckTitleBar(F, True, F.selTheme.Items[I]);
    end;
    F.selTheme.ItemIndex := F.selTheme.Items.IndexOf(DaisyThemeCaption(dtLight));
    F.themeCtl.Checked := True;
    Check(DaisyThemes.Current = dtDark, 'Dark switch did not apply');
    F.themeCtl.Checked := False;
    Check(DaisyThemes.Current = dtLight, 'Light switch did not apply');
    for I := 0 to 1 do
    begin
      if I = 0 then F.selTheme.ItemIndex := F.selTheme.Items.IndexOf(DaisyThemeCaption(dtCupcake))
      else F.selTheme.ItemIndex := F.selTheme.Items.IndexOf(DaisyThemeCaption(dtLight));
      F.chkTitleBar.Checked := False;
      Check(not F.Styler.ThemedTitleBar, 'Title-bar switch did not turn off');
      Pump;
      CheckTitleBar(F, False, DaisyThemeCaption(DaisyThemes.Current) + '-off');
      F.chkTitleBar.Checked := True;
      Check(F.Styler.ThemedTitleBar, 'Title-bar switch did not turn on');
      Pump;
      CheckTitleBar(F, True, DaisyThemeCaption(DaisyThemes.Current) + '-on');
    end;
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
