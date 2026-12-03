program ContainerDemoTest;

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.TypInfo,
{$IFDEF CONTAINERS_FMX}
  FMX.Forms, FMX.Types, FMX.Graphics, Daisy.FMX.Control, Daisy.FMX.PageControl,
  MainFMX,
{$ELSE}
  Vcl.Forms, Vcl.Graphics, Vcl.Imaging.pngimage, Daisy.VCL.Control, Daisy.VCL.PageControl,
  MainVCL,
{$ENDIF}
  Daisy.Theme, Daisy.Containers;

type
{$IFDEF CONTAINERS_FMX}
  TTestPages = TDaisyFmxPageControl;
  TTestSheet = TDaisyFmxTabSheet;
{$ELSE}
  TTestPages = TDaisyPageControl;
  TTestSheet = TDaisyTabSheet;
{$ENDIF}

  TDesignPages = class(TTestPages)
  public
    procedure BeginDesign;
    procedure ClickFirstTab;
  end;

  procedure TDesignPages.ClickFirstTab;
  begin
    MouseDown(TMouseButton.mbLeft, [], 8, 12);
  end;

procedure TDesignPages.BeginDesign;
begin
  SetDesigning(True);
end;

procedure Check(ACondition: Boolean; const AMessage: string);
begin
  if not ACondition then raise Exception.Create(AMessage);
end;

procedure CheckPageOrder(Pages: TTestPages; const Names: array of string);
var
  I: Integer;
begin
  Check(Pages.PageCount = Length(Names), 'Unexpected page count');
  for I := 0 to High(Names) do
  begin
    Check(Pages.Pages[I].Name = Names[I], 'Wrong tab at position ' + IntToStr(I));
    Check((Pages.Pages[I].PageIndex = I) and (Pages.Pages[I].TabOrder = I),
      'PageIndex and TabOrder disagree');
    Check(TDaisyControl(Pages.Pages[I]).TabOrder = I, 'Native keyboard tab order disagrees');
  end;
end;

procedure TestTabOrder(F: TPaletteDemoForm; ADesigning: Boolean);
var
  Pages, Other: TDesignPages;
  Sheet, Active: TTestSheet;
  I: Integer;
begin
  Pages := TDesignPages.Create(F);
  Other := TDesignPages.Create(F);
  try
    Pages.Parent := F;
    Other.Parent := F;
    if ADesigning then
    begin
      Pages.BeginDesign;
      Other.BeginDesign;
    end;
    for I := 0 to 3 do
    begin
      Sheet := TTestSheet.Create(Pages);
      Sheet.Name := 'Sheet' + IntToStr(I);
      Sheet.Parent := Pages;
    end;
    Active := Pages.Pages[1];
    Pages.ActivePage := Active;
    Pages.Pages[2].TabVisible := False;
    SetOrdProp(Pages.Pages[3], 'TabOrder', 0);
    CheckPageOrder(Pages, ['Sheet3', 'Sheet0', 'Sheet1', 'Sheet2']);
    Check(Pages.ActivePage = Active, 'Reordering changed the active page');
    Pages.ClickFirstTab;
    Check(Pages.ActivePage.Name = 'Sheet3', 'First visible header did not move with TabOrder');
    Pages.ActivePage := Active;
    SetOrdProp(Pages.Pages[0], 'TabOrder', 3);
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet2', 'Sheet3']);
    Pages.Pages[2].PageIndex := 0;
    CheckPageOrder(Pages, ['Sheet2', 'Sheet0', 'Sheet1', 'Sheet3']);
    SetOrdProp(Pages.Pages[0], 'TabOrder', 100);
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet3', 'Sheet2']);
    SetOrdProp(Pages.Pages[3], 'TabOrder', -1);
    CheckPageOrder(Pages, ['Sheet2', 'Sheet0', 'Sheet1', 'Sheet3']);
    Sheet := Pages.Pages[1];
    Sheet.Parent := Other;
    CheckPageOrder(Pages, ['Sheet2', 'Sheet1', 'Sheet3']);
    CheckPageOrder(Other, ['Sheet0']);
    Sheet.Parent := Pages;
    CheckPageOrder(Pages, ['Sheet0', 'Sheet2', 'Sheet1', 'Sheet3']);
    if not ADesigning then
      Check(Pages.ActivePage = Active, 'Moving another page changed the active page');
    Pages.Pages[1].Free;
    CheckPageOrder(Pages, ['Sheet0', 'Sheet1', 'Sheet3']);
  finally
    Other.Free;
    Pages.Free;
  end;
end;

procedure TestSavedTabOrder(F: TPaletteDemoForm);
const
  Orders: array[0..3, 0..3] of Integer =
    ((3, 2, 1, 0), (1, 3, 0, 2), (2, 0, 3, 1), (0, 0, 2, 2));
  Expected: array[0..3, 0..3] of Integer =
    ((3, 2, 1, 0), (2, 0, 3, 1), (1, 3, 0, 2), (0, 1, 2, 3));
var
  Pages, Copy: TTestPages;
  Text: TStringStream;
  Stream: TMemoryStream;
  Source, Names: string;
  I, J: Integer;
