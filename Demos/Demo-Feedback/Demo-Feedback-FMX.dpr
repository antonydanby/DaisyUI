program DemoFeedbackFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {PaletteDemoForm};

{$R 'Demo-Feedback-FMX.res'}

begin
  Application.Initialize;
  Application.Title := 'Demo-Feedback-FMX';
  Application.CreateForm(TPaletteDemoForm, PaletteDemoForm);
  Application.Run;
end.
