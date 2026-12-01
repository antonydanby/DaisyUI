program FeatureDemoLoginFMX;

uses
  FMX.Forms,
  MainFMX in 'MainFMX.pas' {UseCaseForm};

{$R 'FeatureDemo-Login-FMX.res'}

begin
  Application.Initialize;

  Application.Title := 'FeatureDemo-Login-FMX';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
