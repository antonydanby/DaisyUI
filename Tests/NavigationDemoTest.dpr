program NavigationDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
{$IFDEF NAVIGATION_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.MainMenu,
  Daisy.FMX.MenuPopup,
  MainFMX in '..\Demos\Demo-Navigation\MainFMX.pas',
{$ELSE}
  Vcl.Forms, Vcl.Graphics, Daisy.VCL.MainMenu,
  Daisy.VCL.MenuPopup,
  MainVCL in '..\Demos\Demo-Navigation\MainVCL.pas',
{$ENDIF}
  Daisy.Theme, Daisy.Menus;

type
{$IFDEF NAVIGATION_FMX}
  TMenuAccess = class(TDaisyFmxMainMenu);
  TTestPopup = TDaisyFmxMenuPopup;
{$ELSE}
  TMenuAccess = class(TDaisyMainMenu);
  TTestPopup = TDaisyMenuPopup;
{$ENDIF}
  TPopupAccess = class(TTestPopup);

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 10 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(10);
  end;
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure TestMenuAppearance;
var
  F: TPaletteDemoForm;
  Bitmap: TBitmap;
  Theme: TDaisyTheme;
  Background: TDaisyMainMenuBackground;
  Kind: TDaisyThemeKind;
  Copy: TMenuAccess;
  Stream: TMemoryStream;
  I, J: Integer;
  PopupFound, NestedFound: Boolean;
  Popup: TPopupAccess;
{$IFDEF NAVIGATION_FMX}
  Data: TBitmapData;
{$ENDIF}

  function ParentPixel(AY: Integer): TAlphaColor;
{$IFNDEF NAVIGATION_FMX}
  var
    Color: Cardinal;
{$ENDIF}
  begin
    Pump;
{$IFDEF NAVIGATION_FMX}
    Bitmap := F.pnlMenuParent.MakeScreenshot;
{$ELSE}
    Bitmap := TBitmap.Create;
    Bitmap.SetSize(F.pnlMenuParent.Width, F.pnlMenuParent.Height);
    F.pnlMenuParent.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
    try
{$IFDEF NAVIGATION_FMX}
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Cannot map main-menu screenshot');
      try
        Result := Data.GetPixel(800, AY);
      finally
        Bitmap.Unmap(Data);
      end;
{$ELSE}
      Color := Cardinal(ColorToRGB(Bitmap.Canvas.Pixels[800, AY]));
      Result := $FF000000 or ((Color and $FF) shl 16) or
        (Color and $FF00) or ((Color shr 16) and $FF);
{$ENDIF}
    finally
      Bitmap.Free;
    end;
  end;

begin
  F := TPaletteDemoForm.Create(nil);
  Stream := TMemoryStream.Create;
  Copy := TMenuAccess.Create(nil);
  try
    F.pcMain.ActivePage := F.tabMainmenu;
    F.Show;
    Pump;
    Check((F.ed_mmMain.Background = mbStandard) and F.ed_mmMain.Border,
      'Existing main-menu defaults changed');
    for Kind := dtLight to High(TDaisyThemeKind) do
    begin
      F.Styler.ApplyTheme(Kind);
      F.menuParentExample.ThemeKind := Kind;
      Theme := DaisyGetTheme(Kind);
      F.menuParentExample.Border := False;
      for Background := Low(TDaisyMainMenuBackground) to High(TDaisyMainMenuBackground) do
      begin
        F.selMenuBackground.ItemIndex := Ord(Background);
        F.MenuAppearanceChange(F.selMenuBackground);
        Check(F.ed_mmMain.Background = Background, 'Background selector did not apply');
        F.menuParentExample.Background := Background;
        case Background of
          mbStandard: Check(ParentPixel(20) = Theme.Base200, 'Standard must paint base-200');
          mbTheme: Check(ParentPixel(20) = Theme.Base100, 'Theme must paint base-100');
          mbParent: Check(ParentPixel(20) = $FFD9E4CF, 'Parent must paint the custom parent fill');
        end;
      end;
      F.menuParentExample.Background := mbTheme;
      F.menuParentExample.Border := True;
      Check(ParentPixel(0) <> ParentPixel(20), 'Top-level border was not painted');
      F.menuParentExample.Border := False;
      Check(ParentPixel(0) = ParentPixel(20), 'Border=False left a top-level border');
    end;
    F.chkMenuBorder.Checked := False;
    F.MenuAppearanceChange(F.chkMenuBorder);
    Check(not F.ed_mmMain.Border, 'Border checkbox did not apply');
    F.menuParentExample.Background := mbParent;
{$IFDEF NAVIGATION_FMX}
    F.pnlMenuParent.Fill.Color := $FF91B7D3;
{$ELSE}
    F.pnlMenuParent.Color := $00D3B791;
{$ENDIF}
    Check(ParentPixel(20) = $FF91B7D3, 'Parent background changes did not repaint');
{$IFDEF NAVIGATION_FMX}
    TMenuAccess(F.menuParentExample).MouseUp(TMouseButton.mbLeft, [], 20, 20);
{$ELSE}
    TMenuAccess(F.menuParentExample).MouseDown(TMouseButton.mbLeft, [], 20, 20);
{$ENDIF}
    Pump;
    PopupFound := False;
    NestedFound := False;
    for I := 0 to F.menuParentExample.ComponentCount - 1 do
      if F.menuParentExample.Components[I] is TTestPopup then
      begin
        PopupFound := True;
        Popup := TPopupAccess(F.menuParentExample.Components[I]);
        Check(Popup.DefaultStyleColors(dstNormal).Border <> 0,
          'Border=False removed the submenu border');
        Popup.MouseMove([], 30, 60);
        Pump;
        for J := 0 to Popup.ComponentCount - 1 do
          if Popup.Components[J] is TTestPopup then
          begin
            NestedFound := True;
            Check(TPopupAccess(Popup.Components[J]).DefaultStyleColors(dstNormal).Border <> 0,
              'Border=False removed the nested submenu border');
          end;
      end;
    Check(PopupFound, 'Borderless main menu did not open its submenu');
    Check(NestedFound, 'Borderless main menu did not open its nested submenu');
    F.menuParentExample.CloseUp;
    Stream.WriteComponent(F.menuParentExample);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check((Copy.Background = mbParent) and not Copy.Border,
      'Main-menu appearance did not survive streaming');
  finally
    Copy.Free;
    Stream.Free;
    F.Free;
  end;
end;

procedure TestPinnedDrawer;
var
  F: TPaletteDemoForm;

  procedure Pump;
  var
    I: Integer;
  begin
    for I := 1 to 10 do
    begin
      Application.ProcessMessages;
      Sleep(10);
    end;
  end;

  procedure ResizePanel(AWidth: Integer; APinned: Boolean);
  begin
    F.ClientWidth := F.ClientWidth + AWidth - Round(F.b4_pnlDrawerPinned.Width);
    Pump;
    Check(Abs(F.b4_pnlDrawerPinned.Width - AWidth) < 1,
      'Pinned example must follow window resizing');
    Check(F.b4_drwPinned.Pinned = APinned, 'Incorrect pin state at threshold');
    Check(Abs(F.b4_drwPinned.Progress - Ord(APinned)) < 0.01,
      'Drawer visibility must follow pin state');
  end;

begin
  F := TPaletteDemoForm.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabDrawer;
    F.b4_drwPinned.Animated := False;
    F.b4_drwPinned.CloseDrawer;
    Pump;
    Check(F.b4_pnlDrawerPinned.Width < F.tabDrawer.Width,
      'Pinned example must fit inside the Drawer tab');
    Check(Abs(F.b4_pnlDrawerPinned.Width - (F.tabDrawer.Width - 32)) < 1,
      'Pinned example must retain its side margins');
    ResizePanel(900, True);
    ResizePanel(899, False);
    Check(Abs(F.b4_pnlPinnedPage.Width - F.b4_pnlDrawerPinned.Width) < 1,
      Format('Unpinned drawer must not reserve page space (page %.1f, panel %.1f)',
        [Double(F.b4_pnlPinnedPage.Width), Double(F.b4_pnlDrawerPinned.Width)]));
    F.b4_PinnedToggleClick(F.b4_btnPinnedToggle);
    Pump;
    Check(F.b4_drwPinned.Open and (F.b4_drwPinned.Progress > 0.99),
      'Menu button must open the unpinned overlay');
    F.b4_DrawerMenuItemClick(F.b4_mnDrawerPinned,
      F.b4_mnDrawerPinned.Items[0]);
    Pump;
    Check(not F.b4_drwPinned.Open and (F.b4_drwPinned.Progress < 0.01),
      'Choosing a menu item must close the overlay');
    ResizePanel(700, False);
    ResizePanel(901, True);
    Check(F.b4_pnlPinnedPage.Width < F.b4_pnlDrawerPinned.Width,
      'Repinned drawer must reserve page space');
    ResizePanel(1326, True);
    F.ClientWidth := F.ClientWidth + 899 - Round(F.b4_pnlDrawerPinned.Width);
  finally
    F.Free;
  end;
  Application.ProcessMessages;
end;

begin
  try
    Application.Initialize;
    TestMenuAppearance;
    TestPinnedDrawer;
    Writeln('Navigation demo appearance and drawer checks passed.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
