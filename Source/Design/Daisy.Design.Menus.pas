unit Daisy.Design.Menus;

{
  Design-time menu designer shared by the VCL and FMX menu components
  (TDaisyMainMenu, TDaisyMenu and TDaisyPopupMenu, and their FMX twins).

  The default collection editor opens one window per nested Items list, so moving
  from one top level entry to another means closing and reopening editors. This
  designer shows the whole menu - every entry and all of its sub-items - as a tree in
  a single window, like the TMainMenu designer. Selecting a node selects that
  TDaisyMenuItem in the Object Inspector, where every other property is edited.

  Opened from the Items property (the ... button), by double-clicking the menu
  component or from its "Menu Designer..." verb.
}

interface

uses
  System.Classes, DesignIntf, DesignEditors, Daisy.Menus;

type
  // The ... button on Items, for the root list and for the Items of every sub-menu
  TDaisyMenuItemsProperty = class(TClassProperty)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
  end;

  // Double-click and the "Menu Designer..." verb on the menu components
  TDaisyMenuComponentEditor = class(TComponentEditor)
  public
    procedure Edit; override;
    procedure ExecuteVerb(Index: Integer); override;
    function GetVerb(Index: Integer): string; override;
    function GetVerbCount: Integer; override;
  end;

// Opens the designer for the menu that owns AItems, or brings the open one forward.
// When AItems belongs to a sub-menu, that sub-menu's entry is selected.
procedure ShowDaisyMenuDesigner(const ADesigner: IDesigner; AItems: TDaisyMenuItems);

// Registers the Items property editor and the component editor for the given menu components.
// Called from the Register procedure of the VCL and FMX packages.
procedure RegisterDaisyMenuEditors(const AMenus: array of TComponentClass);

implementation

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.TypInfo, System.Math,
  System.Generics.Collections,
  Vcl.Controls, Vcl.Graphics, Vcl.Forms, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.Buttons,
  ToolsAPI, DesignWindows;

const
  AM_REFRESH = WM_USER + 120;

type
  TPersistentCracker = class(TPersistent);

  TDaisyMenuDesigner = class(TDesignWindow)
  strict private
    FItems: TDaisyMenuItems;
    FComponent: TComponent;
    FTools: TFlowPanel;
    FBar: TFlowPanel;
    FBarItems: TList<TDaisyMenuItem>;
    FMeasure: TBitmap;
    FTree: TTreeView;
    FFooter: TPanel;
    FCaptionRow: TPanel;
    FCaptionLabel: TLabel;
    FCaption: TEdit;
    FHint: TLabel;
    FNewItem: TButton;
    FNewChild: TButton;
    FNewSeparator: TButton;
    FDelete: TButton;
    FMoveUp: TButton;
    FMoveDown: TButton;
    FOutdent: TButton;
    FIndent: TButton;
    // > 0 while the tree or caption box is being filled; their change events must not run
    FUpdating: Integer;
    FClosing: Boolean;
    FRefreshPending: Boolean;
    FPendingItem: TDaisyMenuItem;
    FPendingEdit: Boolean;
    // A menu that runs left to right (a menu bar) is shown as a bar of its top level entries, in
    // the order the menu draws them, with the tree below holding the selected entry and its
    // sub-items. Any other menu is shown as one tree.
    FHorizontal: Boolean;
    FMirrored: Boolean;
    FTopItem: TDaisyMenuItem;
    FTopIndex: Integer;
    // The display scaling that ApplyLayout last sized the controls for
    FLayoutPPI: Integer;
    procedure AMRefresh(var Msg: TMessage); message AM_REFRESH;
    function Dpi: Integer;
    function Px(AValue: Integer): Integer;
    function MeasureCanvas: TCanvas;
    function AddButton(const ACaption, AHint: string; AHandler: TNotifyEvent): TButton;
    procedure BuildControls;
    procedure ApplyLayout;
    procedure SizeToolButton(AButton: TButton);
    procedure SizeBarButton(AButton: TSpeedButton);
    procedure FitFooter;
    procedure ApplyIDETheme;
    function ReadLayout: Boolean;
    function TopOf(AItem: TDaisyMenuItem): TDaisyMenuItem;
    function FindInModel(AItems: TDaisyMenuItems; AData: Pointer): TDaisyMenuItem;
    procedure ChooseTop(AItem: TDaisyMenuItem);
    function IsBarEntry(AItem: TDaisyMenuItem): Boolean;
    function BarMatchesModel: Boolean;
    function ViewMatchesModel: Boolean;
    procedure SetBarButton(AButton: TSpeedButton; AItem: TDaisyMenuItem);
    procedure BuildBar;
    procedure SyncBar;
    procedure BarButtonClick(Sender: TObject);
    procedure ShowItem(AItem: TDaisyMenuItem; APush: Boolean);
    function MoveDelta(AItem: TDaisyMenuItem; ADown: Boolean): Integer;
    function CanMove(AItem: TDaisyMenuItem; ADown: Boolean): Boolean;
    procedure MoveItem(ADown: Boolean);
    function NodeText(AItem: TDaisyMenuItem): string;
    function FindNode(AItem: TDaisyMenuItem): TTreeNode;
    function SelectedItem: TDaisyMenuItem;
    function TreeMatchesModel(AParent: TTreeNode; AItems: TDaisyMenuItems): Boolean;
    procedure AddNodes(AParent: TTreeNode; AItems: TDaisyMenuItems);
    procedure RebuildTree(ASelect: TDaisyMenuItem);
    procedure UpdateNodeTexts;
    procedure UpdateButtons;
    procedure UpdateCaptionBox;
    procedure ScheduleRefresh;
    procedure RefreshNow;
    procedure PushSelection;
    procedure Commit(ASelect: TDaisyMenuItem; AEditCaption: Boolean);
    procedure CloseDesigner;
    procedure TreeChange(Sender: TObject; Node: TTreeNode);
    procedure TreeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure CaptionChange(Sender: TObject);
    procedure CaptionKeyPress(Sender: TObject; var Key: Char);
    procedure NewItemClick(Sender: TObject);
    procedure NewChildClick(Sender: TObject);
    procedure NewSeparatorClick(Sender: TObject);
    procedure DeleteClick(Sender: TObject);
    procedure MoveUpClick(Sender: TObject);
    procedure MoveDownClick(Sender: TObject);
    procedure OutdentClick(Sender: TObject);
    procedure IndentClick(Sender: TObject);
    procedure DesignerClose(Sender: TObject; var Action: TCloseAction);
  protected
    procedure Activated; override;
    procedure DoShow; override;
    procedure DoAfterMonitorDpiChanged(OldDPI, NewDPI: Integer); override;
    procedure Resize; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    // Shows the menu held by ARoot, the list that AComponent owns
    procedure Attach(const ADesigner: IDesigner; AComponent: TComponent; ARoot: TDaisyMenuItems);
    procedure SelectItem(AItem: TDaisyMenuItem);
    procedure ItemDeleted(const ADesigner: IDesigner; AItem: TPersistent); override;
    procedure ItemsModified(const ADesigner: IDesigner); override;
    procedure SelectionChanged(const ADesigner: IDesigner; const ASelection: IDesignerSelections); override;
    procedure DesignerClosed(const ADesigner: IDesigner; AGoingDormant: Boolean); override;
    property Root: TDaisyMenuItems read FItems;
  end;

