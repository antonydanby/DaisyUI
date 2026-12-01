program FeatureDemoScheduleFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {UseCaseForm};

{$R 'FeatureDemo-Schedule-FMX.res'}

begin
  Application.Initialize;

  Application.Title := 'FeatureDemo-Schedule-FMX';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
