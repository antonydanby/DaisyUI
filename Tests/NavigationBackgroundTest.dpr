program NavigationBackgroundTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.UITypes, System.TypInfo,
{$IFDEF NAVIGATION_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.Control, Daisy.FMX.Dock, Daisy.FMX.Menu,
  Daisy.FMX.MainMenu, Daisy.FMX.Pagination,
{$ELSE}
  Vcl.Forms, Vcl.Graphics, Daisy.VCL.Control, Daisy.VCL.Dock, Daisy.VCL.Menu,
  Daisy.VCL.MainMenu, Daisy.VCL.Pagination,
{$ENDIF}
  Daisy.Theme;

type
{$IFDEF NAVIGATION_FMX}
  TDockProbe = class(TDaisyFmxDock);
  TMenuProbe = class(TDaisyFmxMenu);
  TMainMenuProbe = class(TDaisyFmxMainMenu);
  TPaginationProbe = class(TDaisyFmxPagination);
{$ELSE}
  TDockProbe = class(TDaisyDock);
  TMenuProbe = class(TDaisyMenu);
  TMainMenuProbe = class(TDaisyMainMenu);
  TPaginationProbe = class(TDaisyPagination);
{$ENDIF}

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

function ControlPixel(AControl: TDaisyControl; X, Y: Integer): Cardinal;
var
  LBitmap: TBitmap;
{$IFDEF NAVIGATION_FMX}
  LData: TBitmapData;
{$ENDIF}
begin
  Application.ProcessMessages;
{$IFDEF NAVIGATION_FMX}
  LBitmap := AControl.MakeScreenshot;
{$ELSE}
  LBitmap := TBitmap.Create;
  LBitmap.SetSize(AControl.Width, AControl.Height);
  AControl.PaintTo(LBitmap.Canvas, 0, 0);
{$ENDIF}
  try
{$IFDEF NAVIGATION_FMX}
    Check(LBitmap.Map(TMapAccess.Read, LData), 'Cannot map menu screenshot');
    try
      Result := LData.GetPixel(X, Y) and $FFFFFF;
    finally
      LBitmap.Unmap(LData);
    end;
{$ELSE}
    Result := ColorToRGB(LBitmap.Canvas.Pixels[X, Y]) and $FFFFFF;
{$ENDIF}
  finally
    LBitmap.Free;
  end;
end;

function ExpectedPixel(AColor: TAlphaColor): Cardinal;
begin
{$IFDEF NAVIGATION_FMX}
  Result := Cardinal(AColor) and $FFFFFF;
{$ELSE}
  Result := ((Cardinal(AColor) and $FF) shl 16) or (Cardinal(AColor) and $FF00) or
    ((Cardinal(AColor) shr 16) and $FF);
{$ENDIF}
end;

procedure CheckStreaming(AControl: TComponent; ABackground: TDaisyBackground);
var
  LCopy: TComponent;
  LStream: TMemoryStream;
begin
  LCopy := TComponentClass(AControl.ClassType).Create(nil);
  LStream := TMemoryStream.Create;
  try
    SetOrdProp(AControl, 'Background', Ord(ABackground));
    LStream.WriteComponent(AControl);
    LStream.Position := 0;
    LStream.ReadComponent(LCopy);
    Check(GetOrdProp(LCopy, 'Background') = Ord(ABackground),
      AControl.ClassName + ' background did not stream');
  finally
    LStream.Free;
    LCopy.Free;
  end;
end;

procedure CheckPaginationBorderStreaming(APagination: TPaginationProbe);
var
  LCopy: TPaginationProbe;
  LStream: TMemoryStream;
  LText: TStringStream;
  LBordered: Boolean;
begin
  LStream := TMemoryStream.Create;
  LText := TStringStream.Create;
  try
    for LBordered in [False, True] do
    begin
      APagination.Bordered := LBordered;
      LStream.Size := 0;
      LStream.Position := 0;
      LStream.WriteComponent(APagination);
      LStream.Position := 0;
      LText.Size := 0;
      LText.Position := 0;
      ObjectBinaryToText(LStream, LText);
      Check((Pos('  Bordered = ', LText.DataString) <> 0) = not LBordered,
        'Pagination border default streaming is incorrect');
      LCopy := TPaginationProbe.Create(nil);
      try
        LStream.Position := 0;
        LStream.ReadComponent(LCopy);
        Check(LCopy.Bordered = LBordered, 'Pagination border did not round-trip');
      finally
        LCopy.Free;
      end;
    end;
  finally
    LText.Free;
    LStream.Free;
  end;
end;

procedure TestBackgrounds(AForm: TForm);
var
  LDock: TDockProbe;
  LMenu: TMenuProbe;
  LMainMenu: TMainMenuProbe;
  LPagination: TPaginationProbe;
  LTheme: TDaisyTheme;
  LBackground: TDaisyBackground;
  LKind: TDaisyThemeKind;
  LFill: TAlphaColor;
  LBorderedPixel, LUnborderedPixel, LCellEdgePixel: Cardinal;
  LJoined: Boolean;
  LStyle: TDaisyStyle;
begin
  LDock := TDockProbe.Create(AForm);
  LMenu := TMenuProbe.Create(AForm);
  LMainMenu := TMainMenuProbe.Create(AForm);
  LPagination := TPaginationProbe.Create(AForm);
  try
    Check((LDock.Background = dbBase100) and (LMenu.Background = dbBase100) and
      (LPagination.Background = dbBase100), 'New backgrounds must default to Base-100');
    Check(LMainMenu.Background = dbBase200, 'Main menu must retain its Base-200 default');
    Check(LPagination.Bordered and (GetPropInfo(LPagination.ClassInfo, 'Bordered') <> nil),
      'Pagination border must be published and default to True');
    Check((GetPropInfo(LDock.ClassInfo, 'Background') <> nil) and
      (GetPropInfo(LMenu.ClassInfo, 'Background') <> nil) and
      (GetPropInfo(LMainMenu.ClassInfo, 'Background') <> nil) and
      (GetPropInfo(LPagination.ClassInfo, 'Background') <> nil),
      'Background must be published');
    LMenu.Parent := AForm;
    LMenu.AutoFit := False;
    LMenu.Items.Clear;
    LMenu.SetBounds(0, 0, 200, 80);
    LPagination.Parent := AForm;
    LPagination.SetBounds(0, 100, 280, 40);
    for LKind in [dtLight, dtDark] do
    begin
      LDock.ThemeKind := LKind;
      LMenu.ThemeKind := LKind;
      LMainMenu.ThemeKind := LKind;
      LPagination.ThemeKind := LKind;
      LTheme := LMenu.Theme;
      for LBackground := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        LFill := DaisyBaseColor(LTheme, LBackground);
        LDock.Background := LBackground;
        LMenu.Background := LBackground;
        LMainMenu.Background := LBackground;
        LPagination.Background := LBackground;
        Check(LDock.DefaultStyleColors(dstNormal).Background = LFill, 'Wrong dock background');
        Check(LMainMenu.DefaultStyleColors(dstNormal).Background = LFill, 'Wrong main-menu background');
        Check(LPagination.DefaultStyleColors(dstNormal).Background = LFill, 'Wrong pagination background');
        LMenu.Bordered := True;
        Check(LMenu.DefaultStyleColors(dstNormal).Background = LFill, 'Wrong menu background');
        LBorderedPixel := ControlPixel(LMenu, 100, 0);
        LMenu.Bordered := False;
        Check(LMenu.DefaultStyleColors(dstNormal).Background = LFill, 'Border changed menu background');
        LUnborderedPixel := ControlPixel(LMenu, 100, 0);
        Check(LBorderedPixel <> LUnborderedPixel, 'Menu border was not painted');
        Check(ControlPixel(LPagination, 100, 8) = ExpectedPixel(LFill),
          'Pagination button did not paint the selected background');
        Check(ControlPixel(LPagination, 60, 8) <> ExpectedPixel(LFill),
          'Pagination active page is not distinguishable');
        LPagination.PageCount := 3;
        for LStyle in [dsSolid, dsOutline] do
        begin
          LPagination.Style := LStyle;
          for LJoined in [False, True] do
          begin
            LPagination.Joined := LJoined;
            LPagination.Bordered := True;
            LBorderedPixel := ControlPixel(LPagination, 260, 0);
            LCellEdgePixel := ControlPixel(LPagination, 100, 0);
            LPagination.Bordered := False;
            LUnborderedPixel := ControlPixel(LPagination, 260, 0);
            Check(LBorderedPixel <> LUnborderedPixel,
              Format('Pagination outer border was not painted (theme %d, background %d, style %d, joined %d)',
                [Ord(LKind), Ord(LBackground), Ord(LStyle), Ord(LJoined)]));
            if LStyle = dsSolid then
              Check(LCellEdgePixel <> ControlPixel(LPagination, 100, 0),
                'Pagination buttons covered the outer border');
            Check(LPagination.DefaultStyleColors(dstNormal).Background = LFill,
              'Pagination border changed its background');
          end;
        end;
        LPagination.Style := dsSolid;
        LPagination.Joined := True;
        LPagination.PageCount := 10;
      end;
    end;
    LPagination.ShowPageNumbers := False;
    LPagination.ShowPrevNext := False;
    LPagination.Bordered := True;
    LBorderedPixel := ControlPixel(LPagination, 100, 0);
    LPagination.Bordered := False;
    Check(LBorderedPixel <> ControlPixel(LPagination, 100, 0),
      'Empty pagination outer border was not painted');
    CheckStreaming(LDock, dbBase300);
    CheckStreaming(LMenu, dbBase300);
    CheckStreaming(LMainMenu, dbBase100);
    CheckStreaming(LMainMenu, dbBase300);
    CheckStreaming(LPagination, dbBase300);
    CheckPaginationBorderStreaming(LPagination);
  finally
    LPagination.Free;
    LMainMenu.Free;
    LMenu.Free;
    LDock.Free;
  end;
end;

var
  LForm: TForm;
begin
  try
    Application.Initialize;
    LForm := TForm.CreateNew(nil);
    try
      LForm.ClientWidth := 300;
      LForm.ClientHeight := 200;
      LForm.Show;
      Application.ProcessMessages;
      TestBackgrounds(LForm);
    finally
      LForm.Free;
    end;
    Writeln('PASS: navigation backgrounds, border and streaming');
  except
    on E: Exception do
    begin
      Writeln('FAIL: ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