var
  GDesigners: TList<TDaisyMenuDesigner>;

function OwnerOf(AItems: TDaisyMenuItems): TPersistent;
begin
  Result := TPersistentCracker(AItems).GetOwner;
end;

// The entry that the sub-menu AItems belongs to; nil for the root list
function OwnerItemOf(AItems: TDaisyMenuItems): TDaisyMenuItem;
var
  LOwner: TPersistent;
begin
  LOwner := OwnerOf(AItems);
  if LOwner is TDaisyMenuItem then
    Result := TDaisyMenuItem(LOwner)
  else
    Result := nil;
end;

function MenuItemsOf(AComponent: TComponent): TDaisyMenuItems;
var
  LObject: TObject;
begin
  Result := nil;
  if IsPublishedProp(AComponent, 'Items') then
  begin
    LObject := GetObjectProp(AComponent, 'Items');
    if LObject is TDaisyMenuItems then
      Result := TDaisyMenuItems(LObject);
  end;
end;

procedure ShowDaisyMenuDesigner(const ADesigner: IDesigner; AItems: TDaisyMenuItems);
var
  LRoot: TDaisyMenuItems;
  LStart, LOwnerItem: TDaisyMenuItem;
  LComponent: TComponent;
  LDesigner: TDaisyMenuDesigner;
  I: Integer;
begin
  if (ADesigner = nil) or (AItems = nil) then
    Exit;
  // Climb from a sub-menu to the list the component owns
  LRoot := AItems;
  LStart := nil;
  LOwnerItem := OwnerItemOf(LRoot);
  while LOwnerItem <> nil do
  begin
    if LStart = nil then
      LStart := LOwnerItem;
    LRoot := LOwnerItem.Collection as TDaisyMenuItems;
    LOwnerItem := OwnerItemOf(LRoot);
  end;
  if not (OwnerOf(LRoot) is TComponent) then
    Exit;
  LComponent := TComponent(OwnerOf(LRoot));

  LDesigner := nil;
  if GDesigners <> nil then
    for I := 0 to GDesigners.Count - 1 do
      if (GDesigners[I].Root = LRoot) and (GDesigners[I].Designer = ADesigner) then
      begin
        LDesigner := GDesigners[I];
        Break;
      end;
  if LDesigner = nil then
  begin
    LDesigner := TDaisyMenuDesigner.Create(Application);
    try
      LDesigner.Attach(ADesigner, LComponent, LRoot);
    except
      LDesigner.Free;
      raise;
    end;
  end;
  LDesigner.Show;
  LDesigner.BringToFront;
  if LStart <> nil then
    LDesigner.SelectItem(LStart);
end;

procedure RegisterDaisyMenuEditors(const AMenus: array of TComponentClass);
var
  I: Integer;
begin
  RegisterPropertyEditor(TypeInfo(TDaisyMenuItems), nil, '', TDaisyMenuItemsProperty);
  for I := Low(AMenus) to High(AMenus) do
    RegisterComponentEditor(AMenus[I], TDaisyMenuComponentEditor);
end;

{ TDaisyMenuItemsProperty }

procedure TDaisyMenuItemsProperty.Edit;
begin
  ShowDaisyMenuDesigner(Designer, TDaisyMenuItems(GetOrdValue));
end;

function TDaisyMenuItemsProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog, paReadOnly];
end;

{ TDaisyMenuComponentEditor }

procedure TDaisyMenuComponentEditor.Edit;
begin
  ShowDaisyMenuDesigner(Designer, MenuItemsOf(Component));
end;

procedure TDaisyMenuComponentEditor.ExecuteVerb(Index: Integer);
begin
  if Index = 0 then
    Edit;
end;

function TDaisyMenuComponentEditor.GetVerb(Index: Integer): string;
begin
  if Index = 0 then
    Result := 'Menu &Designer...'
  else
    Result := '';
end;

function TDaisyMenuComponentEditor.GetVerbCount: Integer;
begin
  Result := 1;
end;

{ TDaisyMenuDesigner }

constructor TDaisyMenuDesigner.Create(AOwner: TComponent);
var
  LThemes: IOTAIDEThemingServices;
begin
  // The controls are built in code, so skip the form resource that TForm.Create looks for
  CreateNew(AOwner);
  RegisterDesignNotification(Self);
  if Supports(BorlandIDEServices, IOTAIDEThemingServices, LThemes) and LThemes.IDEThemingEnabled then
    LThemes.RegisterFormClass(TDaisyMenuDesigner);
  FBarItems := TList<TDaisyMenuItem>.Create;
  BuildControls;
  ApplyIDETheme;
  if GDesigners = nil then
    GDesigners := TList<TDaisyMenuDesigner>.Create;
  GDesigners.Add(Self);
