unit MainVCL;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.StrUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.ActnList, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Daisy.Theme,
  Daisy.VCL.Control, Daisy.VCL.Button, Daisy.VCL.Panel, Daisy.VCL.Card, Daisy.VCL.Alert, Daisy.VCL.Select,
  Daisy.VCL.FormStyler, Daisy.VCL.PageControl, Daisy.VCL.CheckBox, Daisy.VCL.TextInput, Daisy.VCL.Indicator,
  Daisy.VCL.FieldSet, Daisy.VCL.Swap, Daisy.VCL.Stack, Daisy.VCL.ThemeController, System.Actions,
  Daisy.Navigation, Daisy.VCL.Breadcrumbs, Daisy.VCL.Dock, Daisy.VCL.Link, Daisy.VCL.Pagination,
  Daisy.VCL.Steps, Daisy.VCL.Badge, Daisy.VCL.Toggle, Daisy.VCL.TitleBarPanel, Vcl.TitleBarCtrls,
  Daisy.Widgets, Daisy.VCL.Chat, Daisy.VCL.Countdown, Daisy.VCL.List, Daisy.VCL.Stat, Daisy.VCL.Labels,
  Daisy.VCL.Progress, Daisy.VCL.RadialProgress, Daisy.Menus, Daisy.VCL.Menu, Daisy.VCL.Drawer,
  Daisy.VCL.MenuPopup, Vcl.ExtCtrls, Daisy.TextEdit, Daisy.VCL.TextArea, Daisy.VCL.MainMenu,
  Daisy.VCL.PopupMenu, Daisy.Calendars, Daisy.VCL.Calendar, Daisy.VCL.DatePicker, Daisy.VCL.Radio,
  System.Types;

