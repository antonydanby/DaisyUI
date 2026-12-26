unit MainFMX;

interface

uses
  System.SysUtils, System.StrUtils, System.Types, System.UITypes, System.Classes, System.Variants, FMX.Types,
  FMX.Controls, FMX.ActnList, System.Actions, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls, FMX.Layouts,
  FMX.Objects, Daisy.Theme, Daisy.FMX.Control, Daisy.FMX.Button, Daisy.FMX.Panel, Daisy.FMX.Card,
  Daisy.FMX.Alert, Daisy.FMX.Select, Daisy.FMX.FormStyler, Daisy.FMX.PageControl, Daisy.FMX.CheckBox,
  Daisy.FMX.TextInput, Daisy.FMX.Indicator, Daisy.FMX.FieldSet, Daisy.FMX.Swap, Daisy.FMX.Stack,
  Daisy.FMX.ThemeController, Daisy.Navigation, Daisy.FMX.Breadcrumbs, Daisy.FMX.Dock, Daisy.FMX.Link,
  Daisy.FMX.Pagination, Daisy.FMX.Steps, Daisy.FMX.Badge, Daisy.FMX.Toggle, Daisy.FMX.TitleBarPanel,
  FMX.Controls.Presentation, FMX.Edit, Daisy.Widgets, Daisy.FMX.Chat, Daisy.FMX.Countdown, Daisy.FMX.List,
  Daisy.FMX.Stat, Daisy.FMX.Labels, Daisy.FMX.Progress, Daisy.FMX.RadialProgress, Daisy.Menus, Daisy.FMX.Menu,
  Daisy.FMX.Drawer, Daisy.TextEdit, Daisy.FMX.TextArea, Daisy.FMX.MenuPopup, Daisy.FMX.MainMenu,
  Daisy.FMX.PopupMenu, Daisy.Calendars, Daisy.FMX.Calendar, Daisy.FMX.DatePicker, Daisy.FMX.Radio;

