program SelectTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.Math,
{$IFDEF SELECT_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.Control, Daisy.FMX.Select,
  MainFMX in '..\Demos\Demo-Input\MainFMX.pas',
{$ELSE}
  Winapi.Windows, Vcl.Forms, Vcl.Graphics, Vcl.Imaging.pngimage, Daisy.VCL.Control, Daisy.VCL.Select,
  MainVCL in '..\Demos\Demo-Input\MainVCL.pas',
{$ENDIF}
  Daisy.Theme, Daisy.Widgets;

type
{$IFDEF SELECT_FMX}
  TSelect = TDaisyFmxSelect;
  TPopup = TDaisyFmxSelectPopup;
{$ELSE}
  TSelect = TDaisySelect;
  TPopup = TDaisySelectPopup;
{$ENDIF}
  TSelectAccess = class(TSelect)
    procedure Press(AKey: Word);
  end;
  TPopupAccess = class(TPopup)
    procedure ChooseSecondRow;
    procedure WheelDown;
  end;
  TChanges = class
    Count: Integer;
    procedure Changed(Sender: TObject);
  end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then
    raise Exception.Create(AMessage);
end;

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 3 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(10);
  end;
end;

procedure TChanges.Changed(Sender: TObject);
begin
  Inc(Count);
end;

procedure TSelectAccess.Press(AKey: Word);
{$IFDEF SELECT_FMX}
var
  C: WideChar;
{$ENDIF}
begin
{$IFDEF SELECT_FMX}
  C := #0;
  KeyDown(AKey, C, []);
{$ELSE}
  KeyDown(AKey, []);
{$ENDIF}
end;

procedure TPopupAccess.ChooseSecondRow;
begin
  MouseUp(TMouseButton.mbLeft, [], 20, 52);
end;

procedure TPopupAccess.WheelDown;
{$IFDEF SELECT_FMX}
var
  Handled: Boolean;
{$ENDIF}
begin
{$IFDEF SELECT_FMX}
  Handled := False;
  MouseWheel([], -120, Handled);
  Check(Handled, 'Popup did not consume wheel input');
{$ELSE}
  DoMouseWheel([], -120, Point(0, 0));
{$ENDIF}
end;

function PopupOf(S: TSelect): TPopup;
var
  I: Integer;
begin
  for I := 0 to S.ComponentCount - 1 do
    if S.Components[I] is TPopup then
      Exit(TPopup(S.Components[I]));
  raise Exception.Create('Select did not create its popup');
end;

procedure CheckColour(C: TDaisyControl; const AName: string; ATop: Integer = 4;
  ABottom: Integer = -1);
var
  Bitmap: TBitmap;
  X, Y, Count: Integer;
  Pixel: TAlphaColor;
  R, G, B: Byte;
{$IFDEF SELECT_FMX}
  Data: TBitmapData;
{$ELSE}
  PNG: TPNGImage;
{$ENDIF}
begin
  Pump;
{$IFDEF SELECT_FMX}
  Bitmap := C.MakeScreenshot;
{$ELSE}
  Bitmap := TBitmap.Create;
  Bitmap.SetSize(C.Width, C.Height);
  C.PaintTo(Bitmap.Canvas, 0, 0);
{$ENDIF}
  try
    if ABottom < 0 then
      ABottom := Bitmap.Height - 4;
    Count := 0;
{$IFDEF SELECT_FMX}
    Check(Bitmap.Map(TMapAccess.Read, Data), 'Could not map screenshot');
    try
{$ENDIF}
      for Y := ATop to Min(ABottom, Bitmap.Height - 4) - 1 do
        for X := 8 to Bitmap.Width - 8 do
        begin
{$IFDEF SELECT_FMX}
          Pixel := Data.GetPixel(X, Y);
          R := TAlphaColorRec(Pixel).R;
          G := TAlphaColorRec(Pixel).G;
          B := TAlphaColorRec(Pixel).B;
{$ELSE}
          Pixel := ColorToRGB(Bitmap.Canvas.Pixels[X, Y]);
          R := GetRValue(Pixel);
          G := GetGValue(Pixel);
          B := GetBValue(Pixel);
{$ENDIF}
          if Max(R, Max(G, B)) - Min(R, Min(G, B)) > 60 then
            Inc(Count);
        end;
{$IFDEF SELECT_FMX}
    finally
      Bitmap.Unmap(Data);
    end;
    Bitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + AName + '.png');
{$ELSE}
    PNG := TPNGImage.Create;
    try
      PNG.Assign(Bitmap);
      PNG.SaveToFile(ExtractFilePath(ParamStr(0)) + AName + '.png');
    finally
      PNG.Free;
    end;
{$ENDIF}
    Check(Count >= 25, AName + ': no coloured image pixels (' + IntToStr(Count) + ')');
  finally
    Bitmap.Free;
  end;
end;