end;

destructor TDaisyMenuDesigner.Destroy;
begin
  if GDesigners <> nil then
    GDesigners.Remove(Self);
  FBarItems.Free;
  FMeasure.Free;
  inherited Destroy;
end;

// A form made with CreateNew keeps PixelsPerInch at 96 whatever the display scaling is, while its
// font follows the system. So the scaling is read from the window rather than from the form.
function TDaisyMenuDesigner.Dpi: Integer;
begin
  if HandleAllocated then
    Result := CurrentPPI
  else
    Result := Screen.PixelsPerInch;
  if Result <= 0 then
    Result := 96;
end;

function TDaisyMenuDesigner.Px(AValue: Integer): Integer;
begin
  Result := MulDiv(AValue, Dpi, 96);
end;

// A canvas set to the form's current font, for sizing controls to their text
function TDaisyMenuDesigner.MeasureCanvas: TCanvas;
begin
  if FMeasure = nil then
    FMeasure := TBitmap.Create;
  FMeasure.Canvas.Font.Assign(Font);
  Result := FMeasure.Canvas;
end;

function TDaisyMenuDesigner.AddButton(const ACaption, AHint: string; AHandler: TNotifyEvent): TButton;
begin
  Result := TButton.Create(Self);
  Result.Parent := FTools;
  Result.Caption := ACaption;
  Result.Hint := AHint;
  Result.ShowHint := True;
  Result.AlignWithMargins := True;
  Result.OnClick := AHandler;
end;

procedure TDaisyMenuDesigner.BuildControls;
begin
  Position := poDefaultPosOnly;
  BorderIcons := [biSystemMenu, biMinimize, biMaximize];
  ClientWidth := Px(720);
  ClientHeight := Px(520);
  Padding.SetBounds(Px(6), Px(6), Px(6), Px(6));
  OnClose := DesignerClose;

  FTools := TFlowPanel.Create(Self);
  FTools.Parent := Self;
  FTools.Align := alTop;
  FTools.BevelOuter := bvNone;
  FTools.AutoSize := True;
  FNewItem := AddButton('New Item', 'Add an entry after the selected one (Ins)', NewItemClick);
  FNewChild := AddButton('New Sub-item', 'Add an entry inside the selected one (Ctrl+Ins)', NewChildClick);
  FNewSeparator := AddButton('Separator', 'Add a separator line after the selected entry', NewSeparatorClick);
  FDelete := AddButton('Delete', 'Delete the selected entry and its sub-items (Del)', DeleteClick);
  FMoveUp := AddButton('Move Up', 'Move the entry up (Ctrl+Up)', MoveUpClick);
  FMoveDown := AddButton('Move Down', 'Move the entry down (Ctrl+Down)', MoveDownClick);
  FOutdent := AddButton('Outdent', 'Move the entry out of its sub-menu (Ctrl+Left)', OutdentClick);
  FIndent := AddButton('Indent', 'Move the entry into the sub-menu above it (Ctrl+Right)', IndentClick);

  FBar := TFlowPanel.Create(Self);
  FBar.Parent := Self;
  FBar.Align := alTop;
  FBar.BevelOuter := bvNone;
  FBar.AutoSize := True;
  FBar.AlignWithMargins := True;
  FBar.Margins.SetBounds(0, Px(4), 0, 0);
  FBar.Visible := False;

  FFooter := TPanel.Create(Self);
  FFooter.Parent := Self;
  FFooter.Align := alBottom;
  FFooter.BevelOuter := bvNone;
  FFooter.ShowCaption := False;

  FCaptionRow := TPanel.Create(Self);
  FCaptionRow.Parent := FFooter;
  FCaptionRow.Align := alTop;
  FCaptionRow.BevelOuter := bvNone;
  FCaptionRow.ShowCaption := False;

  FCaptionLabel := TLabel.Create(Self);
  FCaptionLabel.Parent := FCaptionRow;
  FCaptionLabel.Align := alLeft;
  FCaptionLabel.Layout := tlCenter;
  FCaptionLabel.AutoSize := False;
  FCaptionLabel.Caption := 'Caption:';

  FCaption := TEdit.Create(Self);
  FCaption.Parent := FCaptionRow;
  FCaption.Align := alClient;
  FCaption.AlignWithMargins := True;
  FCaption.TextHint := 'A caption of - makes a separator';
  FCaption.OnChange := CaptionChange;
  FCaption.OnKeyPress := CaptionKeyPress;

  FHint := TLabel.Create(Self);
  FHint.Parent := FFooter;
  FHint.Align := alClient;
  FHint.AlignWithMargins := True;
  FHint.AutoSize := False;
  FHint.WordWrap := True;
  FHint.Caption := 'Select an entry to edit its other properties in the Object Inspector.' + sLineBreak +
    'Ins: new item   Ctrl+Ins: new sub-item   Del: delete   Ctrl+Up / Down: move   ' +
    'Ctrl+Left / Right: outdent / indent (move left / right for an entry on the menu bar)';

  FTree := TTreeView.Create(Self);
  FTree.Parent := Self;
  FTree.Align := alClient;
  FTree.AlignWithMargins := True;
  FTree.ReadOnly := True;
  FTree.HideSelection := False;
  FTree.RowSelect := True;
  FTree.ShowLines := True;
  FTree.ShowRoot := True;
  FTree.OnChange := TreeChange;
  FTree.OnKeyDown := TreeKeyDown;
  ApplyLayout;
end;

procedure TDaisyMenuDesigner.SizeToolButton(AButton: TButton);
var
  LCanvas: TCanvas;
