unit Daisy.Menus;

{
  Framework neutral menu item model shared by TDaisyMenu, TDaisyMainMenu and
  TDaisyPopupMenu (VCL and FMX).
  Must not reference Vcl.* or FMX.* units.
}

interface

uses
  System.SysUtils, System.Classes, System.Rtti, System.Generics.Collections, System.Actions,
  Daisy.Theme, Daisy.Widgets;

type
  TDaisyMenuItem = class;

  // Watches an assigned action so a destroyed action clears the item's reference
  TDaisyMenuActionNotifier = class(TComponent)
  strict private
    FItem: TDaisyMenuItem;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AItem: TDaisyMenuItem); reintroduce;
  end;

  // Keeps Caption/Text, Enabled, Checked, Visible and ShortCut of the item in step
  // with the action. Sync copies them all when the action is assigned (through RTTI,
  // so it works with both the VCL and FMX action classes); after that the action
  // pushes each change through the Set* methods of TContainedActionLink.
  TDaisyMenuItemActionLink = class(TContainedActionLink)
  strict private
    FItem: TDaisyMenuItem;
    FActionAutoCheck: Boolean;
  protected
    procedure AssignClient(AClient: TObject); override;
    procedure Change; override;
    procedure SetAutoCheck(Value: Boolean); override;
    procedure SetCaption(const Value: string); override;
    procedure SetChecked(Value: Boolean); override;
    procedure SetEnabled(Value: Boolean); override;
    procedure SetShortCut(Value: System.Classes.TShortCut); override;
    procedure SetVisible(Value: Boolean); override;
  public
    procedure Sync;
    // The action toggles its own Checked on execute
    property ActionAutoCheck: Boolean read FActionAutoCheck;
  end;

  // Icons in menus are limited to these sizes (pixels)
  TDaisyMenuIconSize = (mis16, mis24, mis32);

  TDaisyMenuOrientation = (moVertical, moHorizontal);

  // The mark a checked radio item shows
  TDaisyMenuRadioMark = (mrmDot, mrmTick);

  // Implemented by the menu components so the design-time menu designer can lay the top
  // level out the way the menu itself does
  IDaisyMenuDesignInfo = interface
    ['{5B1D7A3C-8E42-4F0A-9C6D-2A71E3B8F540}']
    // True when the top level entries run left to right (a menu bar), False when they run top to bottom
    function MenuBarHorizontal: Boolean;
    // True when the menu is mirrored for right-to-left reading
    function MenuMirrored: Boolean;
  end;

  TDaisyMenuItems = class;

  TDaisyMenuItem = class(TCollectionItem)
  strict private
    FCaption: string;
    FIcon: TDaisyIconSource;
    FShortCut: string;
    FBadge: string;
    FEnabled: Boolean;
    FChecked: Boolean;
    FAutoCheck: Boolean;
    FRadioItem: Boolean;
    FGroupIndex: Integer;
    FRadioMark: TDaisyMenuRadioMark;
    FActive: Boolean;
    FExpanded: Boolean;
    FVisible: Boolean;
    FTitle: Boolean;
    FTag: NativeInt;
    FItems: TDaisyMenuItems;
    FOnClick: TNotifyEvent;
    FAction: TBasicAction;
    FActionLink: TDaisyMenuItemActionLink;
    FActionNotifier: TDaisyMenuActionNotifier;
    procedure SetAction(const Value: TBasicAction);
    procedure SetCaption(const Value: string);
    procedure SetIcon(const Value: TDaisyIconSource);
    procedure SetShortCut(const Value: string);
    procedure SetBadge(const Value: string);
    procedure SetEnabled(const Value: Boolean);
    procedure SetChecked(const Value: Boolean);
    procedure SetRadioItem(const Value: Boolean);
    procedure SetGroupIndex(const Value: Integer);
    procedure SetRadioMark(const Value: TDaisyMenuRadioMark);
    procedure TurnSiblingsOff;
    procedure SetActive(const Value: Boolean);
    procedure SetExpanded(const Value: Boolean);
    procedure SetVisible(const Value: Boolean);
    procedure SetTitle(const Value: Boolean);
    procedure SetItems(const Value: TDaisyMenuItems);
    procedure IconChanged(Sender: TObject);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function IsSeparator: Boolean;
    function HasChildren: Boolean;
    // True when the item can show a mark: checked, AutoCheck, a radio item, or a
    // linked action that toggles its own Checked. The popup reserves the mark column for these.
    function Checkable: Boolean;
    // Runs OnClick (and flips Checked when AutoCheck is set; a radio item is only ever checked)
    procedure Click;
    // Lets the action's OnUpdate refresh this item and its children
    procedure UpdateActions;
  published
    // Standard action: supplies Caption, Enabled, Checked, Visible and
    // ShortCut and runs the action's OnExecute when the item is clicked
    property Action: TBasicAction read FAction write SetAction;
    // A caption of '-' is a separator
    property Caption: string read FCaption write SetCaption;
    property Icon: TDaisyIconSource read FIcon write SetIcon;
    // Display text only, for example 'Ctrl+S'
    property ShortCut: string read FShortCut write SetShortCut;
    property Badge: string read FBadge write SetBadge;
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    // Radio items that share a GroupIndex within the same list of items exclude one another:
    // checking one unchecks the others. A checked radio item shows the RadioMark.
    property RadioItem: Boolean read FRadioItem write SetRadioItem default False;
    property GroupIndex: Integer read FGroupIndex write SetGroupIndex default 0;
    // What a checked radio item shows: a dot (the default) or a tick like other checked items
    property RadioMark: TDaisyMenuRadioMark read FRadioMark write SetRadioMark default mrmDot;
    property Checked: Boolean read FChecked write SetChecked default False;
    // Flips Checked when the item is clicked (a radio item is checked instead)
    property AutoCheck: Boolean read FAutoCheck write FAutoCheck default False;
    // Highlights the item in a TDaisyMenu
    property Active: Boolean read FActive write SetActive default False;
    // Whether the child items of a TDaisyMenu entry are shown
    property Expanded: Boolean read FExpanded write SetExpanded default True;
    property Visible: Boolean read FVisible write SetVisible default True;
    // A heading: not clickable, its child items are always shown beneath it
    property Title: Boolean read FTitle write SetTitle default False;
    property Tag: NativeInt read FTag write FTag default 0;
    property Items: TDaisyMenuItems read FItems write SetItems;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  TDaisyMenuItems = class(TOwnedCollection)
  strict private
    FOnChange: TNotifyEvent;
    function GetItem(Index: Integer): TDaisyMenuItem;
    procedure SetItem(Index: Integer; const Value: TDaisyMenuItem);
  protected
    procedure Update(Item: TCollectionItem); override;
  public
    constructor Create(AOwner: TPersistent);
    function Add: TDaisyMenuItem;
    function AddItem(const ACaption: string): TDaisyMenuItem;
    property Items[Index: Integer]: TDaisyMenuItem read GetItem write SetItem; default;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TDaisyMenuItemEvent = procedure(Sender: TObject; AItem: TDaisyMenuItem) of object;

  TDaisyMenuRow = record
    Item: TDaisyMenuItem;
    Level: Integer;
  end;

  TDaisyMenuChevron = (mcNone, mcRight, mcDown, mcUp);

  // Which side of its anchor a popup opens on; pdAuto lets the popup choose (below or beside)
  TDaisyPopupSide = (pdAuto, pdBelow, pdAbove, pdLeft, pdRight);

  // How one menu row is drawn; shared by the menu, menu bar and popup menu
  TDaisyMenuRowStyle = record
    Hot: Boolean;
    Active: Boolean;
    IconPx: Integer;
    // Leave room for an icon / check mark even when this item has none
    ReserveIcon: Boolean;
    IconsOnly: Boolean;
    ShowExtras: Boolean; // short cut and badge
    Chevron: TDaisyMenuChevron;
    // Caps the corner of the hot / active fill (in pixels) so a drop down keeps it inside its border
    LimitRadius: Boolean;
    MaxRadius: Integer;
  end;

