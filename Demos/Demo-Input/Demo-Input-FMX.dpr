program DemoInputFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Input-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Input-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