begin
  LCanvas := MeasureCanvas;
  AButton.Margins.SetBounds(Px(2), Px(2), Px(2), Px(2));
  AButton.SetBounds(AButton.Left, AButton.Top,
    Max(Px(80), LCanvas.TextWidth(StringReplace(AButton.Caption, '&', '', [rfReplaceAll])) + Px(20)),
    Max(Px(27), LCanvas.TextHeight('Wg') + Px(12)));
end;

procedure TDaisyMenuDesigner.SizeBarButton(AButton: TSpeedButton);
var
  LCanvas: TCanvas;
begin
  LCanvas := MeasureCanvas;
  AButton.Margins.SetBounds(Px(2), Px(2), Px(2), Px(2));
  // The button shows the caption with its ampersands doubled so that they are drawn as typed
  AButton.SetBounds(AButton.Left, AButton.Top,
    Max(Px(48), LCanvas.TextWidth(StringReplace(AButton.Caption, '&&', '&', [rfReplaceAll])) + Px(28)),
    Max(Px(27), LCanvas.TextHeight('Wg') + Px(12)));
end;

// Makes the footer tall enough for the caption row and the whole of the hint at the current width
procedure TDaisyMenuDesigner.FitFooter;
var
  LRect: TRect;
  LWidth, LHeight: Integer;
begin
  if (FFooter = nil) or (FHint = nil) then
    Exit;
  LWidth := ClientWidth - Padding.Left - Padding.Right - FHint.Margins.Left - FHint.Margins.Right;
  if LWidth <= 0 then
    Exit;
  LRect := Rect(0, 0, LWidth, 0);
  DrawText(MeasureCanvas.Handle, PChar(FHint.Caption), Length(FHint.Caption), LRect,
    DT_CALCRECT or DT_WORDBREAK or DT_NOPREFIX);
  LHeight := FCaptionRow.Height + FHint.Margins.Top + FHint.Margins.Bottom + (LRect.Bottom - LRect.Top) + Px(4);
  if FFooter.Height <> LHeight then
    FFooter.Height := LHeight;
end;

// Sizes every control for the current display scaling and font. It only sets absolute values,
// so it can be run again whenever the scaling changes.
procedure TDaisyMenuDesigner.ApplyLayout;
var
  I: Integer;
  LCanvas: TCanvas;
begin
  FLayoutPPI := Dpi;
  LCanvas := MeasureCanvas;
  DisableAlign;
  try
    Constraints.MinWidth := Px(360);
    Constraints.MinHeight := Px(300);
    Padding.SetBounds(Px(6), Px(6), Px(6), Px(6));
    for I := 0 to FTools.ControlCount - 1 do
      SizeToolButton(FTools.Controls[I] as TButton);
    FBar.Constraints.MinHeight := Px(32);
    FBar.Margins.SetBounds(0, Px(4), 0, 0);
    for I := 0 to FBar.ControlCount - 1 do
      SizeBarButton(FBar.Controls[I] as TSpeedButton);
    FCaptionRow.Height := Max(Px(32), LCanvas.TextHeight('Wg') + Px(16));
    FCaptionLabel.Width := LCanvas.TextWidth(FCaptionLabel.Caption) + Px(8);
    FCaption.Margins.SetBounds(0, Px(4), 0, Px(4));
    FHint.Margins.SetBounds(0, Px(4), 0, 0);
    FTree.Margins.SetBounds(0, Px(4), 0, Px(4));
  finally
    EnableAlign;
  end;
  FitFooter;
end;

procedure TDaisyMenuDesigner.DoShow;
begin
  // The window exists now, so its scaling is known
  if FLayoutPPI <> Dpi then
    ApplyLayout;
  inherited DoShow;
end;

procedure TDaisyMenuDesigner.DoAfterMonitorDpiChanged(OldDPI, NewDPI: Integer);
begin
  inherited DoAfterMonitorDpiChanged(OldDPI, NewDPI);
  ApplyLayout;
end;

procedure TDaisyMenuDesigner.Resize;
begin
  inherited Resize;
  FitFooter;
end;

procedure TDaisyMenuDesigner.ApplyIDETheme;
var
  LThemes: IOTAIDEThemingServices;
begin
  if Supports(BorlandIDEServices, IOTAIDEThemingServices, LThemes) and LThemes.IDEThemingEnabled then
    LThemes.ApplyTheme(Self);
end;

procedure TDaisyMenuDesigner.Attach(const ADesigner: IDesigner; AComponent: TComponent;
  ARoot: TDaisyMenuItems);
begin
  Designer := ADesigner;
  FComponent := AComponent;
  FItems := ARoot;
  ReadLayout;
  Caption := 'Menu Designer - ' + AComponent.Name;
  RebuildTree(nil);
  UpdateButtons;
  UpdateCaptionBox;
end;

{ Layout of the top level }

// Asks the menu component how its top level runs; True when that differs from before
function TDaisyMenuDesigner.ReadLayout: Boolean;
var
  LInfo: IDaisyMenuDesignInfo;
  LHorizontal, LMirrored: Boolean;
begin
  LHorizontal := False;
  LMirrored := False;
  if (FComponent <> nil) and Supports(FComponent, IDaisyMenuDesignInfo, LInfo) then
  begin
    LHorizontal := LInfo.MenuBarHorizontal;
    LMirrored := LInfo.MenuMirrored;
  end;
  Result := (LHorizontal <> FHorizontal) or (LMirrored <> FMirrored);
  FHorizontal := LHorizontal;
  FMirrored := LMirrored;
end;

// The top level entry that holds AItem (AItem itself when it is one); nil when it is not part of this menu
function TDaisyMenuDesigner.TopOf(AItem: TDaisyMenuItem): TDaisyMenuItem;
var
  LItems: TDaisyMenuItems;
begin
  Result := AItem;
  while Result <> nil do
  begin
    LItems := Result.Collection as TDaisyMenuItems;
    if LItems = FItems then
      Exit;
    if LItems = nil then
      Exit(nil);
    Result := OwnerItemOf(LItems);
  end;
end;

