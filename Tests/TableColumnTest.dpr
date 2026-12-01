program TableColumnTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
{$IFDEF TABLE_FMX}
  FMX.Forms, FMX.Types, FMX.Controls, FMX.Graphics, Daisy.FMX.Table,
{$ELSE}
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Daisy.VCL.Table,
{$ENDIF}
  Daisy.Theme, Daisy.Widgets, Daisy.Tables;

type
{$IFDEF TABLE_FMX}
  TTableProbe = class(TDaisyFmxTable)
{$ELSE}
  TTableProbe = class(TDaisyTable)
{$ENDIF}
  public
    procedure ClickAt(X, Y: Integer);
    procedure HoverAt(X, Y: Integer);
    function Pixels(ATop, AHeight: Integer): TBytes;
  end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure TTableProbe.ClickAt(X, Y: Integer);
begin
  MouseUp(TMouseButton.mbLeft, [], X, Y);
end;

procedure TTableProbe.HoverAt(X, Y: Integer);
begin
  MouseMove([], X, Y);
end;

function TTableProbe.Pixels(ATop, AHeight: Integer): TBytes;
var
  LBitmap: TBitmap;
{$IFDEF TABLE_FMX}
  LData: TBitmapData;
{$ENDIF}
  X, Y, I: Integer;
  LColor: Cardinal;
begin
  SetLength(Result, Round(Width) * AHeight * SizeOf(LColor));
{$IFDEF TABLE_FMX}
  LBitmap := MakeScreenshot;
{$ELSE}
  LBitmap := TBitmap.Create;
  LBitmap.SetSize(Width, Height);
  PaintTo(LBitmap.Canvas, 0, 0);
{$ENDIF}
  try
{$IFDEF TABLE_FMX}
    Check(LBitmap.Map(TMapAccess.Read, LData), 'Cannot map table screenshot');
    try
{$ENDIF}
      I := 0;
      for Y := ATop to ATop + AHeight - 1 do
        for X := 0 to Round(Width) - 1 do
        begin
{$IFDEF TABLE_FMX}
          LColor := LData.GetPixel(X, Y);
{$ELSE}
          LColor := ColorToRGB(LBitmap.Canvas.Pixels[X, Y]);
{$ENDIF}
          System.Move(LColor, Result[I], SizeOf(LColor));
          Inc(I, SizeOf(LColor));
        end;
{$IFDEF TABLE_FMX}
    finally
      LBitmap.Unmap(LData);
    end;
{$ENDIF}
  finally
    LBitmap.Free;
  end;
end;

function SamePixels(const A, B: TBytes): Boolean;
begin
  Result := (Length(A) = Length(B)) and CompareMem(A, B, Length(A));
end;

procedure TestColumn(AForm: TForm);
var
  LTable, LCopy: TTableProbe;
  LColumn: TDaisyTableColumn;
  LStream: TMemoryStream;
  LHeader, LFooter, LBody, LCaption: TBytes;
  H: Integer;
begin
  LTable := TTableProbe.Create(AForm);
  LCopy := TTableProbe.Create(nil);
  LStream := TMemoryStream.Create;
  try
    LTable.Parent := AForm;
    LTable.Width := 200;
    LTable.Columns.Clear;
    LTable.Rows.Clear;
    LColumn := LTable.Columns.Add;
    LColumn.Caption := 'Favorite';
    LColumn.Kind := ckCheckbox;
    LColumn.Alignment := taCenter;
    LTable.Rows.Add;
    LTable.Rows.Add;
    H := Round(LTable.Height / 3);
    LTable.ShowFooter := True;
    Check(not LColumn.UseCaption, 'Legacy columns must retain the default checkbox heading');
    LHeader := LTable.Pixels(0, H);
    LFooter := LTable.Pixels(3 * H, H);
    LBody := LTable.Pixels(H, 2 * H);
    LTable.HoverAt(100, H div 2);
    Check(LTable.Cursor = crHandPoint, 'Default checkbox heading must remain interactive');
    LTable.ClickAt(100, H div 2);
    Check(LTable.Rows[0].Checked and LTable.Rows[1].Checked, 'Default heading must select all');
    LTable.ClickAt(100, H div 2);
    Check(not LTable.Rows[0].Checked and not LTable.Rows[1].Checked, 'Default heading must clear all');

    LColumn.UseCaption := True;
    LCaption := LTable.Pixels(0, H);
    Check(not SamePixels(LHeader, LCaption), 'UseCaption must replace the drawn heading');
    Check(not SamePixels(LFooter, LTable.Pixels(3 * H, H)),
      'UseCaption must also replace the repeated footer heading');
    Check(SamePixels(LBody, LTable.Pixels(H, 2 * H)), 'UseCaption must not change row checkboxes');
    LColumn.Caption := '';
    Check(not SamePixels(LCaption, LTable.Pixels(0, H)), 'Caption mode must actually draw the caption text');
    LTable.HoverAt(100, H div 2);
    Check(LTable.Cursor = crDefault, 'Caption headings must not advertise select-all');
    LTable.ClickAt(100, H div 2);
    Check(not LTable.Rows[0].Checked and not LTable.Rows[1].Checked,
      'Even an empty caption must not leave an invisible select-all checkbox');
    LTable.ClickAt(100, H + H div 2);
    Check(LTable.Rows[0].Checked and not LTable.Rows[1].Checked,
      'Row checkbox must still toggle independently');

    LColumn.Caption := 'Favorite';
    LCopy.Columns.Assign(LTable.Columns);
    Check(LCopy.Columns[0].UseCaption, 'Assign must copy UseCaption=True');
    LStream.WriteComponent(LTable);
    LStream.Position := 0;
    LCopy.Columns[0].UseCaption := False;
    LStream.ReadComponent(LCopy);
    Check(LCopy.Columns[0].UseCaption and (LCopy.Columns[0].Caption = 'Favorite'),
      'UseCaption must survive component streaming');
    LColumn.UseCaption := False;
    LCopy.Columns.Assign(LTable.Columns);
    Check(not LCopy.Columns[0].UseCaption, 'Assign must also restore UseCaption=False');
    Check(SamePixels(LHeader, LTable.Pixels(0, H)),
      'Resetting UseCaption must restore the checkbox heading');
  finally
    LStream.Free;
    LCopy.Free;
    LTable.Free;
  end;
end;

var
  LForm: TForm;
begin
  try
    Application.Initialize;
    LForm := TForm.CreateNew(nil);
    try
      LForm.Show;
      Application.ProcessMessages;
      TestColumn(LForm);
    finally
      LForm.Free;
    end;
    Writeln('PASS: table caption rendering, checkbox interaction, assignment and streaming');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