type
  TPaletteDemoForm = class(TForm)
    header: TDaisyPanel;
    selTheme: TDaisySelect;
    chkTitleBar: TDaisyCheckBox;
    themeCtl: TDaisyThemeController;
    chkRTL: TDaisyCheckBox;
    lblStatusLine: TDaisyLabel;
    pcMain: TDaisyPageControl;
    tabBreadcrumbs: TDaisyTabSheet;
    b1_lblNavCrumbs: TLabel;
    b1_lblCrumbsScroll: TLabel;
    b1_crumbsIcons: TDaisyBreadcrumbs;
    b1_crumbsSlash: TDaisyBreadcrumbs;
    b1_crumbsScroll: TDaisyBreadcrumbs;
    tabDock: TDaisyTabSheet;
    tabDockPages: TDaisyPageControl;
    tabDockMain: TDaisyTabSheet;
    tabDockSubMenus: TDaisyTabSheet;
    sm_lblTitle: TLabel;
    sm_lblHint: TLabel;
    sm_lblTop: TLabel;
    sm_lblTopRtl: TLabel;
    sm_lblBottom: TLabel;
    sm_lblResult: TLabel;
    sm_lblCollapse: TLabel;
    sm_lblLeftExp: TLabel;
    sm_lblLeftCol: TLabel;
    sm_lblRightExp: TLabel;
    sm_lblRightCol: TLabel;
    sm_dockTop: TDaisyDock;
    sm_dockTopRtl: TDaisyDock;
    sm_dockBottom: TDaisyDock;
    sm_dockLeftExp: TDaisyDock;
    sm_dockLeftCol: TDaisyDock;
    sm_dockRightExp: TDaisyDock;
    sm_dockRightCol: TDaisyDock;
    b1_lblDock: TLabel;
    b1_lblDockEven: TLabel;
    b1_lblDockNormal: TLabel;
    b1_lblDockSmall: TLabel;
    b1_lblDockLarge: TLabel;
    b1_lblDockLeft: TLabel;
    b1_lblDockLeftNormal: TLabel;
    b1_lblDockRight: TLabel;
    b1_lblDockRightNormal: TLabel;
    b1_lblDockResult: TLabel;
    b1_dockBottomEven: TDaisyDock;
    b1_dockBottomNormal: TDaisyDock;
    b1_dockSmall: TDaisyDock;
    b1_dockLarge: TDaisyDock;
    b1_dockLeft: TDaisyDock;
    b1_dockLeftNormal: TDaisyDock;
    b1_dockRight: TDaisyDock;
    b1_dockRightNormal: TDaisyDock;
    tabDrawer: TDaisyTabSheet;
    b4_pnlDrawerOverlay: TDaisyPanel;
    b4_btnDrawerStart: TDaisyButton;
    b4_btnDrawerEnd: TDaisyButton;
    b4_lblDrawerOverlay: TDaisyLabel;
    b4_lblDrawerOverlayText: TDaisyLabel;
    b4_togDrawerPage: TDaisyToggle;
    b4_prgDrawerPage: TDaisyProgress;
    b4_drwStart: TDaisyDrawer;
    b4_mnDrawerStart: TDaisyMenu;
    b4_drwEnd: TDaisyDrawer;
    b4_lblDrawerDetails: TDaisyLabel;
    b4_togDrawerNotify: TDaisyToggle;
    b4_togDrawerSync: TDaisyToggle;
    b4_btnDrawerEndClose: TDaisyButton;
    b4_pnlDrawerRail: TDaisyPanel;
    b4_pnlRailPage: TDaisyPanel;
    b4_btnRailToggle: TDaisyButton;
    b4_lblRailTitle: TDaisyLabel;
    b4_lblRailText: TDaisyLabel;
    b4_drwRail: TDaisyDrawer;
    b4_mnDrawerRail: TDaisyMenu;
    b4_pnlDrawerPinned: TDaisyPanel;
    b4_pnlPinnedPage: TDaisyPanel;
    b4_btnPinnedToggle: TDaisyButton;
    b4_lblPinnedTitle: TDaisyLabel;
    b4_lblPinnedText: TDaisyLabel;
    b4_lblPinnedText2: TDaisyLabel;
    b4_drwPinned: TDaisyDrawer;
    b4_mnDrawerPinned: TDaisyMenu;
    tabLink: TDaisyTabSheet;
    b1_lblNavLink: TLabel;
    b1_lnkDefault: TDaisyLink;
    b1_lnkPrimary: TDaisyLink;
    b1_lnkHover: TDaisyLink;
    b1_lnkAccent: TDaisyLink;
    b1_lnkSuccess: TDaisyLink;
    b1_lnkWarning: TDaisyLink;
    b1_lnkError: TDaisyLink;
    b1_lnkUrl: TDaisyLink;
    tabMainmenu: TDaisyTabSheet;
    ed_mmMain: TDaisyMainMenu;
    lblMainMenuHelp: TDaisyLabel;
    selMenuBackground: TDaisySelect;
    chkMenuBorder: TDaisyCheckBox;
    pnlMenuParent: TDaisyPanel;
    menuParentExample: TDaisyMainMenu;
    lblMenuParentHelp: TDaisyLabel;
    tabMenu: TDaisyTabSheet;
    tabMenuPages: TDaisyPageControl;
    tabMenuExample1: TDaisyTabSheet;
    ed_mnVertical: TDaisyMenu;
    ed_mnIconsOnly: TDaisyMenu;
    ed_mnHorizontal: TDaisyMenu;
    ed_mnSm: TDaisyMenu;
    ed_mnLg: TDaisyMenu;
    tabMenuExample2: TDaisyTabSheet;
    ed_mnBadge: TDaisyMenu;
    ed_mnCollapsible: TDaisyMenu;
    tabMenuExample3: TDaisyTabSheet;
    sb_pnlSidebar: TDaisyPanel;
    sb_pnlPage: TDaisyPanel;
    sb_btnToggle: TDaisyButton;
    sb_lblTitle: TDaisyLabel;
    sb_lblText: TDaisyLabel;
    sb_lblText2: TDaisyLabel;
    sb_drwSidebar: TDaisyDrawer;
    sb_mnSidebar: TDaisyMenu;
    tabMenuExample4: TDaisyTabSheet;
    di_pnlSidebar: TDaisyPanel;
    di_pnlPage: TDaisyPanel;
    di_btnToggle: TDaisyButton;
    di_btnFlyout: TDaisyButton;
    di_lblTitle: TDaisyLabel;
    di_lblText: TDaisyLabel;
    di_lblText2: TDaisyLabel;
    di_drwSidebar: TDaisyDrawer;
    di_mnSidebar: TDaisyMenu;
    tabPagecontrol: TDaisyTabSheet;
    pageStyle0: TDaisyPageControl;
    pageStyle0Sheet0: TDaisyTabSheet;
    pageStyle0Help0: TDaisyLabel;
    pageStyle0Sheet1: TDaisyTabSheet;
    pageStyle0Help1: TDaisyLabel;
    pageStyle0Sheet2: TDaisyTabSheet;
    pageStyle0Help2: TDaisyLabel;
    pageStyle1: TDaisyPageControl;
    pageStyle1Sheet0: TDaisyTabSheet;
    pageStyle1Help0: TDaisyLabel;
    pageStyle1Sheet1: TDaisyTabSheet;
    pageStyle1Help1: TDaisyLabel;
    pageStyle1Sheet2: TDaisyTabSheet;
    pageStyle1Help2: TDaisyLabel;
    pageStyle2: TDaisyPageControl;
    pageStyle2Sheet0: TDaisyTabSheet;
    pageStyle2Help0: TDaisyLabel;
    pageStyle2Sheet1: TDaisyTabSheet;
    pageStyle2Help1: TDaisyLabel;
    pageStyle2Sheet2: TDaisyTabSheet;
    pageStyle2Help2: TDaisyLabel;
    pageStyle3: TDaisyPageControl;
    pageStyle3Sheet0: TDaisyTabSheet;
    pageStyle3Help0: TDaisyLabel;
    pageStyle3Sheet1: TDaisyTabSheet;
    pageStyle3Help1: TDaisyLabel;
    pageStyle3Sheet2: TDaisyTabSheet;
    pageStyle3Help2: TDaisyLabel;
    tabPagination: TDaisyTabSheet;
    b1_lblNavPagination: TLabel;
    b1_pagBasic: TDaisyPagination;
    b1_pagSmall: TDaisyPagination;
    b1_pagPrevNext: TDaisyPagination;
    b1_pagSeparate: TDaisyPagination;
    tabPopupmenu: TDaisyTabSheet;
    ed_pnlRightClick: TDaisyPanel;
    ed_lblRightClick: TDaisyLabel;
    ed_ppMenu: TDaisyPopupMenu;
    tabSteps: TDaisyTabSheet;
    b1_lblNavSteps: TLabel;
    b1_lblStepsResponsive: TLabel;
    b1_stepsIcons: TDaisySteps;
    b1_stepsColors: TDaisySteps;
    b1_stepsVertical: TDaisySteps;
    b1_stepsResponsive: TDaisySteps;
    tabTabsheet: TDaisyTabSheet;
    sheetExamples: TDaisyPageControl;
    sheetExample0: TDaisyTabSheet;
    sheetHelp0: TDaisyLabel;
    sheetExample1: TDaisyTabSheet;
    sheetHelp1: TDaisyLabel;
    sheetExample2: TDaisyTabSheet;
    sheetHelp2: TDaisyLabel;
    sheetExample3: TDaisyTabSheet;
    sheetHelp3: TDaisyLabel;
    demoActions: TActionList;
    ed_actNew: TAction;
    ed_actAutoSave: TAction;
    Styler: TDaisyFormStyler;
    BaseColourSelect: TDaisySelect;
    procedure b1_CrumbClick(Sender: TObject; AIndex: Integer);
    procedure b1_DockChange(Sender: TObject);
    procedure sm_SubItemClick(Sender: TObject; AItem: TDaisyMenuItem);
    procedure b1_PageChange(Sender: TObject);
    procedure b4_DrawerChange(Sender: TObject);
    procedure b4_DrawerEndClick(Sender: TObject);
    procedure b4_DrawerEndCloseClick(Sender: TObject);
    procedure b4_DrawerMenuItemClick(Sender: TObject; AItem: TDaisyMenuItem);
    procedure b4_DrawerStartClick(Sender: TObject);
    procedure b4_PinnedToggleClick(Sender: TObject);
    procedure b4_RailChange(Sender: TObject);
    procedure b4_RailToggleClick(Sender: TObject);
    procedure sb_Change(Sender: TObject);
    procedure sb_ToggleClick(Sender: TObject);
    procedure di_Change(Sender: TObject);
    procedure di_ToggleClick(Sender: TObject);
    procedure di_FlyoutClick(Sender: TObject);
    procedure ed_MenuActionExecute(Sender: TObject);
    procedure ed_MenuItemClick(Sender: TObject; AItem: TDaisyMenuItem);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BaseColourSelectChange(Sender: TObject);
    procedure ThemeSelectChange(Sender: TObject);
    procedure ThemeControllerChange(Sender: TObject);
    procedure TitleBarChange(Sender: TObject);
    procedure RTLChange(Sender: TObject);
    procedure MenuAppearanceChange(Sender: TObject);
  private
    FUpdatingTheme: Boolean;
    procedure ThemeChanged(Sender: TObject);
  end;