// Finds an item by address without ever touching AData, which may be a stale pointer
function TDaisyMenuDesigner.FindInModel(AItems: TDaisyMenuItems; AData: Pointer): TDaisyMenuItem;
var
  I: Integer;
begin
  Result := nil;
  if AData = nil then
    Exit;
  for I := 0 to AItems.Count - 1 do
  begin
    if Pointer(AItems[I]) = AData then
      Exit(AItems[I]);
    Result := FindInModel(AItems[I].Items, AData);
    if Result <> nil then
      Exit;
  end;
end;

// Picks the entry the bar shows: the one holding AItem, else the same entry as before, else the nearest one
procedure TDaisyMenuDesigner.ChooseTop(AItem: TDaisyMenuItem);
var
  LTop: TDaisyMenuItem;
  I: Integer;
begin
  LTop := TopOf(AItem);
  if (LTop = nil) and (FTopItem <> nil) then
    for I := 0 to FItems.Count - 1 do
      if FItems[I] = FTopItem then
        LTop := FItems[I];
  if (LTop = nil) and (FItems.Count > 0) then
    LTop := FItems[Max(0, Min(FTopIndex, FItems.Count - 1))];
  FTopItem := LTop;
  if LTop <> nil then
    FTopIndex := LTop.Index;
end;

function TDaisyMenuDesigner.IsBarEntry(AItem: TDaisyMenuItem): Boolean;
begin
  Result := FHorizontal and (AItem <> nil) and (AItem.Collection = FItems);
end;

function TDaisyMenuDesigner.BarMatchesModel: Boolean;
var
  I: Integer;
begin
  Result := False;
  if (FBarItems.Count <> FItems.Count) or (FBar.ControlCount <> FBarItems.Count) then
    Exit;
  for I := 0 to FItems.Count - 1 do
    if FBarItems[I] <> FItems[I] then
      Exit;
  Result := True;
end;

// True when the bar and the tree already show exactly the model
function TDaisyMenuDesigner.ViewMatchesModel: Boolean;
var
  LNode: TTreeNode;
begin
  if not FHorizontal then
    Exit(TreeMatchesModel(nil, FItems));
  Result := False;
  if not BarMatchesModel then
    Exit;
  LNode := FTree.Items.GetFirstNode;
  if FItems.Count = 0 then
    Exit(LNode = nil);
  Result := (LNode <> nil) and (LNode.Data = Pointer(FTopItem)) and (LNode.getNextSibling = nil) and
    TreeMatchesModel(LNode, FTopItem.Items);
end;

procedure TDaisyMenuDesigner.SetBarButton(AButton: TSpeedButton; AItem: TDaisyMenuItem);
var
  LText: string;
begin
  if AItem.IsSeparator then
    LText := '(separator)'
  else
    LText := NodeText(AItem);
  AButton.Caption := StringReplace(LText, '&', '&&', [rfReplaceAll]);
  SizeBarButton(AButton);
end;

procedure TDaisyMenuDesigner.BuildBar;
var
  I: Integer;
  LButton: TSpeedButton;
begin
  FBar.DisableAlign;
  try
    while FBar.ControlCount > 0 do
      FBar.Controls[0].Free;
    FBarItems.Clear;
    for I := 0 to FItems.Count - 1 do
    begin
      LButton := TSpeedButton.Create(FBar);
      LButton.GroupIndex := 1;
      LButton.AllowAllUp := False;
      LButton.Tag := I;
      LButton.AlignWithMargins := True;
      LButton.OnClick := BarButtonClick;
      SetBarButton(LButton, FItems[I]);
      LButton.Parent := FBar;
      FBarItems.Add(FItems[I]);
    end;
  finally
    FBar.EnableAlign;
  end;
end;

// Makes the bar match the model and mark the entry whose sub-items the tree shows
procedure TDaisyMenuDesigner.SyncBar;
var
  I: Integer;
begin
  FBar.Visible := FHorizontal;
  if FMirrored then
    FBar.FlowStyle := fsRightLeftTopBottom
  else
    FBar.FlowStyle := fsLeftRightTopBottom;
  if not FHorizontal then
  begin
    while FBar.ControlCount > 0 do
      FBar.Controls[0].Free;
    FBarItems.Clear;
    Exit;
  end;
  if not BarMatchesModel then
    BuildBar;
  for I := 0 to FBarItems.Count - 1 do
    if FBarItems[I] = FTopItem then
      (FBar.Controls[I] as TSpeedButton).Down := True;
end;

procedure TDaisyMenuDesigner.BarButtonClick(Sender: TObject);
var
  LIndex: Integer;
begin
  LIndex := TSpeedButton(Sender).Tag;
  if not BarMatchesModel then
    ScheduleRefresh
  else if (LIndex >= 0) and (LIndex < FBarItems.Count) then
    SelectItem(FBarItems[LIndex]);
end;

{ Moving entries }

// The change of Index that Move Up (ADown False) or Move Down (ADown True) makes. On the bar those
// move an entry left or right, and when the menu is mirrored left is towards the end of the list.
function TDaisyMenuDesigner.MoveDelta(AItem: TDaisyMenuItem; ADown: Boolean): Integer;
begin
  if ADown then
    Result := 1
  else
    Result := -1;
  if IsBarEntry(AItem) and FMirrored then
    Result := -Result;
end;

function TDaisyMenuDesigner.CanMove(AItem: TDaisyMenuItem; ADown: Boolean): Boolean;
var
  LIndex: Integer;
begin
  Result := False;
  if AItem = nil then
    Exit;
  LIndex := AItem.Index + MoveDelta(AItem, ADown);
  Result := (LIndex >= 0) and (LIndex < AItem.Collection.Count);
end;

procedure TDaisyMenuDesigner.MoveItem(ADown: Boolean);
var
  LSelected: TDaisyMenuItem;
begin
  LSelected := SelectedItem;
  if CanMove(LSelected, ADown) then
  begin
    LSelected.Index := LSelected.Index + MoveDelta(LSelected, ADown);
    Commit(LSelected, False);
  end;
