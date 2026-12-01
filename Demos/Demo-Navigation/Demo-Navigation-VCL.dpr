program DemoNavigationVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {PaletteDemoForm};

{$R 'Demo-Navigation-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Demo-Navigation-VCL';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
