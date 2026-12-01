program DemoLayoutFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Layout-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Layout-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
