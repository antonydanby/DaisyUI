program DemoNavigationFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Navigation-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Navigation-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