var
  PaletteDemoForm: TPaletteDemoForm;

implementation

{$R *.dfm}

procedure TPaletteDemoForm.FormCreate(Sender: TObject);
begin
  Styler.Background := dbBase200;
  DaisyThemes.AddListener(ThemeChanged);
  Styler.ApplyTheme(dtLight);
  ThemeChanged(Self);
end;

procedure TPaletteDemoForm.FormDestroy(Sender: TObject);
begin
  DaisyRemoveThemeListener(ThemeChanged);
end;

procedure TPaletteDemoForm.FormShow(Sender: TObject);
begin
  TitleBarChange(Sender);
end;

procedure TPaletteDemoForm.ThemeChanged(Sender: TObject);
begin
  FUpdatingTheme := True;
  try
    selTheme.ItemIndex := selTheme.Items.IndexOf(DaisyThemeCaption(DaisyThemes.Current));
  finally
    FUpdatingTheme := False;
  end;
end;

procedure TPaletteDemoForm.ThemeSelectChange(Sender: TObject);
begin
  if FUpdatingTheme or (selTheme.ItemIndex < 0) then
    Exit;
  Styler.ApplyTheme(DaisyThemeFromCaption(selTheme.Items[selTheme.ItemIndex]));
end;

procedure TPaletteDemoForm.ThemeControllerChange(Sender: TObject);
begin
  ThemeChanged(Sender);