const
  CMenuCheckPath = 'M5 12l5 5l10 -10';
  CMenuRightPath = 'M9 6l6 6l-6 6';
  CMenuDownPath = 'M6 9l6 6l6 -6';
  CMenuUpPath = 'M6 15l6 -6l6 6';

function DaisyMenuIconPixels(ASize: TDaisyMenuIconSize): Integer;
// Row height used by every menu at a given size (logical pixels)
function DaisyMenuRowHeight(ASize: TDaisySize): Integer;
// The visible items of AItems as a flat list; collapsed branches are skipped. With AFlyout the
// children of an item are never listed (they open in a popup), whatever its Expanded says;
// Expanded itself is left alone so it is back when the menu stops being a flyout.
procedure DaisyFlattenMenu(AItems: TDaisyMenuItems; ARows: TList<TDaisyMenuRow>;
  AFlyout: Boolean = False);

implementation

function DaisyMenuIconPixels(ASize: TDaisyMenuIconSize): Integer;
begin
  case ASize of
    mis16: Result := 16;
    mis24: Result := 24;
  else
    Result := 32;
  end;
end;

function DaisyMenuRowHeight(ASize: TDaisySize): Integer;
begin
  case ASize of
    dzXS: Result := 24;
    dzSM: Result := 30;
    dzMD: Result := 36;
    dzLG: Result := 44;
    dzXL: Result := 52;
  else
    Result := 36;
  end;
