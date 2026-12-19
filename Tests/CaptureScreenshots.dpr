program CaptureScreenshots;

// Captures the running VCL demo windows for Screenshots.md.
// Usage: CaptureScreenshots <OutputDir> [-background]
// Define USECASE when compiling against a FeatureDemo-* folder.

{$APPTYPE CONSOLE}

uses
  System.SysUtils, System.Classes, System.Types, System.UITypes, System.StrUtils,
  Winapi.Windows, Winapi.Messages, Winapi.Dwmapi,
  Vcl.Forms, Vcl.Controls, Vcl.Graphics, Vcl.Imaging.pngimage, Vcl.ComCtrls,
  Daisy.VCL.Control, Daisy.VCL.PageControl, Daisy.Theme,
  MainVCL;

type
{$IFDEF USECASE}
  TDemoForm = TUseCaseForm;
{$ELSE}
  TDemoForm = TPaletteDemoForm;
{$ENDIF}

var
  Form: TDemoForm;
  OutDir: string;

procedure Pump(AMilliseconds: Integer = 350);
var
  Stop: UInt64;
begin
  Stop := GetTickCount64 + UInt64(AMilliseconds);
  repeat
    Application.ProcessMessages;
    Sleep(20);
  until GetTickCount64 >= Stop;
end;

// Copies the screen area of the window: PrintWindow returns a blank image for
// these Direct2D-drawn forms, so the window is kept topmost and verified instead.
procedure SavePng(const AName: string);
var
  Bmp: TBitmap;
  Png: TPngImage;
  Frame: TRect;
  Screen: HDC;
  Attempt: Integer;
begin
  Attempt := 0;
  repeat
    SetWindowPos(Form.Handle, HWND_TOPMOST, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE or SWP_NOACTIVATE);
    Pump(150);
    if DwmGetWindowAttribute(Form.Handle, DWMWA_EXTENDED_FRAME_BOUNDS, @Frame, SizeOf(Frame)) <> S_OK then
      GetWindowRect(Form.Handle, Frame);
    Inc(Attempt);
  until (GetAncestor(WindowFromPoint(Point(Frame.Left + Frame.Width div 2, Frame.Top + Frame.Height div 2)),
    GA_ROOT) = Form.Handle) or (Attempt > 10);
  if Attempt > 10 then
    raise Exception.Create('The demo window is covered by another window');
  Bmp := TBitmap.Create;
  Png := TPngImage.Create;
  Screen := GetDC(0);
  try
    Bmp.PixelFormat := pf32bit;
    Bmp.SetSize(Frame.Width, Frame.Height);
    BitBlt(Bmp.Canvas.Handle, 0, 0, Frame.Width, Frame.Height, Screen, Frame.Left, Frame.Top, SRCCOPY);
    Png.Assign(Bmp);
    Png.SaveToFile(IncludeTrailingPathDelimiter(OutDir) + AName + '.png');
    Writeln(AName, ' ', Bmp.Width, 'x', Bmp.Height);
  finally
    ReleaseDC(0, Screen);
    Png.Free;
    Bmp.Free;
  end;
end;

procedure SetTheme(const ACaption: string);
begin
  Form.selTheme.ItemIndex := Form.selTheme.Items.IndexOf(ACaption);
  if Form.selTheme.ItemIndex < 0 then
    raise Exception.Create('Unknown theme ' + ACaption);
  Pump;
end;

procedure SelectPage(APages: TDaisyPageControl; ASheet: TDaisyTabSheet);
begin
  APages.ActivePage := ASheet;
  Pump;
end;

function NestedPages(ASheet: TDaisyTabSheet): TDaisyPageControl;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to ASheet.ControlCount - 1 do
    if ASheet.Controls[I] is TDaisyPageControl then
      Exit(TDaisyPageControl(ASheet.Controls[I]));
end;

