program DrawerTest;

{$APPTYPE CONSOLE}

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes, System.Types,
  System.Diagnostics, Vcl.Forms, Vcl.Controls,
  Daisy.Drawers, Daisy.VCL.Panel, Daisy.VCL.Drawer;

type
  TScrimProbe = class(TDaisyDrawerScrim)
  public
    ScreenErases: Integer;
  protected
    procedure WndProc(var Message: TMessage); override;
  end;

  TParentProbe = class(TDaisyPanel)
  public
    procedure RecreateHandle;
  end;

var
  Failures: Integer;

procedure TParentProbe.RecreateHandle;
begin
  RecreateWnd;
  HandleNeeded;
end;

procedure TScrimProbe.WndProc(var Message: TMessage);
begin
  if (Message.Msg = WM_ERASEBKGND) and (GetObjectType(HDC(Message.WParam)) = OBJ_DC) then
    Inc(ScreenErases);
  inherited;
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
  begin
    Inc(Failures);
    Writeln('FAIL: ', AMessage);
  end;
end;

procedure TestScrim(AForm: TForm);
var
  LScrim: TScrimProbe;
  LOrigin: TPoint;
  LArea, LCutOut: TRect;
  LForeground: HWND;
  I: Integer;
begin
  LScrim := TScrimProbe.Create(AForm);
  try
    LOrigin := AForm.ClientToScreen(Point(0, 0));
    LArea := Rect(LOrigin.X, LOrigin.Y, LOrigin.X + 600, LOrigin.Y + 300);
    LForeground := GetForegroundWindow;
    for I := 0 to 19 do
    begin
      LCutOut := Rect(20 + I * 3, 30, 200 + I * 3, 200);
      LScrim.Present(AForm.Handle, LArea, LCutOut, 100 + I);
      UpdateWindow(LScrim.Handle);
      Application.ProcessMessages;
    end;
    Writeln('Scrim screen erases: ', LScrim.ScreenErases);
    Check(LScrim.ScreenErases = 0, 'scrim animation must not erase a live screen DC');
    Check(GetForegroundWindow = LForeground, 'scrim must not activate its window');
    Check(WindowFromPoint(AForm.ClientToScreen(Point(100, 100))) <> LScrim.Handle,
      'transparent drawer cutout must pass input through');
    Check(WindowFromPoint(AForm.ClientToScreen(Point(500, 100))) = LScrim.Handle,
      'dimmed page must receive overlay clicks');

    LArea.Right := LArea.Left + 400;
    LArea.Bottom := LArea.Top + 250;
    LScrim.Present(AForm.Handle, LArea, Rect(200, 0, 400, 250), 102);
    Application.ProcessMessages;
    Check(WindowFromPoint(AForm.ClientToScreen(Point(300, 100))) <> LScrim.Handle,
      'resized end-side cutout must pass input through');
    Check(WindowFromPoint(AForm.ClientToScreen(Point(50, 100))) = LScrim.Handle,
      'resized overlay must cover the page side');
    LScrim.Dismiss;
    Check(not IsWindowVisible(LScrim.Handle), 'dismiss must hide the overlay');
  finally
    LScrim.Free;
  end;
end;

procedure Animate(ADrawer: TDaisyDrawer; AOpen: Boolean);
var
  LWatch: TStopwatch;
  LPrevious: Double;
  LFrames: Integer;
  LLayout: TDaisyDrawerLayout;
begin
  LPrevious := ADrawer.Progress;
  LFrames := 0;
  LWatch := TStopwatch.StartNew;
  ADrawer.Open := AOpen;
  repeat
    Application.ProcessMessages;
    CheckSynchronize(0);
    if ADrawer.Progress <> LPrevious then
    begin
      Inc(LFrames);
      LPrevious := ADrawer.Progress;
      LLayout := DaisyDrawerLayout(ADrawer.Parent.ClientWidth, ADrawer.SideWidth,
        ADrawer.RailWidth, (ADrawer.Mode = ddmInline) or (ADrawer.RailWidth > 0) or
        ADrawer.Pinned, ADrawer.Placement = ddpEnd, ADrawer.Progress);
      Check((ADrawer.Left = LLayout.Left) and (ADrawer.Width = LLayout.Width),
        Format('frame geometry must follow progress %.3f (left %d, expected %d)',
          [ADrawer.Progress, ADrawer.Left, LLayout.Left]));
    end;
    Check((ADrawer.Progress >= 0) and (ADrawer.Progress <= 1),
      'animation progress must remain within its endpoints');
    Sleep(1);
  until (LWatch.ElapsedMilliseconds > 1000) or
    (AOpen and (ADrawer.Progress = 1)) or (not AOpen and (ADrawer.Progress = 0));
  Writeln('Animation open=', AOpen, ': ', LFrames, ' frames in ',
    LWatch.ElapsedMilliseconds, ' ms');
  Check(LFrames > 1, 'a visible slide must animate instead of snapping to its endpoint');
  Check(LWatch.ElapsedMilliseconds < 700, 'animation must complete without stalling');
  Check((AOpen and (ADrawer.Progress = 1)) or (not AOpen and (ADrawer.Progress = 0)),
    'animation must reach its requested endpoint');