begin
  System.Classes.RegisterClasses([TTestPages, TTestSheet]);
  for J := 0 to High(Orders) do
  begin
    Source := 'object SavedPages: ' + TTestPages.ClassName + sLineBreak +
      '  ActivePageIndex = 1' + sLineBreak;
    for I := 0 to 3 do
      Source := Source + '  object Sheet' + IntToStr(I) + ': ' +
        TTestSheet.ClassName + sLineBreak + '    TabOrder = ' +
        IntToStr(Orders[J, I]) + sLineBreak + '  end' + sLineBreak;
    Source := Source + 'end';
    Text := TStringStream.Create(Source);
    Stream := TMemoryStream.Create;
    Pages := TTestPages.Create(F);
    Copy := TTestPages.Create(F);
    try
      Pages.Parent := F;
      Copy.Parent := F;
      ObjectTextToBinary(Text, Stream);
      Stream.Position := 0;
      Stream.ReadComponent(Pages);
      Pages.Name := '';
      for I := 0 to 3 do
        Check(Pages.Pages[I].Name = 'Sheet' + IntToStr(Expected[J, I]),
          'Loading ignored saved TabOrder');
      Check(Pages.ActivePageIndex = 1, 'Loading changed the saved active index');
      Names := Pages.Pages[1].Name;
      Pages.Pages[3].TabOrder := 0;
      Pages.Pages[2].BringToFront;
      Stream.Clear;
      Stream.WriteComponent(Pages);
      Stream.Position := 0;
      Stream.ReadComponent(Copy);
      for I := 0 to 3 do
        Check(Copy.Pages[I].Name = Pages.Pages[I].Name, 'Round trip changed tab order');
      Check(Copy.ActivePage.Name = Names, 'Round trip changed the active page');
    finally
      Copy.Free;
      Pages.Free;
      Stream.Free;
      Text.Free;
    end;
  end;
end;

procedure Pump;
var
  I: Integer;
begin
  for I := 1 to 5 do
  begin
    Application.ProcessMessages;
    CheckSynchronize;
    Sleep(20);
  end;
end;

procedure TestPageOrderStreaming(F: TPaletteDemoForm);
var
  Pages, Copy: TTestPages;
  Sheet: TTestSheet;
  Stream: TMemoryStream;
  I: Integer;
begin
  System.Classes.RegisterClasses([TTestPages, TTestSheet]);
  Pages := TTestPages.Create(F);
  Copy := TTestPages.Create(F);
  Stream := TMemoryStream.Create;
  try
    Pages.Parent := F;
    Copy.Parent := F;
    for I := 0 to 2 do
    begin
      Sheet := TTestSheet.Create(Pages);
      Sheet.Name := 'Sheet' + IntToStr(I);
      Sheet.Parent := Pages;
    end;
    Pages.Pages[2].PageIndex := 0;
    Pages.ActivePage := Pages.Pages[1];
    Pages.Pages[2].BringToFront;
    Stream.WriteComponent(Pages);
    Stream.Position := 0;
    Stream.ReadComponent(Copy);
    Check((Copy.PageCount = 3) and (Copy.Pages[0].Name = 'Sheet2') and
      (Copy.Pages[1].Name = 'Sheet0') and (Copy.Pages[2].Name = 'Sheet1'),
      'Saving the page control replaced tab order with window Z-order');
    Check(Copy.ActivePageIndex = 1, 'Saving changed the active tab');
  finally
    Stream.Free;
    Copy.Free;
    Pages.Free;
  end;
end;

procedure Capture(F: TPaletteDemoForm; const Name: string);
var
  Bitmap: TBitmap;
{$IFNDEF CONTAINERS_FMX}
  PNG: TPNGImage;
{$ENDIF}
begin
{$IFDEF CONTAINERS_FMX}
  Bitmap := F.pcMain.MakeScreenshot;
  try
    Bitmap.SaveToFile(ExtractFilePath(ParamStr(0)) + Name + '.png');
  finally
    Bitmap.Free;
  end;
{$ELSE}
  Bitmap := TBitmap.Create;
  PNG := TPNGImage.Create;
  try
    Bitmap.SetSize(F.ClientWidth, F.ClientHeight);
    F.PaintTo(Bitmap.Canvas, 0, 0);
    PNG.Assign(Bitmap);
    PNG.SaveToFile(ExtractFilePath(ParamStr(0)) + Name + '.png');
  finally
    PNG.Free;
    Bitmap.Free;
  end;
{$ENDIF}
end;

var
  F: TPaletteDemoForm;
  I: Integer;
