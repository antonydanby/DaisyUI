program FeatureDemoDashboardFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {UseCaseForm};

{$R 'FeatureDemo-Dashboard-FMX.res'}

begin
  Application.Initialize;

  Application.Title := 'FeatureDemo-Dashboard-FMX';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
