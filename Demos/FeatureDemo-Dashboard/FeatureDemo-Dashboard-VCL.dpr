program FeatureDemoDashboardVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {UseCaseForm};

{$R 'FeatureDemo-Dashboard-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FeatureDemo-Dashboard-VCL';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
