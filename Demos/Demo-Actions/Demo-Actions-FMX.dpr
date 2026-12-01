program DemoActionsFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Actions-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Actions-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