end;

procedure TestDrawer(AForm: TForm);
var
  LPanel: TDaisyPanel;
  LDrawer: TDaisyDrawer;
  LWatch: TStopwatch;
begin
  LPanel := TDaisyPanel.Create(AForm);
  try
    LPanel.Parent := AForm;
    LPanel.SetBounds(0, 0, 600, 300);
    LDrawer := TDaisyDrawer.Create(LPanel);
    LDrawer.Parent := LPanel;
    LDrawer.SetBounds(0, 0, 200, 300);
    LDrawer.SideWidth := 200;
    Animate(LDrawer, True);
    Check(LDrawer.Visible and (LDrawer.Left = 0), 'start drawer must finish on the start edge');
    Animate(LDrawer, False);
    Check(not LDrawer.Visible, 'closed overlay drawer must be hidden');

    LDrawer.Placement := ddpEnd;
    Animate(LDrawer, True);
    Check(LDrawer.Left = 400, 'end drawer must finish on the end edge');
    Animate(LDrawer, False);

    LDrawer.Open := True;
    LWatch := TStopwatch.StartNew;
    while LWatch.ElapsedMilliseconds < 90 do
    begin
      Application.ProcessMessages;
      CheckSynchronize(0);
      Sleep(1);
    end;
    LDrawer.Open := False;
    LWatch := TStopwatch.StartNew;
    while (LDrawer.Progress <> 0) and (LWatch.ElapsedMilliseconds < 1000) do
    begin
      Application.ProcessMessages;
      CheckSynchronize(0);
      Sleep(1);
    end;
    Check((LDrawer.Progress = 0) and not LDrawer.Visible,
      'reversing a slide must close without leaving an overlay');

    LDrawer.Placement := ddpStart;
    LDrawer.RailWidth := 56;
    Animate(LDrawer, True);
    Check(LDrawer.Width = 200, 'expanded rail must reach SideWidth');
    Animate(LDrawer, False);
    Check(LDrawer.Visible and (LDrawer.Width = 56), 'closed rail must retain RailWidth');
  finally
    LPanel.Free;
  end;
end;

procedure TestParentComposition(AForm: TForm);
var
  LFirst, LSecond: TParentProbe;
  LDrawer, LOther: TDaisyDrawer;
  LFirstStyle, LSecondStyle: LONG_PTR;
begin
  LFirst := TParentProbe.Create(AForm);
  LSecond := TParentProbe.Create(AForm);
  LDrawer := TDaisyDrawer.Create(AForm);
  LOther := TDaisyDrawer.Create(AForm);
  try
    LFirst.Parent := AForm;
    LSecond.Parent := AForm;
    LFirstStyle := GetWindowLongPtr(LFirst.Handle, GWL_EXSTYLE);
    LSecondStyle := GetWindowLongPtr(LSecond.Handle, GWL_EXSTYLE);
    LDrawer.Parent := LFirst;
    LOther.Parent := LFirst;
    LDrawer.Parent := LSecond;
    Check(GetWindowLongPtr(LFirst.Handle, GWL_EXSTYLE) and WS_EX_COMPOSITED <> 0,
      'remaining drawer must keep its parent composited after another drawer moves');
    LOther.Parent := nil;
    Check(GetWindowLongPtr(LFirst.Handle, GWL_EXSTYLE) and WS_EX_COMPOSITED =
      LFirstStyle and WS_EX_COMPOSITED, 'last drawer must restore its original parent style');
    LSecond.RecreateHandle;
    Check(GetWindowLongPtr(LSecond.Handle, GWL_EXSTYLE) and WS_EX_COMPOSITED <> 0,
      'parent handle recreation must preserve drawer composition');
    LDrawer.Parent := nil;
    Check(GetWindowLongPtr(LSecond.Handle, GWL_EXSTYLE) and WS_EX_COMPOSITED =
      LSecondStyle and WS_EX_COMPOSITED, 'reparented drawer must restore the new parent style');
    SetWindowLongPtr(LSecond.Handle, GWL_EXSTYLE, LSecondStyle or WS_EX_COMPOSITED);
    LDrawer.Parent := LSecond;
    LDrawer.Parent := nil;
    Check(GetWindowLongPtr(LSecond.Handle, GWL_EXSTYLE) and WS_EX_COMPOSITED <> 0,
      'drawer must not remove composition that the parent already had');
  finally
    LOther.Free;
    LDrawer.Free;
    LSecond.Free;
    LFirst.Free;
  end;
end;

var
  LForm: TForm;
begin
  try
    Application.Initialize;
    LForm := TForm.CreateNew(nil);
    try
      LForm.SetBounds(60, 60, 700, 420);
      LForm.Caption := 'Daisy drawer repaint regression';
      LForm.Show;
      Application.ProcessMessages;
      TestScrim(LForm);
      TestDrawer(LForm);
      TestParentComposition(LForm);
    finally
      LForm.Free;
    end;
    if Failures > 0 then
      Halt(1);
    Writeln('PASS: drawer animation and scrim regressions');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      Halt(1);
    end;
  end;
end.