end;

procedure DaisyFlattenMenu(AItems: TDaisyMenuItems; ARows: TList<TDaisyMenuRow>;
  AFlyout: Boolean);

  procedure Walk(AList: TDaisyMenuItems; ALevel: Integer);
  var
    I: Integer;
    LRow: TDaisyMenuRow;
  begin
    for I := 0 to AList.Count - 1 do
    begin
      if not AList[I].Visible then
        Continue;
      LRow.Item := AList[I];
      LRow.Level := ALevel;
      ARows.Add(LRow);
      if AList[I].HasChildren and (AList[I].Title or (AList[I].Expanded and not AFlyout)) then
        Walk(AList[I].Items, ALevel + 1);
    end;
  end;

begin
  ARows.Clear;
  Walk(AItems, 0);
end;

{ TDaisyMenuItem }

constructor TDaisyMenuItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FEnabled := True;
  FExpanded := True;
  FVisible := True;
  FCaption := 'Item ' + IntToStr(ID + 1);
  FIcon := TDaisyIconSource.Create(IconChanged);
  FItems := TDaisyMenuItems.Create(Self);
end;

destructor TDaisyMenuItem.Destroy;
begin
  FreeAndNil(FActionLink);
  FAction := nil;
  FActionNotifier.Free;
  FItems.Free;
  FIcon.Free;
  inherited Destroy;
end;

procedure TDaisyMenuItem.Assign(Source: TPersistent);
var
  LSource: TDaisyMenuItem;
begin
  if Source is TDaisyMenuItem then
  begin
    LSource := TDaisyMenuItem(Source);
    FCaption := LSource.FCaption;
    FIcon.Assign(LSource.FIcon);
    FShortCut := LSource.FShortCut;
    FBadge := LSource.FBadge;
    FEnabled := LSource.FEnabled;
    FChecked := LSource.FChecked;
    FAutoCheck := LSource.FAutoCheck;
    FRadioItem := LSource.FRadioItem;
    FGroupIndex := LSource.FGroupIndex;
    FRadioMark := LSource.FRadioMark;
    FActive := LSource.FActive;
    FExpanded := LSource.FExpanded;
    FVisible := LSource.FVisible;
    FTitle := LSource.FTitle;
    FTag := LSource.FTag;
    FItems.Assign(LSource.FItems);
    FOnClick := LSource.FOnClick;
    SetAction(LSource.FAction);
    Changed(False);
  end
  else
    inherited Assign(Source);
end;

function TDaisyMenuItem.GetDisplayName: string;
begin
  Result := FCaption;
  if Result = '' then
    Result := inherited GetDisplayName;
end;

function TDaisyMenuItem.IsSeparator: Boolean;
begin
  Result := FCaption = '-';
end;

function TDaisyMenuItem.HasChildren: Boolean;
begin
  Result := FItems.Count > 0;
end;

function TDaisyMenuItem.Checkable: Boolean;
begin
  Result := FChecked or FAutoCheck or FRadioItem or
    (Assigned(FActionLink) and FActionLink.ActionAutoCheck);
end;

procedure TDaisyMenuItem.Click;
begin
  if FAutoCheck then
  begin
    if FRadioItem then
      SetChecked(True)
    else
      SetChecked(not FChecked);
  end;
  if Assigned(FOnClick) then
    FOnClick(Self);
  if Assigned(FActionLink) then
    FActionLink.Execute(nil);