type
  TPaletteDemoForm = class(TForm)
    header: TLayout;
    selTheme: TDaisyFmxSelect;
    chkTitleBar: TDaisyFmxCheckBox;
    themeCtl: TDaisyFmxThemeController;
    chkRTL: TDaisyFmxCheckBox;
    lblStatusLine: TDaisyFmxLabel;
    pcMain: TDaisyFmxPageControl;
    tabBreadcrumbs: TDaisyFmxTabSheet;
    b1_lblNavCrumbs: TLabel;
    b1_lblCrumbsScroll: TLabel;
    b1_crumbsIcons: TDaisyFmxBreadcrumbs;
    b1_crumbsSlash: TDaisyFmxBreadcrumbs;
    b1_crumbsScroll: TDaisyFmxBreadcrumbs;
    tabDock: TDaisyFmxTabSheet;
    tabDockPages: TDaisyFmxPageControl;
    tabDockMain: TDaisyFmxTabSheet;
    tabDockSubMenus: TDaisyFmxTabSheet;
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
    sm_dockTop: TDaisyFmxDock;
    sm_dockTopRtl: TDaisyFmxDock;
    sm_dockBottom: TDaisyFmxDock;
    sm_dockLeftExp: TDaisyFmxDock;
    sm_dockLeftCol: TDaisyFmxDock;
    sm_dockRightExp: TDaisyFmxDock;
    sm_dockRightCol: TDaisyFmxDock;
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
    b1_dockBottomEven: TDaisyFmxDock;
    b1_dockBottomNormal: TDaisyFmxDock;
    b1_dockSmall: TDaisyFmxDock;
    b1_dockLarge: TDaisyFmxDock;
    b1_dockLeft: TDaisyFmxDock;
    b1_dockLeftNormal: TDaisyFmxDock;
    b1_dockRight: TDaisyFmxDock;
    b1_dockRightNormal: TDaisyFmxDock;
    tabDrawer: TDaisyFmxTabSheet;
    b4_pnlDrawerOverlay: TDaisyFmxPanel;
    b4_btnDrawerStart: TDaisyFmxButton;
    b4_btnDrawerEnd: TDaisyFmxButton;
    b4_lblDrawerOverlay: TDaisyFmxLabel;
    b4_lblDrawerOverlayText: TDaisyFmxLabel;
    b4_togDrawerPage: TDaisyFmxToggle;
    b4_prgDrawerPage: TDaisyFmxProgress;
    b4_drwStart: TDaisyFmxDrawer;
    b4_mnDrawerStart: TDaisyFmxMenu;
    b4_drwEnd: TDaisyFmxDrawer;
    b4_lblDrawerDetails: TDaisyFmxLabel;
    b4_togDrawerNotify: TDaisyFmxToggle;
    b4_togDrawerSync: TDaisyFmxToggle;
    b4_btnDrawerEndClose: TDaisyFmxButton;
    b4_pnlDrawerRail: TDaisyFmxPanel;
    b4_pnlRailPage: TDaisyFmxPanel;
    b4_btnRailToggle: TDaisyFmxButton;
    b4_lblRailTitle: TDaisyFmxLabel;
    b4_lblRailText: TDaisyFmxLabel;
    b4_drwRail: TDaisyFmxDrawer;
    b4_mnDrawerRail: TDaisyFmxMenu;
    b4_pnlDrawerPinned: TDaisyFmxPanel;
    b4_pnlPinnedPage: TDaisyFmxPanel;
    b4_btnPinnedToggle: TDaisyFmxButton;
    b4_lblPinnedTitle: TDaisyFmxLabel;
    b4_lblPinnedText: TDaisyFmxLabel;
    b4_lblPinnedText2: TDaisyFmxLabel;
    b4_drwPinned: TDaisyFmxDrawer;
    b4_mnDrawerPinned: TDaisyFmxMenu;
    tabLink: TDaisyFmxTabSheet;
    b1_lblNavLink: TLabel;
    b1_lnkDefault: TDaisyFmxLink;
    b1_lnkPrimary: TDaisyFmxLink;
    b1_lnkHover: TDaisyFmxLink;
    b1_lnkAccent: TDaisyFmxLink;
    b1_lnkSuccess: TDaisyFmxLink;
    b1_lnkWarning: TDaisyFmxLink;
    b1_lnkError: TDaisyFmxLink;
    b1_lnkUrl: TDaisyFmxLink;
    tabMainmenu: TDaisyFmxTabSheet;
    ed_mmMain: TDaisyFmxMainMenu;
    lblMainMenuHelp: TDaisyFmxLabel;
    selMenuBackground: TDaisyFmxSelect;
    chkMenuBorder: TDaisyFmxCheckBox;
    pnlMenuParent: TRectangle;
    menuParentExample: TDaisyFmxMainMenu;
    lblMenuParentHelp: TDaisyFmxLabel;
    tabMenu: TDaisyFmxTabSheet;
    tabMenuPages: TDaisyFmxPageControl;
    tabMenuExample1: TDaisyFmxTabSheet;
    ed_mnVertical: TDaisyFmxMenu;
    ed_mnIconsOnly: TDaisyFmxMenu;
    ed_mnHorizontal: TDaisyFmxMenu;
    ed_mnSm: TDaisyFmxMenu;
    ed_mnLg: TDaisyFmxMenu;
    tabMenuExample2: TDaisyFmxTabSheet;
    ed_mnBadge: TDaisyFmxMenu;
    ed_mnCollapsible: TDaisyFmxMenu;
    tabMenuExample3: TDaisyFmxTabSheet;
    sb_pnlSidebar: TDaisyFmxPanel;
    sb_pnlPage: TDaisyFmxPanel;
    sb_btnToggle: TDaisyFmxButton;
    sb_lblTitle: TDaisyFmxLabel;
    sb_lblText: TDaisyFmxLabel;
    sb_lblText2: TDaisyFmxLabel;
    sb_drwSidebar: TDaisyFmxDrawer;
    sb_mnSidebar: TDaisyFmxMenu;
    tabMenuExample4: TDaisyFmxTabSheet;
    di_pnlSidebar: TDaisyFmxPanel;
    di_pnlPage: TDaisyFmxPanel;
    di_btnToggle: TDaisyFmxButton;
    di_btnFlyout: TDaisyFmxButton;
    di_lblTitle: TDaisyFmxLabel;
    di_lblText: TDaisyFmxLabel;
    di_lblText2: TDaisyFmxLabel;
    di_drwSidebar: TDaisyFmxDrawer;
    di_mnSidebar: TDaisyFmxMenu;
    tabPagecontrol: TDaisyFmxTabSheet;
    pageStyle0: TDaisyFmxPageControl;
    pageStyle0Sheet0: TDaisyFmxTabSheet;
    pageStyle0Help0: TDaisyFmxLabel;
    pageStyle0Sheet1: TDaisyFmxTabSheet;
    pageStyle0Help1: TDaisyFmxLabel;
    pageStyle0Sheet2: TDaisyFmxTabSheet;
    pageStyle0Help2: TDaisyFmxLabel;
    pageStyle1: TDaisyFmxPageControl;
    pageStyle1Sheet0: TDaisyFmxTabSheet;
    pageStyle1Help0: TDaisyFmxLabel;
    pageStyle1Sheet1: TDaisyFmxTabSheet;
    pageStyle1Help1: TDaisyFmxLabel;
    pageStyle1Sheet2: TDaisyFmxTabSheet;
    pageStyle1Help2: TDaisyFmxLabel;
    pageStyle2: TDaisyFmxPageControl;
    pageStyle2Sheet0: TDaisyFmxTabSheet;
    pageStyle2Help0: TDaisyFmxLabel;
    pageStyle2Sheet1: TDaisyFmxTabSheet;
    pageStyle2Help1: TDaisyFmxLabel;
    pageStyle2Sheet2: TDaisyFmxTabSheet;
    pageStyle2Help2: TDaisyFmxLabel;
    pageStyle3: TDaisyFmxPageControl;
    pageStyle3Sheet0: TDaisyFmxTabSheet;
    pageStyle3Help0: TDaisyFmxLabel;
    pageStyle3Sheet1: TDaisyFmxTabSheet;
    pageStyle3Help1: TDaisyFmxLabel;
    pageStyle3Sheet2: TDaisyFmxTabSheet;
    pageStyle3Help2: TDaisyFmxLabel;
    tabPagination: TDaisyFmxTabSheet;
    b1_lblNavPagination: TLabel;
    b1_pagBasic: TDaisyFmxPagination;
    b1_pagSmall: TDaisyFmxPagination;
    b1_pagPrevNext: TDaisyFmxPagination;
    b1_pagSeparate: TDaisyFmxPagination;
    tabPopupmenu: TDaisyFmxTabSheet;
    ed_pnlRightClick: TDaisyFmxPanel;
    ed_lblRightClick: TDaisyFmxLabel;
    ed_ppMenu: TDaisyFmxPopupMenu;
    tabSteps: TDaisyFmxTabSheet;
    b1_lblNavSteps: TLabel;
    b1_lblStepsResponsive: TLabel;
    b1_stepsIcons: TDaisyFmxSteps;
    b1_stepsColors: TDaisyFmxSteps;
    b1_stepsVertical: TDaisyFmxSteps;
    b1_stepsResponsive: TDaisyFmxSteps;
    tabTabsheet: TDaisyFmxTabSheet;
    sheetExamples: TDaisyFmxPageControl;
    sheetExample0: TDaisyFmxTabSheet;
    sheetHelp0: TDaisyFmxLabel;
    sheetExample1: TDaisyFmxTabSheet;
    sheetHelp1: TDaisyFmxLabel;
    sheetExample2: TDaisyFmxTabSheet;
    sheetHelp2: TDaisyFmxLabel;
    sheetExample3: TDaisyFmxTabSheet;
    sheetHelp3: TDaisyFmxLabel;
    demoActions: TActionList;
    ed_actNew: TAction;
    ed_actAutoSave: TAction;
    Styler: TDaisyFmxFormStyler;
    BaseColourSelect: TDaisyFmxSelect;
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

