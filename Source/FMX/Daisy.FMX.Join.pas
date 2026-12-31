unit Daisy.FMX.Join;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.Math, System.Generics.Collections,
  FMX.Types, FMX.Controls, Daisy.Theme, Daisy.Containers, Daisy.FMX.Control;

type
  TDaisyFmxJoin = class(TDaisyControl, IDaisyContentObserver)
  strict private
    FDirection: TDaisyJoinDirection;
    FResponsive: Boolean;
    FBreakpoint: Integer;
    FSingleSelect: Boolean;
    FSelectedIndex: Integer;
    FUpdating: Boolean;
    FMembers: TList<TDaisyControl>;
    FOnChange: TNotifyEvent;
    procedure SetDirection(Value: TDaisyJoinDirection);
    procedure SetResponsive(Value: Boolean);
    procedure SetBreakpoint(Value: Integer);
    procedure SetSingleSelect(Value: Boolean);
    procedure SetSelectedIndex(Value: Integer);
    procedure MemberClick(Sender: TObject);
    procedure Changed(const AChild: TFmxObject);
    function FindMember(AControl: TControl): TDaisyControl;
  protected
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    procedure Resize; override;
    procedure SizeChanged; override;
    procedure Loaded; override;
    procedure DoRealign; override;
    procedure DoAddObject(const AObject: TFmxObject); override;
    procedure DoRemoveObject(const AObject: TFmxObject); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure LayoutItems;
    function IsVertical: Boolean;
  published
    property Direction: TDaisyJoinDirection read FDirection write SetDirection default jdHorizontal;
    property Responsive: Boolean read FResponsive write SetResponsive default False;
    property Breakpoint: Integer read FBreakpoint write SetBreakpoint default 768;
    property SingleSelect: Boolean read FSingleSelect write SetSingleSelect default False;
    property SelectedIndex: Integer read FSelectedIndex write SetSelectedIndex default -1;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

constructor TDaisyFmxJoin.Create(AOwner: TComponent);
begin
  inherited;
  FMembers := TList<TDaisyControl>.Create;
  FBreakpoint := 768;
  FSelectedIndex := -1;
  SetBounds(Position.X, Position.Y, 320, 40);
end;

destructor TDaisyFmxJoin.Destroy;
var
  Member: TDaisyControl;
begin
  for Member in FMembers do
  if Member <> nil then begin
    Member.RemoveFreeNotification(Self);
    Member.SetJoinAppearance(DaisyAllCorners, False, nil);
  end;
  FreeAndNil(FMembers);
  inherited;
end;

procedure TDaisyFmxJoin.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (FMembers <> nil) and (AComponent is TDaisyControl) then
    FMembers.Remove(TDaisyControl(AComponent));
end;

function TDaisyFmxJoin.FindMember(AControl: TControl): TDaisyControl;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to AControl.ControlsCount - 1 do
    if AControl.Controls[I].Visible and (AControl.Controls[I].Owner = Owner) then
    begin
      Result := FindMember(AControl.Controls[I]);
      if Result <> nil then Exit;
    end;
  if AControl is TDaisyControl then Result := TDaisyControl(AControl);
end;

function TDaisyFmxJoin.IsVertical: Boolean;
begin
  if FResponsive then
    Result := Width < FBreakpoint
  else
    Result := FDirection = jdVertical;
end;

procedure TDaisyFmxJoin.LayoutItems;
var
  Items: TList<TControl>;
  C: TControl;
  Member: TDaisyControl;
  I: Integer;
  Offset, Extent, Border: Single;
  Vertical: Boolean;
begin
  if FUpdating or (FMembers = nil) or (csLoading in ComponentState) or
    (csDestroying in ComponentState) then Exit;
  FUpdating := True;
  Items := TList<TControl>.Create;
  try
    for Member in FMembers do
    if Member <> nil then begin
      Member.SetJoinAppearance(DaisyAllCorners, False, nil);
      Member.RemoveFreeNotification(Self);
    end;
    FMembers.Clear;
    for I := 0 to ControlsCount - 1 do
      if Controls[I].Visible then Items.Add(Controls[I]);
    Offset := 0;
    Vertical := IsVertical;
    Border := Theme.BorderWidth;
    for I := 0 to Items.Count - 1 do
    begin
      C := Items[I];
      Member := FindMember(C);
      if Member <> nil then
      begin
        Member.SetJoinAppearance(DaisyJoinCorners(I, Items.Count, Vertical, False),
          FSingleSelect and (I = FSelectedIndex), MemberClick);
        Member.FreeNotification(Self);
      end;
      FMembers.Add(Member);
      C.Align := TAlignLayout.None;
      if Vertical then
      begin
        Extent := C.Height;
        C.SetBounds(0, Offset, C.Width, Extent);
      end
      else
      begin
        Extent := C.Width;
        if IsRTL then
          C.SetBounds(Width - Offset - Extent, 0, Extent, C.Height)
        else
          C.SetBounds(Offset, 0, Extent, C.Height);
      end;
      Offset := Offset + Max(0, Extent - Border);
    end;
  finally
    Items.Free;
    FUpdating := False;
  end;
end;

procedure TDaisyFmxJoin.MemberClick(Sender: TObject);
begin
  if FSingleSelect then SetSelectedIndex(FMembers.IndexOf(TDaisyControl(Sender)));
end;

procedure TDaisyFmxJoin.SetSelectedIndex(Value: Integer);
begin
  Value := Max(-1, Value);
  if FSelectedIndex = Value then Exit;
  FSelectedIndex := Value;
  LayoutItems;
  if not (csLoading in ComponentState) and Assigned(FOnChange) then FOnChange(Self);
end;

procedure TDaisyFmxJoin.SetDirection(Value: TDaisyJoinDirection);
begin
  FDirection := Value;
  LayoutItems;
end;

procedure TDaisyFmxJoin.SetResponsive(Value: Boolean);
begin
  FResponsive := Value;
  LayoutItems;
end;

procedure TDaisyFmxJoin.SetBreakpoint(Value: Integer);
begin
  FBreakpoint := Max(1, Value);
  LayoutItems;
end;

procedure TDaisyFmxJoin.SetSingleSelect(Value: Boolean);
begin
  FSingleSelect := Value;
  LayoutItems;
end;

procedure TDaisyFmxJoin.DoAddObject(const AObject: TFmxObject);
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyFmxJoin.DoRemoveObject(const AObject: TFmxObject);
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyFmxJoin.DoRealign;
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyFmxJoin.Changed(const AChild: TFmxObject);
begin
  LayoutItems;
end;

procedure TDaisyFmxJoin.SizeChanged;
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyFmxJoin.Resize;
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyFmxJoin.Loaded;
begin
  inherited;
  LayoutItems;
end;

function TDaisyFmxJoin.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Text := Theme.BaseContent;
end;

function TDaisyFmxJoin.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyFmxJoin.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

end.