end;

function TDaisyMenuDesigner.NodeText(AItem: TDaisyMenuItem): string;
begin
  if AItem.IsSeparator then
    Result := '----------  separator  ----------'
  else if AItem.Caption = '' then
    Result := '(no caption)'
  else
    Result := AItem.Caption;
  if not AItem.Visible then
    Result := Result + '  (hidden)';
end;

function TDaisyMenuDesigner.FindNode(AItem: TDaisyMenuItem): TTreeNode;
var
  I: Integer;
begin
  Result := nil;
  if AItem = nil then
    Exit;
  for I := 0 to FTree.Items.Count - 1 do
    if FTree.Items[I].Data = Pointer(AItem) then
      Exit(FTree.Items[I]);
end;

function TDaisyMenuDesigner.SelectedItem: TDaisyMenuItem;
begin
  if (FTree.Selected <> nil) and (FItems <> nil) then
    Result := TDaisyMenuItem(FTree.Selected.Data)
  else
    Result := nil;
end;

// Checks, without touching the items themselves, that the tree still shows exactly the model
function TDaisyMenuDesigner.TreeMatchesModel(AParent: TTreeNode; AItems: TDaisyMenuItems): Boolean;
var
  LNode: TTreeNode;
  I: Integer;
begin
  Result := False;
  if AParent = nil then
    LNode := FTree.Items.GetFirstNode
  else
    LNode := AParent.getFirstChild;
  for I := 0 to AItems.Count - 1 do
  begin
    if (LNode = nil) or (LNode.Data <> Pointer(AItems[I])) then
      Exit;
    if not TreeMatchesModel(LNode, AItems[I].Items) then
      Exit;
    LNode := LNode.getNextSibling;
  end;
  Result := LNode = nil;
end;

procedure TDaisyMenuDesigner.AddNodes(AParent: TTreeNode; AItems: TDaisyMenuItems);
var
  I: Integer;
  LNode: TTreeNode;
begin
  for I := 0 to AItems.Count - 1 do
  begin
    LNode := FTree.Items.AddChildObject(AParent, NodeText(AItems[I]), AItems[I]);
    AddNodes(LNode, AItems[I].Items);
  end;
end;

procedure TDaisyMenuDesigner.RebuildTree(ASelect: TDaisyMenuItem);
var
  LCollapsed: TList<Pointer>;
  LSelected: Pointer;
  LNode: TTreeNode;
  I: Integer;
begin
  if FItems = nil then
    Exit;
  LSelected := Pointer(ASelect);
  if (LSelected = nil) and (FTree.Selected <> nil) then
    LSelected := FTree.Selected.Data;
  if FHorizontal then
    ChooseTop(FindInModel(FItems, LSelected));
  LCollapsed := TList<Pointer>.Create;
  Inc(FUpdating);
  try
    SyncBar;
    for I := 0 to FTree.Items.Count - 1 do
      if FTree.Items[I].HasChildren and not FTree.Items[I].Expanded then
        LCollapsed.Add(FTree.Items[I].Data);
    FTree.Items.BeginUpdate;
    try
      FTree.Items.Clear;
      if not FHorizontal then
        AddNodes(nil, FItems)
      else if FTopItem <> nil then
        AddNodes(FTree.Items.AddChildObject(nil, NodeText(FTopItem), FTopItem), FTopItem.Items);
      // Entries keep their collapsed state; new ones start open
      for I := 0 to FTree.Items.Count - 1 do
        if not LCollapsed.Contains(FTree.Items[I].Data) then
          FTree.Items[I].Expanded := True;
      LNode := nil;
      for I := 0 to FTree.Items.Count - 1 do
        if FTree.Items[I].Data = LSelected then
          LNode := FTree.Items[I];
      if (LNode = nil) and (FTree.Items.Count > 0) then
        LNode := FTree.Items[0];
      FTree.Selected := LNode;
      if LNode <> nil then
        LNode.MakeVisible;
    finally
      FTree.Items.EndUpdate;
    end;
  finally
    Dec(FUpdating);
    LCollapsed.Free;
  end;
end;

procedure TDaisyMenuDesigner.UpdateNodeTexts;
var
  I: Integer;
  LText: string;
begin
  for I := 0 to FTree.Items.Count - 1 do
  begin
    LText := NodeText(TDaisyMenuItem(FTree.Items[I].Data));
    if FTree.Items[I].Text <> LText then
      FTree.Items[I].Text := LText;
  end;
  if FHorizontal and BarMatchesModel then
    for I := 0 to FBarItems.Count - 1 do
      SetBarButton(FBar.Controls[I] as TSpeedButton, FBarItems[I]);
end;

procedure TDaisyMenuDesigner.UpdateButtons;
var
  LItem: TDaisyMenuItem;
  LHas, LOnBar: Boolean;
begin
  LItem := SelectedItem;
  LHas := LItem <> nil;
  LOnBar := IsBarEntry(LItem);
  FNewChild.Enabled := LHas;
  FDelete.Enabled := LHas;
  if LOnBar then
  begin
    FMoveUp.Caption := 'Move Left';
    FMoveUp.Hint := 'Move the entry to the left on the menu bar (Ctrl+Left)';
    FMoveDown.Caption := 'Move Right';
    FMoveDown.Hint := 'Move the entry to the right on the menu bar (Ctrl+Right)';
  end
  else
  begin
    FMoveUp.Caption := 'Move Up';
    FMoveUp.Hint := 'Move the entry up (Ctrl+Up)';
    FMoveDown.Caption := 'Move Down';
    FMoveDown.Hint := 'Move the entry down (Ctrl+Down)';
  end;
  FMoveUp.Enabled := CanMove(LItem, False);
  FMoveDown.Enabled := CanMove(LItem, True);
  FIndent.Enabled := LHas and (LItem.Index > 0);
  FOutdent.Enabled := LHas and (LItem.Collection <> FItems);