{$R *.fmx}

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
  LCrumbs: TDaisyFmxBreadcrumbs;
begin
  LCrumbs := Sender as TDaisyFmxBreadcrumbs;
  lblStatusLine.Text := 'Breadcrumb "' + LCrumbs.Items[AIndex].Caption + '" clicked';
end;

procedure TPaletteDemoForm.b1_DockChange(Sender: TObject);
var
  LDock: TDaisyFmxDock;
begin
  LDock := Sender as TDaisyFmxDock;
  b1_lblDockResult.Text := LDock.Items[LDock.ItemIndex].Caption + ' selected in ' + LDock.Name;
end;

procedure TPaletteDemoForm.sm_SubItemClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  sm_lblResult.Text := AItem.Caption + ' chosen in ' + (Sender as TComponent).Name;
end;

procedure TPaletteDemoForm.b1_PageChange(Sender: TObject);
begin
  lblStatusLine.Text := 'Page ' + IntToStr((Sender as TDaisyFmxPagination).CurrentPage) + ' selected';
end;

procedure TPaletteDemoForm.b4_DrawerChange(Sender: TObject);
const
  States: array[Boolean] of string = ('closed', 'opened');
begin
  lblStatusLine.Text := Format('%s %s', [(Sender as TDaisyFmxDrawer).Name, States[(Sender as TDaisyFmxDrawer).Open]]);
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
  lblStatusLine.Text := Format('%s: "%s" chosen', [(Sender as TDaisyFmxMenu).Name, AItem.Caption]);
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
    sb_btnToggle.Text := 'Icons only'
  else
    sb_btnToggle.Text := 'Expand';
end;

procedure TPaletteDemoForm.sb_ToggleClick(Sender: TObject);
begin
  sb_drwSidebar.Toggle;
end;

procedure TPaletteDemoForm.di_Change(Sender: TObject);
begin
  di_mnSidebar.IconsOnly := not di_drwSidebar.Open;
  if di_drwSidebar.Open then
    di_btnToggle.Text := 'Icons only'
  else
    di_btnToggle.Text := 'Expand';
end;

procedure TPaletteDemoForm.di_ToggleClick(Sender: TObject);
begin
  di_drwSidebar.Toggle;
end;

procedure TPaletteDemoForm.di_FlyoutClick(Sender: TObject);
begin
  di_mnSidebar.FlyoutIconsOnly := not di_mnSidebar.FlyoutIconsOnly;
  if di_mnSidebar.FlyoutIconsOnly then
    di_btnFlyout.Text := 'Flyout: icons'
  else
    di_btnFlyout.Text := 'Flyout: text';
end;

procedure TPaletteDemoForm.ed_MenuActionExecute(Sender: TObject);
begin
  lblStatusLine.Text := Format('Action %s executed', [(Sender as TAction).Name]);
end;

procedure TPaletteDemoForm.ed_MenuItemClick(Sender: TObject; AItem: TDaisyMenuItem);
begin
  lblStatusLine.Text := Format('%s: "%s" clicked', [(Sender as TComponent).Name, AItem.Caption]);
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