end;

procedure TPaletteDemoForm.TitleBarChange(Sender: TObject);
begin
  Styler.ThemedTitleBar := chkTitleBar.Checked;
end;

procedure TPaletteDemoForm.RTLChange(Sender: TObject);
const
  Modes: array[Boolean] of TBiDiMode = (bdLeftToRight, bdRightToLeft);
begin
  if BiDiMode = Modes[chkRTL.Checked] then
    Exit;
  TDaisyControl.ApplyBiDiMode(Self, Modes[chkRTL.Checked]);
end;

procedure TPaletteDemoForm.MenuAppearanceChange(Sender: TObject);
begin
  if selMenuBackground.ItemIndex < 0 then
    Exit;
  ed_mmMain.Background := TDaisyBackground(selMenuBackground.ItemIndex);
  ed_mmMain.Border := chkMenuBorder.Checked;
end;

procedure TPaletteDemoForm.b1_CrumbClick(Sender: TObject; AIndex: Integer);
var
  LCrumbs: TDaisyBreadcrumbs;
begin
  LCrumbs := Sender as TDaisyBreadcrumbs;
  lblStatusLine.Caption := 'Breadcrumb "' + LCrumbs.Items[AIndex].Caption + '" clicked';
end;

procedure TPaletteDemoForm.b1_DockChange(Sender: TObject);
var
  LDock: TDaisyDock;
begin
  LDock := Sender as TDaisyDock;
  b1_lblDockResult.Caption := LDock.Items[LDock.ItemIndex].Caption + ' selected in ' + LDock.Name;
end;

procedure TPaletteDemoForm.sm_SubItemClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  sm_lblResult.Caption := AItem.Caption + ' chosen in ' + (Sender as TComponent).Name;
end;