procedure TestRendering(F: TPaletteDemoForm);
var
  Dark, RTL: Boolean;
  S: TSelect;
  Name: string;
begin
  for Dark := False to True do
  begin
    if Dark then F.Styler.ApplyTheme(dtDark) else F.Styler.ApplyTheme(dtLight);
    for RTL := False to True do
    begin
      F.chkRTL.Checked := RTL;
      F.RTLChange(F.chkRTL);
      for S in [F.selEmojiOnly, F.selSVGOnly, F.selSVGCaption] do
      begin
        S.ItemIndex := 0;
        Name := S.Name + '-' + BoolToStr(Dark, True) + '-' + BoolToStr(RTL, True);
        CheckColour(S, Name, 28, 68);
        S.DropDown;
        Check(S.IsOpen, 'Image-only select did not open: ' + Name);
        try
          CheckColour(PopupOf(S), Name + '-popup', 8, 40);
        finally
          S.CloseUp;
        end;
      end;
    end;
  end;
  F.Styler.ApplyTheme(dtLight);
  F.chkRTL.Checked := False;
  F.RTLChange(F.chkRTL);
end;

{$IFDEF SELECT_FMX}
procedure TestPastelPopupShape(F: TPaletteDemoForm);
var
  Popup: TPopup;
  Items: TStringList;
  Bitmap: TBitmap;
  Data: TBitmapData;
  Pixel: TAlphaColorRec;
begin
  F.Styler.ApplyTheme(dtPastel);
  Popup := TPopup.Create(F);
  Items := TStringList.Create;
  try
    Items.Add('');
    Items.Add('');
    Popup.Parent := F;
    Popup.Popup(Items, 0, 34, 40, 40, 220);
    Pump;
    Bitmap := Popup.MakeScreenshot;
    try
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Could not map Pastel popup screenshot');
      try
        Pixel.Color := Data.GetPixel(8, 12);
        Check(Pixel.R < 245, 'Pastel popup selection has an over-rounded, pointed end');
      finally
        Bitmap.Unmap(Data);
      end;
    finally
      Bitmap.Free;
    end;
    Popup.MoveHot(1);
    Pump;
    Bitmap := Popup.MakeScreenshot;
    try
      Check(Bitmap.Map(TMapAccess.Read, Data), 'Could not map selected Pastel popup screenshot');
      try
        Pixel.Color := Data.GetPixel(8, 12);
        Check(Pixel.R < 250, 'Pastel selected row has an over-rounded, pointed end');
      finally
        Bitmap.Unmap(Data);
      end;
    finally
      Bitmap.Free;
    end;
  finally
    Popup.Close;
    Popup.Free;
    Items.Free;
    F.Styler.ApplyTheme(dtLight);
  end;
end;
{$ENDIF}

procedure TestChoices(F: TPaletteDemoForm);
var
  S, Copy: TSelect;
  Changes: TChanges;
  Stream: TMemoryStream;
  I: Integer;
