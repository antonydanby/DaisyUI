program FeatureDemoApplicationVCL;

uses
  Vcl.Forms,
  MainVCL in 'MainVCL.pas' {UseCaseForm};

{$R 'FeatureDemo-Application-VCL.res'}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'FeatureDemo-Application-VCL';
  Application.CreateForm(TUseCaseForm, UseCaseForm);
  Application.Run;
end.
