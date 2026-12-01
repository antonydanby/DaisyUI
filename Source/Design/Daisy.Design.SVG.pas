unit Daisy.Design.SVG;

{
  Design-time editor for the SVG properties of the Daisy components (SVG, StartSVG, EndSVG
  and BadgeSVG, all TStrings, on both the VCL and the FMX components).

  It is the IDE's own strings editor, so it looks and behaves as usual, but its Load and
  Save buttons offer .svg files instead of .txt files.
}

interface

// Registers the editor for every SVG property. Called from the Register procedure of the
// VCL and FMX packages.
procedure RegisterDaisySVGEditors;

implementation

uses
  System.Classes, DesignIntf, StrEdit;

type
  TDaisySVGProperty = class(TStringListProperty)
  protected
    function EditDialog: TStrEditDlg; override;
  end;

const
  CSVGFilter = 'SVG files (*.svg)|*.svg|All files (*.*)|*.*';
  CSVGProperties: array[0..4] of string = ('SVG', 'StartSVG', 'EndSVG', 'BadgeSVG', 'HintSVG');

function TDaisySVGProperty.EditDialog: TStrEditDlg;
begin
  Result := inherited EditDialog;
  Result.OpenDialog.Filter := CSVGFilter;
  Result.OpenDialog.DefaultExt := 'svg';
  Result.SaveDialog.Filter := CSVGFilter;
  Result.SaveDialog.DefaultExt := 'svg';
end;

procedure RegisterDaisySVGEditors;
var
  I: Integer;
begin
  // The property name is only honoured together with a component class, and the properties sit
  // on controls as well as on the TPersistent icon sources, so TPersistent is the class to use.
  for I := Low(CSVGProperties) to High(CSVGProperties) do
    RegisterPropertyEditor(TypeInfo(TStrings), TPersistent, CSVGProperties[I], TDaisySVGProperty);
end;

end.
