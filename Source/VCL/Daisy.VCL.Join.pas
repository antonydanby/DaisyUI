unit Daisy.VCL.Join;

interface

uses
  System.SysUtils, System.Classes, System.Types, System.Math, System.Generics.Collections,
  Winapi.Messages, Vcl.Controls, Daisy.Theme, Daisy.Containers, Daisy.VCL.Control;

type
  TDaisyJoin = class(TDaisyControl)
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
    procedure CMControlListChange(var Message: TCMControlListChange); message CM_CONTROLLISTCHANGE;
    procedure CMControlChange(var Message: TCMControlChange); message CM_CONTROLCHANGE;
    function FindMember(AControl: TControl): TDaisyControl;
  protected
    function DefaultStyleColors(AState: TDaisyState): TDaisyColors; override;
    function DefaultCornerRadius: Integer; override;
    function DefaultContentPadding: Integer; override;
    procedure Resize; override;
    procedure SizeChanged; override;
    procedure Loaded; override;
    procedure AlignControls(AControl: TControl; var Rect: TRect); override;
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

constructor TDaisyJoin.Create(AOwner: TComponent);
begin
  inherited;
  ControlStyle := ControlStyle + [csAcceptsControls];
  FMembers := TList<TDaisyControl>.Create;
  FBreakpoint := 768;
  FSelectedIndex := -1;
  SetBounds(Left, Top, 320, 40);
end;

destructor TDaisyJoin.Destroy;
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

procedure TDaisyJoin.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited;
  if (Operation = opRemove) and (FMembers <> nil) and (AComponent is TDaisyControl) then
    FMembers.Remove(TDaisyControl(AComponent));
end;

function TDaisyJoin.FindMember(AControl: TControl): TDaisyControl;
var
  I: Integer;
begin
  Result := nil;
  if AControl is TWinControl then
    for I := 0 to TWinControl(AControl).ControlCount - 1 do
      if TWinControl(AControl).Controls[I].Visible and
        (TWinControl(AControl).Controls[I].Owner = Owner) then
      begin
        Result := FindMember(TWinControl(AControl).Controls[I]);
        if Result <> nil then Exit;
      end;
  if AControl is TDaisyControl then
    Result := TDaisyControl(AControl);
end;

function TDaisyJoin.IsVertical: Boolean;
begin
  if FResponsive then
    Result := ClientWidth < ScaleValue(FBreakpoint)
  else
    Result := FDirection = jdVertical;
end;

procedure TDaisyJoin.LayoutItems;
var
  Items: TList<TControl>;
  C: TControl;
  Member: TDaisyControl;
  I, Offset, Extent, Border: Integer;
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
    for I := 0 to ControlCount - 1 do
      if Controls[I].Visible then Items.Add(Controls[I]);
    Offset := 0;
    Vertical := IsVertical;
    Border := ScaleValue(Theme.BorderWidth);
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
      C.Align := alNone;
      if Vertical then
      begin
        Extent := C.Height;
        C.SetBounds(0, Offset, C.Width, Extent);
      end
      else
      begin
        Extent := C.Width;
        if IsRTL then
          C.SetBounds(ClientWidth - Offset - Extent, 0, Extent, C.Height)
        else
          C.SetBounds(Offset, 0, Extent, C.Height);
      end;
      Inc(Offset, Max(0, Extent - Border));
    end;
  finally
    Items.Free;
    FUpdating := False;
  end;
end;

procedure TDaisyJoin.MemberClick(Sender: TObject);
begin
  if FSingleSelect then SetSelectedIndex(FMembers.IndexOf(TDaisyControl(Sender)));
end;

procedure TDaisyJoin.SetSelectedIndex(Value: Integer);
begin
  Value := Max(-1, Value);
  if FSelectedIndex = Value then Exit;
  FSelectedIndex := Value;
  LayoutItems;
  if not (csLoading in ComponentState) and Assigned(FOnChange) then FOnChange(Self);
end;

procedure TDaisyJoin.SetDirection(Value: TDaisyJoinDirection);
begin
  FDirection := Value;
  LayoutItems;
end;

procedure TDaisyJoin.SetResponsive(Value: Boolean);
begin
  FResponsive := Value;
  LayoutItems;
end;

procedure TDaisyJoin.SetBreakpoint(Value: Integer);
begin
  FBreakpoint := Max(1, Value);
  LayoutItems;
end;

procedure TDaisyJoin.SetSingleSelect(Value: Boolean);
begin
  FSingleSelect := Value;
  LayoutItems;
end;

procedure TDaisyJoin.CMControlListChange(var Message: TCMControlListChange);
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyJoin.CMControlChange(var Message: TCMControlChange);
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyJoin.AlignControls(AControl: TControl; var Rect: TRect);
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyJoin.SizeChanged;
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyJoin.Resize;
begin
  inherited;
  LayoutItems;
end;

procedure TDaisyJoin.Loaded;
begin
  inherited;
  LayoutItems;
end;

function TDaisyJoin.DefaultStyleColors(AState: TDaisyState): TDaisyColors;
begin
  Result := Default(TDaisyColors);
  Result.Text := Theme.BaseContent;
end;

function TDaisyJoin.DefaultCornerRadius: Integer;
begin
  Result := 0;
end;

function TDaisyJoin.DefaultContentPadding: Integer;
begin
  Result := 0;
end;

end.
