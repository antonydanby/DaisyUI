program DemoFeedbackVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {PaletteDemoForm};

{$R 'Demo-Feedback-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Demo-Feedback-VCL';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
