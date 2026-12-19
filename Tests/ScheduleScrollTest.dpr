program ScheduleScrollTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes,
{$IFDEF SCHEDULE_FMX}
  FMX.Forms, Daisy.FMX.Button, MainFMX;
{$ELSE}
  Vcl.Forms, Daisy.VCL.Button, MainVCL;
{$ENDIF}

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

var
  F: TUseCaseForm;
  DayButtons: array[0..2] of
{$IFDEF SCHEDULE_FMX}
    TDaisyFmxButton;
  SaveButtons: array[0..2] of TDaisyFmxButton;
{$ELSE}
    TDaisyButton;
  SaveButtons: array[0..2] of TDaisyButton;
{$ENDIF}
  Day, Session: Integer;
begin
  try
    Application.Initialize;
    F := TUseCaseForm.Create(nil);
    try
      F.Show;
      F.pcMain.ActivePage := F.tabSaved;
      Application.ProcessMessages;
      Check(F.listSaved.Parent = F.scrollSaved.Content, 'Saved list is not inside the scroll surface');
      Check(F.listSaved.Items.Count = 2, 'Initial saved sessions are missing');
      DayButtons[0] := F.btnDay1;
      DayButtons[1] := F.btnDay2;
      DayButtons[2] := F.btnDay3;
      SaveButtons[0] := F.btnSave0;
      SaveButtons[1] := F.btnSave1;
      SaveButtons[2] := F.btnSave2;
      for Day := 0 to 2 do
      begin
        F.DayClick(DayButtons[Day]);
        for Session := 0 to 2 do
          if not ((Session = 0) and (Day in [0, 1])) then
            F.SaveSessionClick(SaveButtons[Session]);
      end;
      Application.ProcessMessages;
      Check(F.listSaved.Items.Count = 9, 'Saved sessions did not update');
      Check(F.scrollSaved.ExtentHeight > F.scrollSaved.ViewHeight, 'Saved list does not overflow');
      F.scrollSaved.ScrollTo(0, MaxInt);
      Check(F.scrollSaved.VertPosition = F.scrollSaved.ExtentHeight - F.scrollSaved.ViewHeight,
        'Cannot scroll to the last saved session');
      for Day := 0 to 2 do
      begin
        F.DayClick(DayButtons[Day]);
        for Session := 0 to 2 do
          F.SaveSessionClick(SaveButtons[Session]);
      end;
      Application.ProcessMessages;
      Check(F.listSaved.Items.Count = 0, 'Saved sessions did not clear');
      Check(F.scrollSaved.VertPosition = 0, 'Scroll position did not clamp after removal');
    finally
      F.Free;
    end;
    Writeln('PASS: saved schedule scrolling');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