begin
  S := TSelect.Create(nil);
  Copy := TSelect.Create(nil);
  Changes := TChanges.Create;
  Stream := TMemoryStream.Create;
  try
    S.Parent := F;
    Copy.Parent := F;
    S.SetBounds(24, 200, 190, 40);
    Copy.SetBounds(230, 200, 190, 40);
    S.SVGItems.Assign(F.selSVGOnly.SVGItems);
    S.ItemIndex := 2;
    Check((S.ItemCount = 3) and (S.Items.Count = 0) and (S.Text = ''),
      'SVG-only count or selection failed');
    S.OnChange := Changes.Changed;
    TSelectAccess(S).Press(vkUp);
    Check((S.ItemIndex = 1) and (Changes.Count = 1), 'SVG-only arrow selection failed');
    TSelectAccess(S).Press(vkF4);
    Check(S.IsOpen, 'F4 did not open an SVG-only list');
    TSelectAccess(S).Press(vkDown);
    TSelectAccess(S).Press(vkReturn);
    Check((not S.IsOpen) and (S.ItemIndex = 2) and (Changes.Count = 2),
      'SVG-only keyboard commit failed');
    S.DropDown;
    TSelectAccess(S).Press(vkUp);
    TSelectAccess(S).Press(vkEscape);
    Check((not S.IsOpen) and (S.ItemIndex = 2) and (Changes.Count = 2),
      'Escape did not cancel the pending choice');
    S.ItemIndex := -1;
    S.DropDown;
    TPopupAccess(PopupOf(S)).ChooseSecondRow;
    Check((not S.IsOpen) and (S.ItemIndex = 1), 'SVG-only mouse choice failed');
    S.DropDown;
    S.SVGItems[1].SVG.Text := S.SVGItems[0].SVG.Text;
    Check(not S.IsOpen, 'Editing SVG while open left stale popup content');
    S.SVGItems.Assign(F.selSVGOnly.SVGItems);
    S.Items.Add('Caption');
    S.ItemIndex := 0;
    Check(S.Text = 'Caption', 'Optional caption did not share the SVG index');
    S.ItemIndex := 2;
    Check(S.ItemCount = 3, 'A shorter caption list removed SVG choices');
    S.Items.Add('Second');
    S.Items.Add('Third');
    S.Items.Add('Text-only tail');
    S.ItemIndex := 3;
    Check((S.ItemCount = 4) and (S.Text = 'Text-only tail'), 'Longer text list lost its final choice');
    S.Items.Clear;
    S.ItemIndex := 2;
    S.SVGItems.Delete(2);
    Check(S.ItemIndex = 1, 'Deleting an SVG choice did not clamp selection');
    S.SVGItems.Assign(F.selSVGOnly.SVGItems);
    S.ItemIndex := 2;
    S.OnChange := nil;
    System.Classes.RegisterClass(TSelect);
    Stream.WriteComponent(S);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check((Copy.ItemIndex = 2) and (Copy.ItemCount = 3) and (Copy.Items.Count = 0),
      'SVG-only selection did not round-trip');
    Check(Copy.SVGItems[1].SVG.Text = S.SVGItems[1].SVG.Text, 'SVG markup did not round-trip');
    CheckColour(Copy, 'streamed-SVG');
    Copy.SVGItems[1].SVG.Clear;
    Check(S.SVGItems[1].SVG.Count > 0, 'Collection assignment shared mutable SVG data');
    S.SVGItems.Clear;
    Check((S.ItemCount = 0) and (S.ItemIndex = -1), 'Clearing SVG-only choices did not clear selection');
    S.DropDown;
    Check(not S.IsOpen, 'An empty SVG-only select opened a popup');
    S.SVGItems.Assign(F.selSVGOnly.SVGItems);
    for I := 1 to 6 do
      S.SVGItems.Add.Assign(S.SVGItems[I mod 3]);
    S.DropDownRows := 3;
    S.ItemIndex := -1;
    S.DropDown;
    TPopupAccess(PopupOf(S)).WheelDown;
    TPopupAccess(PopupOf(S)).ChooseSecondRow;
    Check(S.ItemIndex = 4, 'Scrolling an SVG-only popup selected the wrong row');
    PopupOf(S).Free;
    Check(not S.IsOpen, 'An externally freed popup left a dangling reference');
    S.DropDown;
    Check(S.IsOpen, 'Select could not recreate a removed popup');
    S.CloseUp;
    S.SVGItems.Clear;
    S.Items.Assign(F.b5_selBasic.Items);
    S.ItemIndex := 0;
    TSelectAccess(S).Press(vkDown);
    Check((S.Text = 'Amber') and (S.ItemIndex = 1), 'Existing text selection changed');
  finally
    Stream.Free;
    Changes.Free;
    Copy.Free;
    S.Free;
  end;
end;

var
  F: TPaletteDemoForm;
begin
  try
    Application.Initialize;
    F := TPaletteDemoForm.Create(nil);
    try
      F.pcMain.ActivePage := F.tabToggle;
      F.Show;
      Pump;
{$IFDEF SELECT_FMX}
      Check(F.ed_tgPrimary.Position.X + F.ed_tgPrimary.Width <= F.ed_tgSecondary.Position.X,
        'Primary toggle action caption overlaps the next example');
      Check(F.ed_tgSuccess.Position.X + F.ed_tgSuccess.Width <= F.ed_tgWarning.Position.X,
        'Success toggle action caption overlaps the next example');
{$ELSE}
      Check(F.ed_tgPrimary.Left + F.ed_tgPrimary.Width <= F.ed_tgSecondary.Left,
        'Primary toggle action caption overlaps the next example');
      Check(F.ed_tgSuccess.Left + F.ed_tgSuccess.Width <= F.ed_tgWarning.Left,
        'Success toggle action caption overlaps the next example');
{$ENDIF}
      F.pcMain.ActivePage := F.tabSelect;
      Pump;
      Check((F.selSVGOnly.Parent = F.tabSelect) and
        (F.selSVGOnly.SVGItems.Count = 3) and (F.selSVGOnly.Items.Count = 0),
        'SVG-only example is not persisted on the Select tab');
      Check(F.selEmojiOnly.Items.Count = 8, 'Emoji-only demo choices are not persisted');
      F.selSVGOnly.ItemIndex := 1;
{$IFDEF SELECT_FMX}
      Check(Pos('item 2', F.lblStatusLine.Text) > 0, 'Demo selection feedback failed');
{$ELSE}
      Check(Pos('item 2', F.lblStatusLine.Caption) > 0, 'Demo selection feedback failed');
{$ENDIF}
      TestRendering(F);
{$IFDEF SELECT_FMX}
      TestPastelPopupShape(F);
{$ENDIF}
      TestChoices(F);
    finally
      F.Free;
    end;
    Writeln('PASS enhanced Select rendering, choices, popup interaction and streaming');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