begin
  try
    Application.Initialize;
    F := TPaletteDemoForm.Create(nil);
    try
      for I := 0 to F.ComponentCount - 1 do
        if F.Components[I] is TTestSheet then
          with TTestSheet(F.Components[I]) do
            Check((PageIndex = TabOrder) and (TDaisyControl(F.Components[I]).TabOrder = TabOrder),
              'Saved demo tab order disagrees with visible or keyboard order: ' + Name);
{$IFNDEF CONTAINERS_PAGES}
      for I := 1 to F.pcMain.PageCount - 1 do
{$IFDEF CONTAINERS_FMX}
        Check(CompareText(F.pcMain.Pages[I - 1].Text, F.pcMain.Pages[I].Text) < 0,
{$ELSE}
        Check(CompareText(F.pcMain.Pages[I - 1].Caption, F.pcMain.Pages[I].Caption) < 0,
{$ENDIF}
          'Demo component tabs are not in alphabetical order');
{$IFDEF CONTAINERS_DISPLAY}
      Check((F.tabScrollBox.PageIndex = F.tabList.PageIndex + 1) and
        (F.tabStat.PageIndex = F.tabScrollBox.PageIndex + 1), 'ScrollBox tab placement');
      F.pcMain.ActivePage := F.tabScrollBox;
{$ELSE}
      Check((F.tabJoin.PageIndex = F.tabIndicator.PageIndex + 1) and
        (F.tabPanel.PageIndex = F.tabJoin.PageIndex + 1), 'Join tab placement');
      F.pcMain.ActivePage := F.tabJoin;
{$ENDIF}
{$ENDIF}
      F.Show;
      Pump;
      TestPageOrderStreaming(F);
      TestTabOrder(F, False);
      TestTabOrder(F, True);
      TestSavedTabOrder(F);
{$IFNDEF CONTAINERS_PAGES}
{$IFDEF CONTAINERS_DISPLAY}
      Check(F.edtScrollLast.Parent = F.scrollVertical.Content, 'Persisted vertical content parent');
      Check(F.pnlScrollCanvas.Parent = F.scrollBoth.Content, 'Persisted canvas parent');
      F.ScrollEndClick(F.btnScrollEnd);
      Check((F.scrollVertical.VertPosition > 0) and (F.scrollBoth.HorzPosition > 0) and
        (F.scrollBoth.VertPosition > 0), 'Demo End action did not scroll both examples');
      F.ScrollTopClick(F.btnScrollTop);
      Check((F.scrollVertical.VertPosition = 0) and (F.scrollBoth.HorzPosition = 0),
        'Demo reset did not reset positions');
      F.ScrollRevealClick(F.btnScrollReveal);
      Check(F.scrollVertical.VertPosition > 0, 'Demo Reveal did not reveal the final field');
      F.ScrollContentClick(F.btnScrollInside);
{$IFDEF CONTAINERS_FMX}
      Check(Pos('Click me', F.lblScrollPosition.Text) > 0, 'Demo child action');
{$ELSE}
      Check(Pos('Click me', F.lblScrollPosition.Caption) > 0, 'Demo child action');
{$ENDIF}
      F.ScrollTopClick(F.btnScrollTop);
      Pump;
      Capture(F, 'ScrollBox-Light');
      F.ScrollEndClick(F.btnScrollEnd);
      Pump;
      Capture(F, 'ScrollBox-End');
{$ELSE}
      Check(F.btnJoinH1.Parent = F.joinHorizontal, 'Join buttons are not persisted in the form');
      Check(F.btnJoinH2.JoinCorners = [], 'Middle button is still rounded');
      Check(F.edtJoinSearch.JoinCorners = [dcTopLeft, dcBottomLeft], 'Mixed input corner joining');
      Check(F.btnJoinSearch.JoinCorners = [dcTopRight, dcBottomRight], 'Nested button corner joining');
      for I := 1 to 5 do
      begin
        F.JoinResizeClick(F.btnJoinResize);
        Check(F.joinResponsive.IsVertical, 'Demo narrow responsive layout');
        F.JoinResizeClick(F.btnJoinResize);
        Check(not F.joinResponsive.IsVertical, 'Demo wide responsive layout');
      end;
      F.btnJoinChoice3.Click;
      Check(F.joinRadio.SelectedIndex = 2, 'Demo radio-style selection');
      F.edtJoinSearch.Text := 'Daisy';
      F.selJoinCategory.ItemIndex := 1;
      F.JoinSearchClick(F.btnJoinSearch);
{$IFDEF CONTAINERS_FMX}
      Check(Pos('Daisy in Books', F.lblJoinResult.Text) > 0, 'Demo mixed search');
{$ELSE}
      Check(Pos('Daisy in Books', F.lblJoinResult.Caption) > 0, 'Demo mixed search');
{$ENDIF}
      Pump;
      Capture(F, 'Join-Light');
{$ENDIF}
      F.Styler.ApplyTheme(dtDark);
      F.chkRTL.Checked := True;
      F.RTLChange(F.chkRTL);
      Pump;
{$IFDEF CONTAINERS_DISPLAY}
      F.ScrollTopClick(F.btnScrollTop);
      Capture(F, 'ScrollBox-Dark-RTL');
{$ELSE}
      F.joinHorizontal.LayoutItems;
      F.JoinResizeClick(F.btnJoinResize);
      Capture(F, 'Join-Dark-RTL');
{$ENDIF}
{$ENDIF}
    finally
      F.Free;
    end;
    Writeln('PASS persisted container demo');
  except
    on E: Exception do
    begin
      Writeln(E.ClassName + ': ' + E.Message);
      Halt(1);
    end;
  end;
end.
