program ContainerTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes,
{$IFDEF CONTAINERS_FMX}
  FMX.Forms, FMX.Types, FMX.Controls,
  Daisy.FMX.Control, Daisy.FMX.Join, Daisy.FMX.ScrollBox, Daisy.FMX.Button,
{$ELSE}
  Winapi.Windows, Winapi.Messages, Vcl.Forms, Vcl.Controls,
  Daisy.VCL.Control, Daisy.VCL.Join, Daisy.VCL.ScrollBox, Daisy.VCL.Button,
{$ENDIF}
  Daisy.Theme, Daisy.Containers;

type
{$IFDEF CONTAINERS_FMX}
  TJoin = TDaisyFmxJoin;
  TScrollBox = TDaisyFmxScrollBox;
  TButton = TDaisyFmxButton;
{$ELSE}
  TJoin = TDaisyJoin;
  TScrollBox = TDaisyScrollBox;
  TButton = TDaisyButton;
{$ENDIF}
  TScrollAccess = class(TScrollBox);
  TEvents = class
    Changes, Clicks, Scrolls: Integer;
    procedure Change(Sender: TObject);
    procedure Click(Sender: TObject);
    procedure Scroll(Sender: TObject);
  end;

procedure TEvents.Change(Sender: TObject);
begin
  Inc(Changes);
end;

procedure TEvents.Click(Sender: TObject);
begin
  Inc(Clicks);
end;

procedure TEvents.Scroll(Sender: TObject);
begin
  Inc(Scrolls);
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then raise Exception.Create(AMessage);
end;

function LeftOf(C: TControl): Integer;
begin
{$IFDEF CONTAINERS_FMX}
  Result := Round(C.Position.X);
{$ELSE}
  Result := C.Left;
{$ENDIF}
end;

function TopOf(C: TControl): Integer;
begin
{$IFDEF CONTAINERS_FMX}
  Result := Round(C.Position.Y);
{$ELSE}
  Result := C.Top;
{$ENDIF}
end;

procedure TestJoin(F: TForm; Events: TEvents);
var
  J: TJoin;
  B: array[0..2] of TButton;
  I: Integer;
  SavedWidth: Single;
begin
  J := TJoin.Create(F);
  try
    J.Parent := F;
    J.SetBounds(0, 0, 360, 140);
    for I := 0 to 2 do
    begin
      B[I] := TButton.Create(J);
      B[I].SetBounds(0, 0, 100, 40);
      B[I].CornerRadius := 16;
      B[I].Parent := J;
    end;
    J.LayoutItems;
    Check(LeftOf(B[1]) = 100 - DaisyGetTheme(dtLight).BorderWidth,
      'Horizontal join does not share its inner border');
    Check(B[0].JoinCorners = [dcTopLeft, dcBottomLeft], 'First join corners');
    Check(B[1].JoinCorners = [], 'Middle join corners');
    Check(B[2].JoinCorners = [dcTopRight, dcBottomRight], 'Last join corners');
    J.Direction := jdVertical;
    Check(TopOf(B[1]) = 40 - DaisyGetTheme(dtLight).BorderWidth, 'Vertical join bounds');
    Check(B[0].JoinCorners = [dcTopLeft, dcTopRight], 'Vertical first corners');
    Check(B[2].JoinCorners = [dcBottomLeft, dcBottomRight], 'Vertical last corners');
    J.Responsive := True;
    J.Breakpoint := 300;
    SavedWidth := B[0].Width;
    for I := 1 to 5 do
    begin
      J.Width := 280;
      Check(J.IsVertical, 'Responsive join did not become vertical');
      J.Width := 360;
      Check(not J.IsVertical, 'Responsive join did not become horizontal');
      Check(B[0].Width = SavedWidth, 'Responsive layout destroyed item dimensions');
    end;
    J.SingleSelect := True;
    J.OnChange := Events.Change;
    B[1].OnClick := Events.Click;
    B[1].Click;
    B[1].Click;
    Check((J.SelectedIndex = 1) and (Events.Changes = 1) and (Events.Clicks = 2),
      'Single selection must preserve OnClick and emit one change');
    B[1].Visible := False;
    Check(LeftOf(B[2]) = LeftOf(B[0]) + Round(B[0].Width) - 1, 'Hidden join item leaves a gap');
    J.ParentBiDiMode := False;
    J.BiDiMode := bdRightToLeft;
    Check(LeftOf(B[0]) > LeftOf(B[2]), 'RTL join order');
    B[2].Parent := F;
    Check(B[2].JoinCorners = DaisyAllCorners, 'Reparented member retained join corners');
    Check(B[2].CornerRadius = 16, 'Join overwrote user radius');
    B[2].Free;
    B[0].Free;
  finally
    J.Free;
  end;