// Selects the page chain named by ATokens; False when a caption is not found.
function SelectPath(const ATokens: TArray<string>): Boolean;
var
  Pages: TDaisyPageControl;
  Sheet, CurrentSheet: TDaisyTabSheet;
  Token: string;
  I: Integer;
begin
  Pages := Form.pcMain;
  CurrentSheet := nil;
  Result := True;
  for Token in ATokens do
  begin
    Sheet := nil;
    if Pages <> nil then
      for I := 0 to Pages.PageCount - 1 do
        if Pages.Pages[I].TabVisible and SameText(Pages.Pages[I].Caption, Token) then
        begin
          Sheet := Pages.Pages[I];
          Break;
        end;
    if (Sheet = nil) and (CurrentSheet <> nil) then
    begin
      // The Navigation page control demo stacks four styled page controls on one sheet.
      I := IndexText(Token, ['Plain', 'Box', 'Border', 'Lift']);
      if I >= 0 then
      begin
        Pages := TDaisyPageControl(Form.FindComponent('pageStyle' + IntToStr(I)));
        if Pages <> nil then
          Continue;
      end;
    end;
    if Sheet = nil then
      // A single page has no sub-page, so "Overview" simply means the page itself.
      Exit(SameText(Token, 'Overview'));
    SelectPage(Pages, Sheet);
    CurrentSheet := Sheet;
    Pages := NestedPages(Sheet);
  end;
end;

// Each map line is: file name | caption path joined with ">" | Light, Dark or RTL.
procedure CaptureMap(const AMapFile: string);
var
  Lines: TStringList;
  Variant, Line: string;
  Parts: TArray<string>;
begin
  Lines := TStringList.Create;
  try
    Lines.LoadFromFile(AMapFile);
    for Variant in ['Light', 'Dark', 'RTL'] do
    begin
      if Variant = 'Dark' then
        SetTheme('Dark')
      else
        SetTheme('Light');
      Form.chkRTL.Checked := Variant = 'RTL';
      Pump(600);
      for Line in Lines do
      begin
        Parts := Line.Split(['|']);
        if (Length(Parts) <> 3) or (Parts[2] <> Variant) then
          Continue;
        if SelectPath(Parts[1].Split(['>'])) then
          SavePng(Parts[0])
        else
          Writeln('NOT FOUND ', Parts[0], ' (', Parts[1], ')');
      end;
    end;
    Form.chkRTL.Checked := False;
    Pump;
  finally
    Lines.Free;
  end;
end;

procedure FirstLeaf;
var
  Pages: TDaisyPageControl;
begin
  Pages := Form.pcMain;
  repeat
    SelectPage(Pages, Pages.Pages[0]);
    Pages := NestedPages(Pages.Pages[0]);
  until (Pages = nil) or (Pages.PageCount = 0);
end;

procedure CaptureBackgrounds;
const
  Themes: array[0..3] of string = ('Light', 'Dark', 'Corporate', 'Professional');
  Names: array[TDaisyBackground] of string = ('Base100', 'Base200', 'Base300');
var
  T: string;
  B: TDaisyBackground;
begin
  FirstLeaf;
  for T in Themes do
  begin
    SetTheme(T);
    for B := Low(TDaisyBackground) to High(TDaisyBackground) do
    begin
      Form.Styler.Background := B;
      Pump(600);
      SavePng(Format('Background-%s-%s', [StringReplace(T, ' ', '', [rfReplaceAll]), Names[B]]));
    end;
    Form.Styler.Background := dbBase200;
  end;
end;

begin
  OutDir := ParamStr(1);
  ForceDirectories(OutDir);
  try
    Application.Initialize;
    Application.CreateForm(TDemoForm, Form);
    Form.Position := poScreenCenter;
    Form.Show;
    Pump(1000);
    if SameText(ParamStr(2), '-background') then
      CaptureBackgrounds
    else
      CaptureMap(ParamStr(3));
    Form.Close;
  except
    on E: Exception do
    begin
      Writeln(E.ClassName, ': ', E.Message);
      ExitCode := 1;
    end;
  end;
end.