procedure TPaletteDemoForm.b1_PageChange(Sender: TObject);
begin
  lblStatusLine.Caption := 'Page ' + IntToStr((Sender as TDaisyPagination).CurrentPage) + ' selected';
end;

procedure TPaletteDemoForm.b4_DrawerChange(Sender: TObject);
const
  States: array[Boolean] of string = ('closed', 'opened');
begin
  lblStatusLine.Caption := Format('%s %s', [(Sender as TDaisyDrawer).Name, States[(Sender as TDaisyDrawer).Open]]);
end;

procedure TPaletteDemoForm.b4_DrawerEndClick(Sender: TObject);
begin
  b4_drwEnd.Toggle;
end;

procedure TPaletteDemoForm.b4_DrawerEndCloseClick(Sender: TObject);
begin
  b4_drwEnd.CloseDrawer;
end;

procedure TPaletteDemoForm.b4_DrawerMenuItemClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  lblStatusLine.Caption := Format('%s: "%s" chosen', [(Sender as TDaisyMenu).Name, AItem.Caption]);
  // a drawer that sits over the page closes after a choice
  if Sender = b4_mnDrawerStart then
    b4_drwStart.CloseDrawer
  else if Sender = b4_mnDrawerPinned then
    b4_drwPinned.CloseDrawer;
end;

procedure TPaletteDemoForm.b4_DrawerStartClick(Sender: TObject);
begin
  b4_drwStart.Toggle;
end;

procedure TPaletteDemoForm.b4_PinnedToggleClick(Sender: TObject);
begin
  b4_drwPinned.Toggle;
end;

procedure TPaletteDemoForm.b4_RailChange(Sender: TObject);
begin
  // the rail shows icons only until the drawer is expanded
  b4_mnDrawerRail.IconsOnly := not b4_drwRail.Open;
  b4_DrawerChange(Sender);
end;

procedure TPaletteDemoForm.b4_RailToggleClick(Sender: TObject);
begin
  b4_drwRail.Toggle;
end;

procedure TPaletteDemoForm.sb_Change(Sender: TObject);
begin
  // the expanded sub-menus move to flyouts while only the icons show
  sb_mnSidebar.IconsOnly := not sb_drwSidebar.Open;
  if sb_drwSidebar.Open then
    sb_btnToggle.Caption := 'Icons only'
  else
    sb_btnToggle.Caption := 'Expand';
end;

procedure TPaletteDemoForm.sb_ToggleClick(Sender: TObject);
begin
  sb_drwSidebar.Toggle;
end;

procedure TPaletteDemoForm.di_Change(Sender: TObject);
begin
  di_mnSidebar.IconsOnly := not di_drwSidebar.Open;
  if di_drwSidebar.Open then
    di_btnToggle.Caption := 'Icons only'
  else
    di_btnToggle.Caption := 'Expand';
end;

procedure TPaletteDemoForm.di_ToggleClick(Sender: TObject);
begin
  di_drwSidebar.Toggle;
end;

procedure TPaletteDemoForm.di_FlyoutClick(Sender: TObject);
begin
  di_mnSidebar.FlyoutIconsOnly := not di_mnSidebar.FlyoutIconsOnly;
  if di_mnSidebar.FlyoutIconsOnly then
    di_btnFlyout.Caption := 'Flyout: icons'
  else
    di_btnFlyout.Caption := 'Flyout: text';
end;

procedure TPaletteDemoForm.ed_MenuActionExecute(Sender: TObject);
begin
  lblStatusLine.Caption := Format('Action %s executed', [(Sender as TAction).Name]);
end;

procedure TPaletteDemoForm.ed_MenuItemClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  lblStatusLine.Caption := Format('%s: "%s" clicked', [(Sender as TComponent).Name, AItem.Caption]);
end;

procedure TPaletteDemoForm.BaseColourSelectChange(Sender: TObject);
begin
  case BaseColourSelect.ItemIndex of
    0: Styler.Background := dbBase100;
    1: Styler.Background := dbBase200;
    2: Styler.Background := dbBase300;
  end;
end;

end.
