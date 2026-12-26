program NavigationDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
{$IFDEF NAVIGATION_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.MainMenu, Daisy.FMX.Menu,
  Daisy.FMX.MenuPopup,
  MainFMX in '..\Demos\Demo-Navigation\MainFMX.pas',
{$ELSE}
  Vcl.Forms, Vcl.Graphics, Daisy.VCL.MainMenu, Daisy.VCL.Menu,
  Daisy.VCL.MenuPopup,
  MainVCL in '..\Demos\Demo-Navigation\MainVCL.pas',
{$ENDIF}
  Daisy.Theme, Daisy.Menus;

type
{$IFDEF NAVIGATION_FMX}
  TMenuAccess = class(TDaisyFmxMainMenu);
  TTestPopup = TDaisyFmxMenuPopup;
  TSidebarMenu = TDaisyFmxMenu;
{$ELSE}
  TMenuAccess = class(TDaisyMainMenu);
  TTestPopup = TDaisyMenuPopup;
  TSidebarMenu = TDaisyMenu;
{$ENDIF}
  TPopupAccess = class(TTestPopup);
  TSidebarAccess = class(TSidebarMenu);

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
  Background: TDaisyBackground;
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
    Check((F.ed_mmMain.Background = dbBase200) and F.ed_mmMain.Border,
      'Existing main-menu defaults changed');
    for Kind := dtLight to High(TDaisyThemeKind) do
    begin
      F.Styler.ApplyTheme(Kind);
      F.menuParentExample.ThemeKind := Kind;
      Theme := DaisyGetTheme(Kind);
      F.menuParentExample.Border := False;
      for Background := Low(TDaisyBackground) to High(TDaisyBackground) do
      begin
        F.selMenuBackground.ItemIndex := Ord(Background);
        F.MenuAppearanceChange(F.selMenuBackground);
        Check(F.ed_mmMain.Background = Background, 'Background selector did not apply');
        F.menuParentExample.Background := Background;
        Check(ParentPixel(20) = DaisyBaseColor(Theme, Background),
          'Main-menu background did not paint the selected base colour');
      end;
      F.menuParentExample.Background := dbBase100;
      F.menuParentExample.Border := True;
      Check(ParentPixel(0) <> ParentPixel(20), 'Top-level border was not painted');
      F.menuParentExample.Border := False;
      Check(ParentPixel(0) = ParentPixel(20), 'Border=False left a top-level border');
    end;
    F.chkMenuBorder.Checked := False;
    F.MenuAppearanceChange(F.chkMenuBorder);
    Check(not F.ed_mmMain.Border, 'Border checkbox did not apply');
    F.menuParentExample.Background := dbBase300;
{$IFDEF NAVIGATION_FMX}
    F.pnlMenuParent.Fill.Color := $FF91B7D3;
{$ELSE}
    F.pnlMenuParent.Background := dbBase100;
{$ENDIF}
    Check(ParentPixel(20) = Theme.Base300,
      'Main-menu background should not change with the parent fill');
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
    Check((Copy.Background = dbBase300) and not Copy.Border,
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

procedure TestSidebarIconsOnly;
var
  F: TPaletteDemoForm;
  Expanded, Collapsed: TSidebarMenu;
  I: Integer;
begin
  F := TPaletteDemoForm.Create(nil);
  Expanded := TSidebarMenu.Create(nil);
  Collapsed := TSidebarMenu.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabMenu;
    F.tabMenuPages.ActivePage := F.tabMenuExample3;
    F.sb_drwSidebar.Animated := False;
    Pump;
    Expanded.Items.Assign(F.sb_mnSidebar.Items);
    Collapsed.Items.Assign(F.sb_mnSidebar.Items);
    for I := 0 to Collapsed.Items.Count - 1 do
      Collapsed.Items[I].Expanded := False;
    Check(Expanded.Items[1].Expanded and Expanded.Items[2].Expanded,
      'The sidebar demo must start with Projects and Team expanded');
    Check(Expanded.Height > Collapsed.Height, 'Expanded items must show their children in place');

    Expanded.IconsOnly := True;
    Collapsed.IconsOnly := True;
    Check(Expanded.Height = Collapsed.Height,
      'An icons-only menu must show top-level rows only, whatever is Expanded');
    Check(Expanded.Items[1].Expanded and Expanded.Items[2].Expanded,
      'Icons-only must not change the Expanded state');

    Expanded.IconsOnly := False;
    Check(Expanded.Height > Collapsed.Height, 'Leaving icons-only must restore the expanded rows');

    F.sb_ToggleClick(F.sb_btnToggle);
    Pump;
    Check(F.sb_mnSidebar.IconsOnly, 'Collapsing the sidebar must switch the menu to icons only');
    Check(F.sb_mnSidebar.Items[1].Expanded, 'The sidebar demo must keep its Expanded state');
    F.sb_ToggleClick(F.sb_btnToggle);
    Pump;
    Check(not F.sb_mnSidebar.IconsOnly, 'Expanding the sidebar must show the captions again');
  finally
    Collapsed.Free;
    Expanded.Free;
    F.Free;
  end;
  Application.ProcessMessages;
end;

// Opens the flyout of the second row and returns its width (0 when none opened)
function FlyoutWidth(AMenu: TSidebarMenu): Integer;
var
  I: Integer;
  LY: Single;
begin
  Result := 0;
  LY := 60;
{$IFDEF NAVIGATION_FMX}
  TSidebarAccess(AMenu).MouseUp(TMouseButton.mbLeft, [], 20, LY);
{$ELSE}
  TSidebarAccess(AMenu).MouseDown(TMouseButton.mbLeft, [], 20, Round(LY));
{$ENDIF}
  Pump;
  for I := 0 to AMenu.ComponentCount - 1 do
    if AMenu.Components[I] is TTestPopup then
      Result := Round(TTestPopup(AMenu.Components[I]).Width);
  AMenu.CloseUp;
  TThread.Sleep(350); // the menu ignores a click right after it closes
  Pump;
end;

procedure TestDrawerIconsFlyout;
var
  F: TPaletteDemoForm;
  TextWidth, IconWidth: Integer;
begin
  F := TPaletteDemoForm.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabMenu;
    F.tabMenuPages.ActivePage := F.tabMenuExample4;
    F.di_drwSidebar.Animated := False;
    Pump;
    F.di_ToggleClick(F.di_btnToggle);
    Pump;
    Check(F.di_mnSidebar.IconsOnly, 'Collapsing the drawer must switch the menu to icons only');
    TextWidth := FlyoutWidth(F.di_mnSidebar);
    Check(TextWidth > 0, 'The icons-only menu did not open its flyout');
    F.di_FlyoutClick(F.di_btnFlyout);
    Check(F.di_mnSidebar.FlyoutIconsOnly, 'The flyout button must turn on icons-only flyouts');
    IconWidth := FlyoutWidth(F.di_mnSidebar);
    Check(IconWidth > 0, 'The icons-only flyout did not open');
    Check(IconWidth < TextWidth, 'An icons-only flyout must be narrower than a text one');
    F.di_FlyoutClick(F.di_btnFlyout);
    Check(FlyoutWidth(F.di_mnSidebar) = TextWidth,
      'Turning icons-only flyouts off must restore the text flyout');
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
    TestSidebarIconsOnly;
    TestDrawerIconsFlyout;
    Writeln('Navigation demo appearance, drawer, sidebar and icon flyout checks passed.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