end;

procedure TDaisyMenuDesigner.UpdateCaptionBox;
var
  LItem: TDaisyMenuItem;
begin
  LItem := SelectedItem;
  Inc(FUpdating);
  try
    FCaption.Enabled := LItem <> nil;
    if LItem <> nil then
      FCaption.Text := LItem.Caption
    else
      FCaption.Text := '';
  finally
    Dec(FUpdating);
  end;
end;

// Changes reported by the IDE (for example from the Object Inspector) are folded into one later refresh
procedure TDaisyMenuDesigner.ScheduleRefresh;
begin
  if FRefreshPending or FClosing or not HandleAllocated then
    Exit;
  FRefreshPending := True;
  PostMessage(Handle, AM_REFRESH, 0, 0);
end;

procedure TDaisyMenuDesigner.AMRefresh(var Msg: TMessage);
begin
  FRefreshPending := False;
  RefreshNow;
end;

procedure TDaisyMenuDesigner.RefreshNow;
var
  LSelect: TDaisyMenuItem;
  LEdit, LLayoutChanged: Boolean;
begin
  if FClosing or (FItems = nil) then
    Exit;
  LSelect := FPendingItem;
  LEdit := FPendingEdit;
  FPendingItem := nil;
  FPendingEdit := False;
  // The menu's orientation or BiDiMode may have changed in the Object Inspector
  LLayoutChanged := ReadLayout;
  if (LSelect <> nil) or LLayoutChanged or not ViewMatchesModel then
  begin
    RebuildTree(LSelect);
    UpdateButtons;
    UpdateCaptionBox;
    if LSelect <> nil then
    begin
      PushSelection;
      if LEdit and FCaption.CanFocus then
      begin
        FCaption.SetFocus;
        FCaption.SelectAll;
      end;
    end;
  end
  else
  begin
    Inc(FUpdating);
    try
      UpdateNodeTexts;
    finally
      Dec(FUpdating);
    end;
    UpdateButtons;
    // Keep the caret where it is while the user types in the box
    if not FCaption.Focused then
      UpdateCaptionBox;
  end;
end;

procedure TDaisyMenuDesigner.PushSelection;
var
  LItem: TDaisyMenuItem;
  LList: IDesignerSelections;
begin
  if FClosing or (Designer = nil) then
    Exit;
  Inc(FUpdating);
  try
    LItem := SelectedItem;
    if LItem <> nil then
    begin
      LList := CreateSelectionList;
      LList.Add(LItem);
      Designer.SetSelections(LList);
    end
    else if FComponent <> nil then
      Designer.SelectComponent(FComponent);
  finally
    Dec(FUpdating);
  end;
end;

procedure TDaisyMenuDesigner.Commit(ASelect: TDaisyMenuItem; AEditCaption: Boolean);
begin
  FPendingItem := ASelect;
  FPendingEdit := AEditCaption;
  if Designer <> nil then
    Designer.Modified;
  RefreshNow;
end;

// Selects AItem, first switching the bar to the top level entry that holds it when needed.
// APush also selects it in the Object Inspector.
procedure TDaisyMenuDesigner.ShowItem(AItem: TDaisyMenuItem; APush: Boolean);
var
  LNode: TTreeNode;
begin
  if AItem = nil then
    Exit;
  if FHorizontal then
  begin
    if TopOf(AItem) = nil then
      Exit;
    if TopOf(AItem) <> FTopItem then
    begin
      RebuildTree(AItem);
      UpdateButtons;
      UpdateCaptionBox;
      if APush then
        PushSelection;
      Exit;
    end;
  end;
  LNode := FindNode(AItem);
  if LNode = nil then
    Exit;
  LNode.MakeVisible;
  if LNode = FTree.Selected then
  begin
    if APush then
      PushSelection;
    Exit;
  end;
  Inc(FUpdating);
  try
    FTree.Selected := LNode;
  finally
    Dec(FUpdating);
  end;
  UpdateButtons;
  UpdateCaptionBox;
  if APush then
    PushSelection;
end;

procedure TDaisyMenuDesigner.SelectItem(AItem: TDaisyMenuItem);
begin
  ShowItem(AItem, True);
end;

procedure TDaisyMenuDesigner.CloseDesigner;
begin
  FClosing := True;
  FItems := nil;
  FComponent := nil;
  Close;
end;

procedure TDaisyMenuDesigner.Activated;
begin
  inherited Activated;
  if (Designer <> nil) and not FClosing then
  begin
    Designer.Activate;
    PushSelection;
  end;
end;

procedure TDaisyMenuDesigner.ItemDeleted(const ADesigner: IDesigner; AItem: TPersistent);
begin
  if (AItem = nil) or FClosing then
    Exit;
  if (FComponent = nil) or (AItem = FComponent) or (csDestroying in FComponent.ComponentState) then
    CloseDesigner
  else
    ScheduleRefresh;
end;

procedure TDaisyMenuDesigner.ItemsModified(const ADesigner: IDesigner);
begin
  if not FClosing then
    ScheduleRefresh;
end;

// Follows the Object Inspector when another entry of this menu gets selected elsewhere
procedure TDaisyMenuDesigner.SelectionChanged(const ADesigner: IDesigner;
  const ASelection: IDesignerSelections);
begin
  if (FUpdating > 0) or FClosing or (FItems = nil) or (ASelection = nil) or (ASelection.Count <> 1) then
    Exit;
  if ASelection[0] is TDaisyMenuItem then
    ShowItem(TDaisyMenuItem(ASelection[0]), False);
end;

procedure TDaisyMenuDesigner.DesignerClosed(const ADesigner: IDesigner; AGoingDormant: Boolean);
begin
  if (Designer = ADesigner) and not FClosing then
    CloseDesigner;
end;

procedure TDaisyMenuDesigner.DesignerClose(Sender: TObject; var Action: TCloseAction);
begin
  if (not FClosing) and (FComponent <> nil) and (Designer <> nil) then
    Designer.SelectComponent(FComponent);
  FClosing := True;
  Action := caFree;
