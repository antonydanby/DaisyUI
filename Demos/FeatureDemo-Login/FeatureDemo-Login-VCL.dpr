program FeatureDemoLoginVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {UseCaseForm};

{$R 'FeatureDemo-Login-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FeatureDemo-Login-VCL';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