end;

procedure TDaisyMenuItem.SetAction(const Value: TBasicAction);
begin
  if Value = FAction then
    Exit;
  if Assigned(FActionLink) then
    FreeAndNil(FActionLink);
  FAction := Value;
  if Assigned(Value) then
  begin
    if FActionNotifier = nil then
      FActionNotifier := TDaisyMenuActionNotifier.Create(Self);
    Value.FreeNotification(FActionNotifier);
    FActionLink := TDaisyMenuItemActionLink.Create(Self);
    FActionLink.Action := Value;
    FActionLink.Sync;
  end;
  Changed(False);
end;

procedure TDaisyMenuItem.UpdateActions;
var
  I: Integer;
begin
  if Assigned(FActionLink) then
    FActionLink.Update;
  for I := 0 to FItems.Count - 1 do
    FItems[I].UpdateActions;
end;

procedure TDaisyMenuItem.IconChanged(Sender: TObject);
begin
  Changed(False);
end;

procedure TDaisyMenuItem.SetCaption(const Value: string);
begin
  if FCaption <> Value then
  begin
    FCaption := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetIcon(const Value: TDaisyIconSource);
begin
  FIcon.Assign(Value);
end;

procedure TDaisyMenuItem.SetShortCut(const Value: string);
begin
  if FShortCut <> Value then
  begin
    FShortCut := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetBadge(const Value: string);
begin
  if FBadge <> Value then
  begin
    FBadge := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetChecked(const Value: Boolean);
begin
  if FChecked <> Value then
  begin
    FChecked := Value;
    Changed(False);
  end;
  // Also when already checked, so a group that was loaded inconsistent is put right
  if Value and FRadioItem then
    TurnSiblingsOff;
end;

procedure TDaisyMenuItem.SetRadioItem(const Value: Boolean);
begin
  if FRadioItem <> Value then
  begin
    FRadioItem := Value;
    if FRadioItem and FChecked then
      TurnSiblingsOff;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetGroupIndex(const Value: Integer);
begin
  if FGroupIndex <> Value then
  begin
    FGroupIndex := Value;
    if FRadioItem and FChecked then
      TurnSiblingsOff;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetRadioMark(const Value: TDaisyMenuRadioMark);
begin
  if FRadioMark <> Value then
  begin
    FRadioMark := Value;
    Changed(False);
  end;
end;

// Unchecks the other radio items of this group (those in the same list of items)
procedure TDaisyMenuItem.TurnSiblingsOff;
var
  I: Integer;
  LSibling: TDaisyMenuItem;
begin
  if Collection = nil then
    Exit;
  for I := 0 to Collection.Count - 1 do
  begin
    LSibling := TDaisyMenuItem(Collection.Items[I]);
    if (LSibling <> Self) and LSibling.FRadioItem and LSibling.FChecked and
      (LSibling.FGroupIndex = FGroupIndex) then
      LSibling.SetChecked(False);
  end;
end;

procedure TDaisyMenuItem.SetActive(const Value: Boolean);
begin
  if FActive <> Value then
  begin
    FActive := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetExpanded(const Value: Boolean);
begin
  if FExpanded <> Value then
  begin
    FExpanded := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetVisible(const Value: Boolean);
begin
  if FVisible <> Value then
  begin
    FVisible := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetTitle(const Value: Boolean);
begin
  if FTitle <> Value then
  begin
    FTitle := Value;
    Changed(False);
  end;
end;

procedure TDaisyMenuItem.SetItems(const Value: TDaisyMenuItems);
begin
  FItems.Assign(Value);
end;

{ TDaisyMenuActionNotifier }

constructor TDaisyMenuActionNotifier.Create(AItem: TDaisyMenuItem);
begin
  inherited Create(nil);
  FItem := AItem;
end;

procedure TDaisyMenuActionNotifier.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and Assigned(FItem) and (AComponent = FItem.Action) then
    FItem.Action := nil;
end;

{ TDaisyMenuItemActionLink }

procedure TDaisyMenuItemActionLink.AssignClient(AClient: TObject);
begin
  FItem := AClient as TDaisyMenuItem;
end;

procedure TDaisyMenuItemActionLink.Change;
begin
  inherited;
  Sync;