end;

procedure TDaisyMenuDesigner.TreeChange(Sender: TObject; Node: TTreeNode);
begin
  UpdateButtons;
  if FUpdating = 0 then
  begin
    UpdateCaptionBox;
    PushSelection;
  end;
end;

procedure TDaisyMenuDesigner.TreeKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_INSERT:
      if ssCtrl in Shift then
        NewChildClick(nil)
      else
        NewItemClick(nil);
    VK_DELETE:
      DeleteClick(nil);
    VK_UP:
      if (ssCtrl in Shift) and not IsBarEntry(SelectedItem) then
        MoveUpClick(nil)
      else
        Exit;
    VK_DOWN:
      if (ssCtrl in Shift) and not IsBarEntry(SelectedItem) then
        MoveDownClick(nil)
      else
        Exit;
    // On the menu bar these move the entry along it; everywhere else they change its level
    VK_LEFT:
      if not (ssCtrl in Shift) then
        Exit
      else if IsBarEntry(SelectedItem) then
        MoveUpClick(nil)
      else
        OutdentClick(nil);
    VK_RIGHT:
      if not (ssCtrl in Shift) then
        Exit
      else if IsBarEntry(SelectedItem) then
        MoveDownClick(nil)
      else
        IndentClick(nil);
  else
    Exit;
  end;
  Key := 0;
end;

procedure TDaisyMenuDesigner.CaptionChange(Sender: TObject);
var
  LItem: TDaisyMenuItem;
begin
  LItem := SelectedItem;
  if (FUpdating > 0) or (LItem = nil) or (LItem.Caption = FCaption.Text) then
    Exit;
  LItem.Caption := FCaption.Text;
  if ViewMatchesModel then
    UpdateNodeTexts
  else
    ScheduleRefresh;
  if Designer <> nil then
    Designer.Modified;
end;

procedure TDaisyMenuDesigner.CaptionKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    FTree.SetFocus;
  end;
end;

procedure TDaisyMenuDesigner.NewItemClick(Sender: TObject);
var
  LSelected, LNew: TDaisyMenuItem;
begin
  if FItems = nil then
    Exit;
  LSelected := SelectedItem;
  if LSelected <> nil then
  begin
    LNew := (LSelected.Collection as TDaisyMenuItems).Add;
    LNew.Index := LSelected.Index + 1;
  end
  else
    LNew := FItems.Add;
  Commit(LNew, True);
end;

procedure TDaisyMenuDesigner.NewChildClick(Sender: TObject);
var
  LSelected: TDaisyMenuItem;
begin
  LSelected := SelectedItem;
  if LSelected <> nil then
    Commit(LSelected.Items.Add, True);
end;

procedure TDaisyMenuDesigner.NewSeparatorClick(Sender: TObject);
var
  LSelected, LNew: TDaisyMenuItem;
begin
  if FItems = nil then
    Exit;
  LSelected := SelectedItem;
  if LSelected <> nil then
  begin
    LNew := (LSelected.Collection as TDaisyMenuItems).Add;
    LNew.Index := LSelected.Index + 1;
  end
  else
    LNew := FItems.Add;
  LNew.Caption := '-';
  Commit(LNew, False);
end;

procedure TDaisyMenuDesigner.DeleteClick(Sender: TObject);
var
  LSelected, LNext: TDaisyMenuItem;
  LList: TDaisyMenuItems;
begin
  LSelected := SelectedItem;
  if LSelected = nil then
    Exit;
  LList := LSelected.Collection as TDaisyMenuItems;
  if LSelected.Index < LList.Count - 1 then
    LNext := LList[LSelected.Index + 1]
  else if LSelected.Index > 0 then
    LNext := LList[LSelected.Index - 1]
  else
    LNext := OwnerItemOf(LList);
  // Let go of the entry in the tree and the Object Inspector before it is freed
  Inc(FUpdating);
  try
    FTree.Selected := nil;
    if (Designer <> nil) and (FComponent <> nil) then
      Designer.SelectComponent(FComponent);
  finally
    Dec(FUpdating);
  end;
  LSelected.Free;
  Commit(LNext, False);
end;

procedure TDaisyMenuDesigner.MoveUpClick(Sender: TObject);
begin
  MoveItem(False);
end;

procedure TDaisyMenuDesigner.MoveDownClick(Sender: TObject);
begin
  MoveItem(True);
end;

// Moves the entry out of its sub-menu, to just after the entry that held it
procedure TDaisyMenuDesigner.OutdentClick(Sender: TObject);
var
  LSelected, LParent: TDaisyMenuItem;
  LPosition: Integer;
  LTarget: TDaisyMenuItems;
begin
  LSelected := SelectedItem;
  if LSelected = nil then
    Exit;
  LParent := OwnerItemOf(LSelected.Collection as TDaisyMenuItems);
  if LParent = nil then
    Exit;
  LTarget := LParent.Collection as TDaisyMenuItems;
  LPosition := LParent.Index + 1;
  LSelected.Collection := LTarget;
  LSelected.Index := LPosition;
  Commit(LSelected, False);
end;

// Moves the entry into the sub-menu of the entry above it, as its last child
procedure TDaisyMenuDesigner.IndentClick(Sender: TObject);
var
  LSelected, LPrevious: TDaisyMenuItem;
begin
  LSelected := SelectedItem;
  if (LSelected = nil) or (LSelected.Index = 0) then
    Exit;
  LPrevious := (LSelected.Collection as TDaisyMenuItems)[LSelected.Index - 1];
  LSelected.Collection := LPrevious.Items;
  Commit(LSelected, False);
end;

initialization

finalization
  // Open designers belong to Application, so they must go before this package's code does
  if GDesigners <> nil then
  begin
    while GDesigners.Count > 0 do
      GDesigners[GDesigners.Count - 1].Free;
    FreeAndNil(GDesigners);
  end;

end.
