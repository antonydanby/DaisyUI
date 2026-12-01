program FeatureDemoScheduleVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {UseCaseForm};

{$R 'FeatureDemo-Schedule-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FeatureDemo-Schedule-VCL';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
