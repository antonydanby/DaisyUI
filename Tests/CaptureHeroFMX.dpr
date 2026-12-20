program CaptureHeroFMX;

{
  Saves a screenshot of the FMX Demo-Layout Hero tab to the file given as the first parameter.
  RunScreenshots only captures the VCL demos, so this is how the FMX Hero is checked by eye.
}

{$APPTYPE GUI}

uses
  System.SysUtils, System.IOUtils, FMX.Forms, FMX.Graphics, MainFMX in 'MainFMX.pas';

var
  LForm: TPaletteDemoForm;
  LShot: TBitmap;
begin
  try
    Application.Initialize;
    LForm := TPaletteDemoForm.Create(Application);
    LForm.pcMain.ActivePage := LForm.tabHero;
    LForm.Show;
    Application.ProcessMessages;
    Sleep(300);
    Application.ProcessMessages;
    LShot := LForm.pcMain.MakeScreenshot;
    try
      LShot.SaveToFile(ParamStr(1));
    finally
      LShot.Free;
    end;
    LForm.Close;
  except
    on E: Exception do
    begin
      // A GUI program has no console, so the error goes next to the image
      TFile.WriteAllText(ParamStr(1) + '.err', E.ClassName + ': ' + E.Message);
      ExitCode := 1;
    end;
  end;
end.
