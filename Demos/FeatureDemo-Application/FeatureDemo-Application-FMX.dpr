program FeatureDemoApplicationFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {UseCaseForm};

{$R 'FeatureDemo-Application-FMX.res'}

begin
  Application.Initialize;

  Application.Title := 'FeatureDemo-Application-FMX';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
