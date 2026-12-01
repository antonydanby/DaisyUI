program DemoInputVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {PaletteDemoForm};

{$R 'Demo-Input-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Demo-Input-VCL';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
