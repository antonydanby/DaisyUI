program NavigationDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils,
{$IFDEF NAVIGATION_FMX}
  FMX.Forms,
  MainFMX in '..\Demos\Demo-Navigation\MainFMX.pas',
{$ELSE}
  Vcl.Forms,
  MainVCL in '..\Demos\Demo-Navigation\MainVCL.pas',
{$ENDIF}
  Daisy.Theme;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure TestPinnedDrawer;
var
  F: TPaletteDemoForm;

  procedure Pump;
  var
    I: Integer;
  begin
    for I := 1 to 10 do
    begin
      Application.ProcessMessages;
      Sleep(10);
    end;
  end;

  procedure ResizePanel(AWidth: Integer; APinned: Boolean);
  begin
    F.ClientWidth := F.ClientWidth + AWidth - Round(F.b4_pnlDrawerPinned.Width);
    Pump;
    Check(Abs(F.b4_pnlDrawerPinned.Width - AWidth) < 1,
      'Pinned example must follow window resizing');
    Check(F.b4_drwPinned.Pinned = APinned, 'Incorrect pin state at threshold');
    Check(Abs(F.b4_drwPinned.Progress - Ord(APinned)) < 0.01,
      'Drawer visibility must follow pin state');
  end;

begin
  F := TPaletteDemoForm.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabDrawer;
    F.b4_drwPinned.Animated := False;
    F.b4_drwPinned.CloseDrawer;
    Pump;
    Check(F.b4_pnlDrawerPinned.Width < F.tabDrawer.Width,
      'Pinned example must fit inside the Drawer tab');
    Check(Abs(F.b4_pnlDrawerPinned.Width - (F.tabDrawer.Width - 32)) < 1,
      'Pinned example must retain its side margins');
    ResizePanel(900, True);
    ResizePanel(899, False);
    Check(Abs(F.b4_pnlPinnedPage.Width - F.b4_pnlDrawerPinned.Width) < 1,
      Format('Unpinned drawer must not reserve page space (page %.1f, panel %.1f)',
        [Double(F.b4_pnlPinnedPage.Width), Double(F.b4_pnlDrawerPinned.Width)]));
    F.b4_PinnedToggleClick(F.b4_btnPinnedToggle);
    Pump;
    Check(F.b4_drwPinned.Open and (F.b4_drwPinned.Progress > 0.99),
      'Menu button must open the unpinned overlay');
    F.b4_DrawerMenuItemClick(F.b4_mnDrawerPinned,
      F.b4_mnDrawerPinned.Items[0]);
    Pump;
    Check(not F.b4_drwPinned.Open and (F.b4_drwPinned.Progress < 0.01),
      'Choosing a menu item must close the overlay');
    ResizePanel(700, False);
    ResizePanel(901, True);
    Check(F.b4_pnlPinnedPage.Width < F.b4_pnlDrawerPinned.Width,
      'Repinned drawer must reserve page space');
    ResizePanel(1326, True);
    F.ClientWidth := F.ClientWidth + 899 - Round(F.b4_pnlDrawerPinned.Width);
  finally
    F.Free;
  end;
  Application.ProcessMessages;
end;

begin
  try
    Application.Initialize;
    TestPinnedDrawer;
    Writeln('Navigation demo drawer checks passed.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
