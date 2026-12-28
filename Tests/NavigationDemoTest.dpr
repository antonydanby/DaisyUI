program NavigationDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, Winapi.Windows, Winapi.Messages,
{$IFDEF NAVIGATION_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.MainMenu, Daisy.FMX.Menu,
  Daisy.FMX.MenuPopup, Daisy.FMX.Dock,
  MainFMX in '..\Demos\Demo-Navigation\MainFMX.pas',
{$ELSE}
  Vcl.Forms, Vcl.Graphics, Daisy.VCL.MainMenu, Daisy.VCL.Menu,
  Daisy.VCL.MenuPopup, Daisy.VCL.Dock,
  MainVCL in '..\Demos\Demo-Navigation\MainVCL.pas',
{$ENDIF}
  Daisy.Theme, Daisy.Menus, Daisy.Navigation;

type
{$IFDEF NAVIGATION_FMX}
  TMenuAccess = class(TDaisyFmxMainMenu);
  TTestPopup = TDaisyFmxMenuPopup;
  TSidebarMenu = TDaisyFmxMenu;
  TTestDock = TDaisyFmxDock;
{$ELSE}
  TMenuAccess = class(TDaisyMainMenu);
  TTestPopup = TDaisyMenuPopup;
  TSidebarMenu = TDaisyMenu;
  TTestDock = TDaisyDock;
{$ENDIF}
  TPopupAccess = class(TTestPopup);
  TSidebarAccess = class(TSidebarMenu);
  TDockAccess = class(TTestDock);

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

// Clicks the dock at (X, Y), and returns the flyout's width and where it sits, both as the dock
// and the flyout rectangle in one coordinate space (0 width when no flyout opened)
function OpenDockFlyout(ADock: TTestDock; X, Y: Integer; out ADockRect, APopRect: TRectF): Integer;
var
  I: Integer;
  LPopup: TTestPopup;
{$IFNDEF NAVIGATION_FMX}
  LOrigin: TPoint;
{$ENDIF}
begin
  Result := 0;
  APopRect := TRectF.Empty;
  TDockAccess(ADock).MouseUp(TMouseButton.mbLeft, [], X, Y);
  Pump;
{$IFDEF NAVIGATION_FMX}
  ADockRect := ADock.AbsoluteRect;
{$ELSE}
  LOrigin := ADock.ClientToScreen(Point(0, 0));
  ADockRect := RectF(LOrigin.X, LOrigin.Y, LOrigin.X + ADock.Width, LOrigin.Y + ADock.Height);
{$ENDIF}
  for I := 0 to ADock.ComponentCount - 1 do
    if ADock.Components[I] is TTestPopup then
    begin
      LPopup := TTestPopup(ADock.Components[I]);
      if LPopup.IsOpen then
      begin
{$IFDEF NAVIGATION_FMX}
        APopRect := RectF(LPopup.Position.X, LPopup.Position.Y, LPopup.Position.X + LPopup.Width,
          LPopup.Position.Y + LPopup.Height);
{$ELSE}
        APopRect := RectF(LPopup.Left, LPopup.Top, LPopup.Left + LPopup.Width,
          LPopup.Top + LPopup.Height);
{$ENDIF}
        Result := Round(LPopup.Width);
      end;
    end;
end;

procedure CloseDockFlyout(ADock: TTestDock);
begin
  ADock.CloseUp;
  TThread.Sleep(350); // the dock ignores a click right after the flyout closes
  Pump;
end;

procedure TestDockSubMenus;
var
  F: TPaletteDemoForm;
  LDock, LPop: TRectF;
  LText, LIcons: Integer;
  LPopup: TTestPopup;
  I: Integer;
begin
  F := TPaletteDemoForm.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabDock;
    F.tabDockPages.ActivePage := F.tabDockSubMenus;
    Pump;

    LText := OpenDockFlyout(F.sm_dockLeftExp, 32, 40, LDock, LPop);
    Check(LText > 0, 'A left dock did not open its flyout');
    Check(LPop.Left >= LDock.Right - 1, 'A left dock must open its flyout to the right');
    CloseDockFlyout(F.sm_dockLeftExp);

    Check(OpenDockFlyout(F.sm_dockRightExp, 32, 40, LDock, LPop) > 0,
      'A right dock did not open its flyout');
    Check(LPop.Right <= LDock.Left + 1, 'A right dock must open its flyout to the left');
    CloseDockFlyout(F.sm_dockRightExp);

    Check(OpenDockFlyout(F.sm_dockTop, 40, 32, LDock, LPop) > 0,
      'A top dock did not open its flyout');
    Check(LPop.Top >= LDock.Bottom - 1, 'A top dock must open its flyout under the dock');
    CloseDockFlyout(F.sm_dockTop);

    Check(OpenDockFlyout(F.sm_dockBottom, 70, 32, LDock, LPop) > 0,
      'A bottom dock did not open its flyout');
    Check(LPop.Bottom <= LDock.Top + 1, 'A bottom dock must open its flyout above the dock');
    CloseDockFlyout(F.sm_dockBottom);

    // a collapsed dock gets an icons-only flyout, and an expanded one icons and captions
    LIcons := OpenDockFlyout(F.sm_dockLeftCol, 24, Round(F.sm_dockLeftCol.Height) - 40, LDock, LPop);
    Check(LIcons > 0, 'A collapsed dock did not open its flyout');
    Check(LIcons < LText, 'A collapsed dock must open an icons-only flyout');
    CloseDockFlyout(F.sm_dockLeftCol);
    F.sm_dockLeftCol.VisibleState := vsExpanded;
    Pump;
    Check(OpenDockFlyout(F.sm_dockLeftCol, 32, Round(F.sm_dockLeftCol.Height) - 40, LDock,
      LPop) = LText, 'Expanding a dock must give its flyout icons and captions again');
    CloseDockFlyout(F.sm_dockLeftCol);

    // choosing a flyout item selects the dock item it belongs to and reports it
    OpenDockFlyout(F.sm_dockLeftExp, 32, 100, LDock, LPop);
    LPopup := nil;
    for I := 0 to F.sm_dockLeftExp.ComponentCount - 1 do
      if F.sm_dockLeftExp.Components[I] is TTestPopup then
        LPopup := TTestPopup(F.sm_dockLeftExp.Components[I]);
    Check(LPopup <> nil, 'The second dock item did not open its flyout');
    Check(not LPopup.ShowSubMenuMark, 'A dock flyout must not show sub-menu arrows');
    LPopup.OnItemClick(LPopup, F.sm_dockLeftExp.Items[1].Items[0]);
    Check(F.sm_dockLeftExp.ItemIndex = 1, 'A flyout item must select its dock item');
    CloseDockFlyout(F.sm_dockLeftExp);

    // an item may hold sub-items that are all hidden; it then behaves as a plain item
    F.sm_dockLeftExp.Items[2].Items.Add.Visible := False;
    Check(not F.sm_dockLeftExp.Items[2].HasSubMenu, 'Hidden sub-items must not make a sub-menu');
  finally
    F.Free;
  end;
  Application.ProcessMessages;
end;

procedure ClickDock(ADock: TTestDock; X, Y: Integer);
begin
{$IFDEF NAVIGATION_FMX}
  TDockAccess(ADock).MouseUp(TMouseButton.mbLeft, [], X, Y);
{$ELSE}
  // a real mouse message, so the control's own right-to-left mirroring is exercised
  ADock.Perform(WM_LBUTTONUP, 0, MakeLong(X, Y));
{$ENDIF}
end;

procedure TestDockRtlToggle;
var
  F: TPaletteDemoForm;
  LDock: TTestDock;
  LX: Integer;
begin
  F := TPaletteDemoForm.Create(nil);
  try
    F.Show;
    F.pcMain.ActivePage := F.tabDock;
    F.tabDockPages.ActivePage := F.tabDockSubMenus;
    Pump;
    LDock := F.sm_dockLeftExp;
    LDock.BiDiMode := bdRightToLeft;
    Pump;
    // a left dock is mirrored to the right, so its inner-edge toggle is at the physical right
    LX := Round(LDock.Width) - 8;
    ClickDock(LDock, LX, 12);
    ClickDock(LDock, LX, Round(LDock.Height) - 12);
    Check(LDock.VisibleState = vsCollapsed, 'The dock toggle did not collapse the dock in RTL');
    ClickDock(LDock, Round(LDock.Width) div 2, 12);
    ClickDock(LDock, Round(LDock.Width) div 2, Round(LDock.Height) - 12);
    Check(LDock.VisibleState = vsExpanded, 'The dock toggle did not expand the dock in RTL');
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
    TestDockSubMenus;
    TestDockRtlToggle;
    Writeln('Navigation demo appearance, drawer, sidebar, icon flyout and dock sub-menu checks passed.');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
