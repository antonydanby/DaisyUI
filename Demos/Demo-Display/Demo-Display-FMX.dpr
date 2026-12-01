program DemoDisplayFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Display-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Display-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