end;

function ShortCutText(AShortCut: Integer): string;
var
  LKey: Integer;
begin
  Result := '';
  if AShortCut and scCtrl <> 0 then
    Result := Result + 'Ctrl+';
  if AShortCut and scAlt <> 0 then
    Result := Result + 'Alt+';
  if AShortCut and scShift <> 0 then
    Result := Result + 'Shift+';
  LKey := AShortCut and $0FFF;
  case LKey of
    $30..$39, $41..$5A: Result := Result + Char(LKey);
    $70..$87: Result := Result + 'F' + IntToStr(LKey - $6F);
    $2E: Result := Result + 'Del';
    $2D: Result := Result + 'Ins';
    $20: Result := Result + 'Space';
    $0D: Result := Result + 'Enter';
    $1B: Result := Result + 'Esc';
  else
    Result := '';
  end;
end;

procedure TDaisyMenuItemActionLink.SetAutoCheck(Value: Boolean);
begin
  FActionAutoCheck := Value;
  if FItem <> nil then
    FItem.Changed(False);
end;

procedure TDaisyMenuItemActionLink.SetCaption(const Value: string);
begin
  if FItem <> nil then
    FItem.Caption := Value;
end;

procedure TDaisyMenuItemActionLink.SetChecked(Value: Boolean);
begin
  if FItem <> nil then
    FItem.Checked := Value;
end;

procedure TDaisyMenuItemActionLink.SetEnabled(Value: Boolean);
begin
  if FItem <> nil then
    FItem.Enabled := Value;
end;

procedure TDaisyMenuItemActionLink.SetShortCut(Value: System.Classes.TShortCut);
begin
  if (FItem <> nil) and (Value <> 0) then
    FItem.ShortCut := ShortCutText(Value);
end;

procedure TDaisyMenuItemActionLink.SetVisible(Value: Boolean);
begin
  if FItem <> nil then
    FItem.Visible := Value;
end;

procedure TDaisyMenuItemActionLink.Sync;
var
  LCtx: TRttiContext;
  LType: TRttiType;
  LProp: TRttiProperty;
  LValue: TValue;

  function Find(const AName: string): Boolean;
  begin
    LProp := LType.GetProperty(AName);
    Result := Assigned(LProp) and LProp.IsReadable;
    if Result then
      LValue := LProp.GetValue(Action);
  end;

begin
  if (FItem = nil) or (Action = nil) then
    Exit;
  LCtx := TRttiContext.Create;
  try
    LType := LCtx.GetType(Action.ClassType);
    if Find('Caption') or Find('Text') then
      FItem.Caption := LValue.AsString;
    if Find('Enabled') then
      FItem.Enabled := LValue.AsBoolean;
    if Find('Checked') then
      FItem.Checked := LValue.AsBoolean;
    if Find('AutoCheck') then
      FActionAutoCheck := LValue.AsBoolean;
    if Find('Visible') then
      FItem.Visible := LValue.AsBoolean;
    if Find('ShortCut') and (LValue.AsInteger <> 0) then
      FItem.ShortCut := ShortCutText(LValue.AsInteger);
  finally
    LCtx.Free;
  end;
end;

{ TDaisyMenuItems }

constructor TDaisyMenuItems.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TDaisyMenuItem);
end;

function TDaisyMenuItems.Add: TDaisyMenuItem;
begin
  Result := TDaisyMenuItem(inherited Add);
end;

function TDaisyMenuItems.AddItem(const ACaption: string): TDaisyMenuItem;
begin
  Result := Add;
  Result.Caption := ACaption;
end;

function TDaisyMenuItems.GetItem(Index: Integer): TDaisyMenuItem;
begin
  Result := TDaisyMenuItem(inherited GetItem(Index));
end;

procedure TDaisyMenuItems.SetItem(Index: Integer; const Value: TDaisyMenuItem);
begin
  inherited SetItem(Index, Value);
end;

procedure TDaisyMenuItems.Update(Item: TCollectionItem);
begin
  inherited;
  if Assigned(FOnChange) then
    FOnChange(Self);
  // A change deep in the tree must reach the control that owns the root collection
  if GetOwner is TDaisyMenuItem then
    TDaisyMenuItem(GetOwner).Changed(False);
end;

end.
