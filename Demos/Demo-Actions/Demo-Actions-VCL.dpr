program DemoActionsVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {PaletteDemoForm};

{$R 'Demo-Actions-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Demo-Actions-VCL';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