end;

procedure TestScroll(F: TForm; Events: TEvents);
var
  S: TScrollBox;
  B: TButton;
  Stream, TextStream: TMemoryStream;
  Copy: TScrollBox;
  Text: AnsiString;
  Key: Word;
  OldPosition: Integer;
{$IFDEF CONTAINERS_FMX}
  Handled: Boolean;
  KeyChar: WideChar;
{$ENDIF}
begin
  S := TScrollBox.Create(F);
  Stream := TMemoryStream.Create;
  TextStream := TMemoryStream.Create;
  try
    S.Parent := F;
    S.SetBounds(0, 160, 240, 180);
    B := TButton.Create(S);
    B.Name := 'FarButton';
    B.SetBounds(500, 700, 100, 40);
    B.Parent := S;
    Check(B.Parent = S.Content, 'ScrollBox must redirect designer children to content');
    Check((S.ExtentWidth = 600) and (S.ExtentHeight = 740), 'Automatic content extents');
    S.OnScroll := Events.Scroll;
    S.ScrollTo(MaxInt, MaxInt);
    Check((S.HorzPosition = S.ExtentWidth - S.ViewWidth) and
      (S.VertPosition = S.ExtentHeight - S.ViewHeight), 'Scroll position did not clamp');
    Check(Events.Scrolls = 1, 'Clamping emitted duplicate scroll notifications');
    S.ScrollTo(MaxInt, MaxInt);
    Check(Events.Scrolls = 1, 'Unchanged clamped position emitted a scroll event');
    S.ScrollTo(0, 0);
    S.ScrollInView(B);
    Check((S.HorzPosition > 0) and (S.VertPosition > 0), 'ScrollInView failed');
    Check((LeftOf(B) = 500) and (TopOf(B) = 700), 'Scrolling changed child coordinates');
    S.ScrollTo(0, 0);
{$IFDEF CONTAINERS_FMX}
    Handled := False;
    TScrollAccess(S).MouseWheel([], -120, Handled);
    Check(Handled and (S.VertPosition = 40), 'Mouse wheel did not scroll vertically');
    Handled := False;
    TScrollAccess(S).MouseWheel([ssShift], -120, Handled);
{$ELSE}
    TScrollAccess(S).DoMouseWheel([], -120, Point(0, 0));
    Check(S.VertPosition = 40, 'Mouse wheel did not scroll vertically');
    TScrollAccess(S).DoMouseWheel([ssShift], -120, Point(0, 0));
{$ENDIF}
    Check(S.HorzPosition = 40, 'Shift-wheel did not scroll horizontally');
    S.ScrollTo(0, 0);
    TScrollAccess(S).MouseDown(TMouseButton.mbLeft, [], Round(S.Width) - 6, 8);
    Check(S.VertPosition < 3, 'Grabbing the thumb moved the viewport');
    TScrollAccess(S).MouseMove([ssLeft], Round(S.Width) - 6, S.ViewHeight - 3);
    TScrollAccess(S).MouseUp(TMouseButton.mbLeft, [], Round(S.Width) - 6, S.ViewHeight - 3);
    Check(S.VertPosition = S.ExtentHeight - S.ViewHeight, 'Vertical thumb could not reach end');
    S.ScrollTo(0, 0);
    TScrollAccess(S).MouseDown(TMouseButton.mbLeft, [], 8, Round(S.Height) - 6);
    TScrollAccess(S).MouseMove([ssLeft], S.ViewWidth - 3, Round(S.Height) - 6);
    TScrollAccess(S).MouseUp(TMouseButton.mbLeft, [], S.ViewWidth - 3, Round(S.Height) - 6);
    Check(S.HorzPosition = S.ExtentWidth - S.ViewWidth, 'Horizontal thumb could not reach end');
{$IFNDEF CONTAINERS_FMX}
    Check(S.Perform(WM_GETDLGCODE, 0, 0) and DLGC_WANTARROWS <> 0,
      'Dialog navigation intercepts ScrollBox arrow keys');
    S.ScrollTo(0, 0);
    B.SetFocus;
    Check(S.VertPosition > 0, 'VCL focus navigation did not reveal the child');
{$ENDIF}
    Key := vkEnd;
{$IFDEF CONTAINERS_FMX}
    KeyChar := #0;
    TScrollAccess(S).KeyDown(Key, KeyChar, []);
{$ELSE}
    TScrollAccess(S).KeyDown(Key, []);
{$ENDIF}
    Check((Key = 0) and (S.VertPosition = S.ExtentHeight - S.ViewHeight), 'Keyboard End');
    S.OnScroll := nil;
    Stream.WriteComponent(S);
    Stream.Position := 0;
    ObjectBinaryToText(Stream, TextStream);
    SetLength(Text, TextStream.Size);
    TextStream.Position := 0;
    TextStream.ReadBuffer(Text[1], Length(Text));
    Check(Pos('FarButton', string(Text)) > 0, 'Stream lost content children');
    Check(Pos('ScrollSurface', string(Text)) = 0, 'Stream exposed internal surfaces');
    Stream.Position := 0;
    Copy := TScrollBox.Create(F);
    try
      Copy.Parent := F;
      Stream.ReadComponent(Copy);
      Copy.UpdateScrollBars;
      Check((Copy.FindComponent('FarButton') is TButton) and
        (TButton(Copy.FindComponent('FarButton')).Parent = Copy.Content),
        'Streaming did not restore child parenting');
      Check((Copy.ExtentWidth = 600) and (Copy.VertPosition > 0), 'Streaming lost range/position');
    finally
      Copy.Free;
    end;
    B.Visible := False;
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Hidden content did not shrink range');
    B.Visible := True;
    S.ScrollTo(100, 200);
    B.Free;
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Removed content did not shrink range');
    S.ContentWidth := 800;
    S.ContentHeight := 900;
    S.ScrollTo(100, 200);
    S.SetBounds(0, 160, 1000, 1000);
    Check((S.HorzPosition = 0) and (S.VertPosition = 0), 'Resize did not clamp positions');
    S.ContentWidth := 0;
    S.ContentHeight := 0;
    B := TButton.Create(S);
    B.Parent := S;
{$IFDEF CONTAINERS_FMX}
    B.Align := TAlignLayout.Client;
{$ELSE}
    B.Align := alClient;
{$ENDIF}
    S.SetBounds(0, 160, 240, 180);
    S.UpdateScrollBars;
    Check((S.ExtentWidth = S.ViewWidth) and (S.ExtentHeight = S.ViewHeight),
      'Client-aligned content retained stale oversized extents after resize');
    S.ContentHeight := 800;
    S.ScrollTo(0, 100);
    OldPosition := S.VertPosition;
    S.ParentBiDiMode := False;
    S.BiDiMode := bdRightToLeft;
    S.UpdateScrollBars;
    S.ScrollBy(0, 40);
    Check(S.VertPosition = OldPosition + 40, 'RTL scrolling changed logical positions');
  finally
    TextStream.Free;
    Stream.Free;
    S.Free;
  end;
end;

var
  F: TForm;
  Events: TEvents;
begin
  try
    Application.Initialize;
    DaisyThemes.Current := dtLight;
    System.Classes.RegisterClass(TScrollBox);
    System.Classes.RegisterClass(TButton);
    F := TForm.CreateNew(nil);
    Events := TEvents.Create;
    try
      F.ClientWidth := 800;
      F.ClientHeight := 600;
      F.Show;
      Application.ProcessMessages;
      Writeln('Join');
      TestJoin(F, Events);
      Writeln('ScrollBox');
      TestScroll(F, Events);
    finally
      Events.Free;
      F.Free;
    end;
    Writeln('PASS Join and ScrollBox layout, interactions, range and streaming');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
