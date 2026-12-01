program DemoDisplayVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {PaletteDemoForm};

{$R 'Demo-Display-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Demo-Display-VCL';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
