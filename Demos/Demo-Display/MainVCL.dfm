object PaletteDemoForm: TPaletteDemoForm
  Left = 0
  Top = 0
  Caption = 'Demo-Display-VCL'
  ClientHeight = 840
  ClientWidth = 1360
  Color = 16316664
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object header: TDaisyPanel
    Left = 0
    Top = 0
    Width = 1360
    Height = 108
    CornerRadius = 0
    ShadowSize = 0
    Align = alTop
    TabOrder = 0
    Style = dsGhost
    Background = dbBase200
    object selTheme: TDaisySelect
      Left = 24
      Top = 16
      Width = 240
      Height = 40
      Hint = ''
      TabOrder = 0
      TabStop = True
      Items.Strings = (
        'Autumn'
        'Bumblebee'
        'CMYK'
        'Corporate'
        'Cupcake'
        'Dark'
        'Dim'
        'Dracula'
        'Emerald'
        'Enterprise'
        'Fantasy'
        'Forest'
        'Garden'
        'Grass Green'
        'Halloween'
        'Light'
        'Lofi'
        'Minimal'
        'Nord'
        'Pastel'
        'Professional'
        'Silk'
        'Soft Grey'
        'Winter'
        'Wireframe')
      SVGItems = <>
      ItemIndex = 15
      Placeholder = 'Pick one'
      LabelText = 'Theme'
      LabelMode = slmBefore
      OnChange = ThemeSelectChange
    end
    object BaseColourSelect: TDaisySelect
      Left = 270
      Top = 16
      Width = 130
      Height = 40
      Hint = ''
      TabOrder = 5
      TabStop = True
      Items.Strings = (
        '100'
        '200'
        '300')
      SVGItems = <>
      ItemIndex = 1
      Placeholder = 'Pick one'
      LabelText = 'Base'
      LabelMode = slmBefore
      OnChange = BaseColourSelectChange
    end
    object chkTitleBar: TDaisyCheckBox
      Left = 432
      Top = 20
      Width = 140
      Height = 30
      Cursor = crHandPoint
      TabOrder = 1
      TabStop = True
      Checked = True
      Caption = 'Themed title bar'
      OnChange = TitleBarChange
    end
    object themeCtl: TDaisyThemeController
      Left = 604
      Top = 20
      Width = 133
      Height = 30
      Cursor = crHandPoint
      TabOrder = 2
      TabStop = True
      CheckedTheme = dtDark
      UncheckedTheme = dtLight
      Caption = 'Light / Dark'
      OnChange = ThemeControllerChange
    end
    object chkRTL: TDaisyCheckBox
      Left = 780
      Top = 20
      Width = 116
      Height = 30
      Cursor = crHandPoint
      TabOrder = 3
      TabStop = True
      Caption = 'Right to Left'
      OnChange = RTLChange
    end
    object lblStatusLine: TDaisyLabel
      Left = 24
      Top = 68
      Width = 1280
      Height = 36
      TabOrder = 4
      Caption = 
        'Display examples - select a component tab; scroll the tab strip ' +
        'if needed.'
      AutoFit = False
    end
  end
  object pcMain: TDaisyPageControl
    Left = 0
    Top = 108
    Width = 1360
    Height = 732
    Align = alClient
    TabOrder = 1
    TabStop = True
    ActivePageIndex = 0
    object tabAccordion: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 0
      Caption = 'Accordion'
      object b2_lblAccordion: TLabel
        Left = 16
        Top = 8
        Width = 138
        Height = 21
        Caption = 'Accordion (arrow)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblJoined: TLabel
        Left = 440
        Top = 8
        Width = 183
        Height = 21
        Caption = 'Accordion (+ / -, joined)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblAccResult: TLabel
        Left = 16
        Top = 300
        Width = 117
        Height = 15
        Caption = 'Accordion: no change'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_accSeparate: TDaisyAccordion
        Left = 16
        Top = 44
        Width = 370
        Height = 226
        TabOrder = 0
        TabStop = True
        Items = <
          item
            Title = 'How do I create an account?'
            Content = 
              'Click the Sign Up button in the top right corner and follow the ' +
              'on-screen steps.'
            Expanded = True
          end
          item
            Title = 'I forgot my password'
            Content = 
              'Use the Forgot password link on the sign in page to receive a re' +
              'set email.'
          end
          item
            Title = 'How do I update my profile?'
            Content = 'Open Settings, choose Profile and edit your details, then save.'
          end>
        Background = dbBase100
        OnToggle = b2_AccordionToggle
      end
      object b2_accJoined: TDaisyAccordion
        Left = 440
        Top = 44
        Width = 370
        Height = 210
        Variant = dvPrimary
        TabOrder = 1
        TabStop = True
        Items = <
          item
            Title = 'Joined section one'
            Content = 'Joined sections share one outline, with a divider between each.'
            Expanded = True
          end
          item
            Title = 'Joined section two'
            Content = 'Only one section is open at a time unless AllowMultiple is set.'
          end
          item
            Title = 'Joined section three'
            Content = 'The + changes to a - while a section is open.'
          end>
        Icon = aiPlusMinus
        Joined = True
        OnToggle = b2_AccordionToggle
      end
    end
    object tabAnimatedSVG: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 1
      Caption = 'Animated SVG'
      object b5_lblAnimatedSVG: TDaisyLabel
        Left = 24
        Top = 16
        Width = 331
        Height = 25
        SizeKind = dzLG
        TabOrder = 0
        Caption = 'Animated SVG - clock and chained blocks'
      end
      object b5_svgClock: TDaisyAnimatedSVG
        Left = 24
        Top = 72
        Width = 96
        Height = 96
        Variant = dvPrimary
        TabOrder = 4
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em"' +
            ' viewBox="0 0 24 24">'
          '<title>clock</title>'
          
            '<path fill="currentColor" d="M12,1A11,11,0,1,0,23,12,11,11,0,0,0' +
            ',12,1Zm0,20a9,9,0,1,1,9-9A9,9,0,0,1,12,21Z"/>'
          
            '<rect width="2" height="7" x="11" y="6" fill="currentColor" rx="' +
            '1">'
          
            '<animateTransform attributeName="transform" dur="9s" repeatCount' +
            '="indefinite" type="rotate" values="0 12 12;360 12 12"/>'
          '</rect>'
          
            '<rect width="2" height="9" x="11" y="11" fill="currentColor" rx=' +
            '"1">'
          
            '<animateTransform attributeName="transform" dur="0.75s" repeatCo' +
            'unt="indefinite" type="rotate" values="0 12 12;360 12 12"/>'
          '</rect></svg>')
      end
      object b5_lblClock: TDaisyLabel
        Left = 24
        Top = 180
        Width = 115
        Height = 19
        TabOrder = 1
        Caption = 'Clock (9 s / 0.75 s)'
      end
      object b5_svgBlocks: TDaisyAnimatedSVG
        Left = 280
        Top = 72
        Width = 96
        Height = 96
        Variant = dvSuccess
        TabOrder = 6
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em"' +
            ' viewBox="0 0 24 24">'
          '<title>blocks-shuffle-3</title>'
          
            '<rect width="10" height="10" x="1" y="1" fill="currentColor" rx=' +
            '"1">'
          
            '<animate id="SVG7WybndBt" fill="freeze" attributeName="x" begin=' +
            '"0;SVGo3aOUHlJ.end" dur="0.2s" values="1;13"/>'
          
            '<animate id="SVGVoKldbWM" fill="freeze" attributeName="y" begin=' +
            '"SVGFpk9ncYc.end" dur="0.2s" values="1;13"/>'
          
            '<animate id="SVGKsXgPbui" fill="freeze" attributeName="x" begin=' +
            '"SVGaI8owdNK.end" dur="0.2s" values="13;1"/>'
          
            '<animate id="SVG7JzAfdGT" fill="freeze" attributeName="y" begin=' +
            '"SVG28A4To9L.end" dur="0.2s" values="13;1"/>'
          '</rect>'
          
            '<rect width="10" height="10" x="1" y="13" fill="currentColor" rx' +
            '="1">'
          
            '<animate id="SVGUiS2jeZq" fill="freeze" attributeName="y" begin=' +
            '"SVG7WybndBt.end" dur="0.2s" values="13;1"/>'
          
            '<animate id="SVGU0vu2GEM" fill="freeze" attributeName="x" begin=' +
            '"SVGVoKldbWM.end" dur="0.2s" values="1;13"/>'
          
            '<animate id="SVGOIboFeLf" fill="freeze" attributeName="y" begin=' +
            '"SVGKsXgPbui.end" dur="0.2s" values="1;13"/>'
          
            '<animate id="SVG14lAaeuv" fill="freeze" attributeName="x" begin=' +
            '"SVG7JzAfdGT.end" dur="0.2s" values="13;1"/>'
          '</rect>'
          
            '<rect width="10" height="10" x="13" y="13" fill="currentColor" r' +
            'x="1">'
          
            '<animate id="SVGFpk9ncYc" fill="freeze" attributeName="x" begin=' +
            '"SVGUiS2jeZq.end" dur="0.2s" values="13;1"/>'
          
            '<animate id="SVGaI8owdNK" fill="freeze" attributeName="y" begin=' +
            '"SVGU0vu2GEM.end" dur="0.2s" values="13;1"/>'
          
            '<animate id="SVG28A4To9L" fill="freeze" attributeName="x" begin=' +
            '"SVGOIboFeLf.end" dur="0.2s" values="1;13"/>'
          
            '<animate id="SVGo3aOUHlJ" fill="freeze" attributeName="y" begin=' +
            '"SVG14lAaeuv.end" dur="0.2s" values="1;13"/>'
          '</rect></svg>')
      end
      object b5_lblBlocks: TDaisyLabel
        Left = 280
        Top = 180
        Width = 173
        Height = 19
        TabOrder = 2
        Caption = 'Blocks (chained .end events)'
      end
      object b5_svgDrizzle: TDaisyAnimatedSVG
        Left = 536
        Top = 72
        Width = 200
        Height = 200
        TabOrder = 7
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em"' +
            ' viewBox="0 0 512 512">'
          '<title>'
          'drizzle-fill</title>'
          '<defs>'
          
            '<linearGradient id="SVGALai0ckp" x1="99.5" x2="232.6" y1="30.7" ' +
            'y2="261.4" gradientUnits="userSpaceOnUse">'
          '<stop offset="0" stop-color="#f3f7fe"/>'
          '<stop offset=".5" stop-color="#f3f7fe"/>'
          '<stop offset="1" stop-color="#deeafb"/>'
          '</linearGradient>'
          
            '<linearGradient id="SVGBnS6x0wc" x1="1314.8" x2="1324.2" y1="-73' +
            '9.9" y2="-715.3" gradientTransform="rotate(-9 7682.04 6929.539)"' +
            ' gradientUnits="userSpaceOnUse">'
          '<stop offset="0" stop-color="#0b65ed"/>'
          '<stop offset=".5" stop-color="#0a5ad4"/>'
          '<stop offset="1" stop-color="#0950bc"/>'
          '</linearGradient>'
          
            '<linearGradient id="SVGBLKP0v9n" x1="1370.1" x2="1379.5" y1="-73' +
            '1.1" y2="-706.5" href="#SVGBnS6x0wc"/>'
          
            '<linearGradient id="SVGFD3o1dzx" x1="1425.4" x2="1434.9" y1="-72' +
            '2.4" y2="-697.8" href="#SVGBnS6x0wc"/>'
          '<symbol id="SVGuyKkudqm" viewBox="0 0 350 222">'
          
            '<path fill="url(#SVGALai0ckp)" stroke="#e6effc" stroke-miterlimi' +
            't="10" stroke-width="6" d="m291 107l-2.5.1A83.9 83.9 0 0 0 135.6' +
            ' 43A56 56 0 0 0 51 91a56.6 56.6 0 0 0 .8 9A60 60 0 0 0 63 219l4-' +
            '.2v.2h224a56 56 0 0 0 0-112Z"/>'
          '</symbol>'
          '</defs>'
          
            '<use width="350" height="222" href="#SVGuyKkudqm" transform="tra' +
            'nslate(81 145)"/>'
          
            '<path fill="url(#SVGBnS6x0wc)" stroke="#0a5ad4" stroke-miterlimi' +
            't="10" d="M200 376a8 8 0 0 1-8-8v-12a8 8 0 0 1 16 0v12a8 8 0 0 1' +
            '-8 8Z" opacity="0">'
          
            '<animateTransform id="SVGVzvd4bfb" additive="sum" attributeName=' +
            '"transform" begin="0s;SVGVzvd4bfb.end+1s" dur="1s" keyTimes="0; ' +
            '.25; 1" type="translate" values="0 -32; 0 -32; 0 120;"/>'
          
            '<animate id="SVGpBEm5cBo" attributeName="opacity" begin="0s;SVGp' +
            'BEm5cBo.end+1s" dur="1s" keyTimes="0; .25; 1" values="0; 1; 0"/>'
          '</path>'
          
            '<path fill="url(#SVGBLKP0v9n)" stroke="#0a5ad4" stroke-miterlimi' +
            't="10" d="M256 376a8 8 0 0 1-8-8v-12a8 8 0 0 1 16 0v12a8 8 0 0 1' +
            '-8 8Z" opacity="0">'
          
            '<animateTransform id="SVGNQU6FcuV" additive="sum" attributeName=' +
            '"transform" begin="1.34s;SVGNQU6FcuV.end+1s" dur="1s" keyTimes="' +
            '0; .25; 1" type="translate" values="0 -32; 0 -32; 0 120;"/>'
          
            '<animate id="SVGGDdZTDJA" attributeName="opacity" begin="1.34s;S' +
            'VGGDdZTDJA.end+1s" dur="1s" keyTimes="0; .25; 1" values="0; 1; 0' +
            '"/>'
          '</path>'
          
            '<path fill="url(#SVGFD3o1dzx)" stroke="#0a5ad4" stroke-miterlimi' +
            't="10" d="M312 376a8 8 0 0 1-8-8v-12a8 8 0 0 1 16 0v12a8 8 0 0 1' +
            '-8 8Z" opacity="0">'
          
            '<animateTransform id="SVGOOSjQb9A" additive="sum" attributeName=' +
            '"transform" begin=".67s;SVGOOSjQb9A.end+1s" dur="1s" keyTimes="0' +
            '; .25; 1" type="translate" values="0 -32; 0 -32; 0 120;"/>'
          
            '<animate id="SVGpSlCLbXV" attributeName="opacity" begin=".67s;SV' +
            'GpSlCLbXV.end+1s" dur="1s" keyTimes="0; .25; 1" values="0; 1; 0"' +
            '/>'
          '</path>'
          '</svg>')
        Colored = True
      end
      object b5_lblDrizzle: TDaisyLabel
        Left = 536
        Top = 280
        Width = 201
        Height = 19
        TabOrder = 8
        Caption = 'Drizzle (cloud, gradient href, use)'
      end
      object b5_svgDustWind: TDaisyAnimatedSVG
        Left = 792
        Top = 72
        Width = 200
        Height = 200
        TabOrder = 9
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em"' +
            ' viewBox="0 0 512 512">'
          '<title>'
          'dust-wind-fill</title>'
          '<defs>'
          
            '<linearGradient id="SVGXkmP4I8j" x1="138.5" x2="224.2" y1="5.1" ' +
            'y2="153.5" gradientUnits="userSpaceOnUse">'
          '<stop offset="0" stop-color="#d4d7dd"/>'
          '<stop offset=".5" stop-color="#d4d7dd"/>'
          '<stop offset="1" stop-color="#bec1c6"/>'
          '</linearGradient>'
          
            '<linearGradient id="SVGASYUMJpX" x1="77.7" x2="169" y1="96.2" y2' +
            '="254.4" href="#SVGXkmP4I8j"/>'
          
            '<linearGradient id="SVGDTi7LmfI" x1="90" x2="102" y1="185.6" y2=' +
            '"206.4" gradientUnits="userSpaceOnUse">'
          '<stop offset="0" stop-color="#fde68a"/>'
          '<stop offset=".5" stop-color="#fde68a"/>'
          '<stop offset="1" stop-color="#fde171"/>'
          '</linearGradient>'
          
            '<linearGradient id="SVGcGGeeber" x1="174" x2="186" y1="185.6" y2' +
            '="206.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVGKWr0reFy" x1="258" x2="270" y1="185.6" y2' +
            '="206.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVGyD0NHbnb" x1="216" x2="228" y1="245.6" y2' +
            '="266.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVG60NZYcXk" x1="300" x2="312" y1="245.6" y2' +
            '="266.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVGBTRqfcDz" x1="384" x2="396" y1="245.6" y2' +
            '="266.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVGoBHWrdfg" x1="166" x2="178" y1="305.6" y2' +
            '="326.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVG3Zt6GdXo" x1="250" x2="262" y1="305.6" y2' +
            '="326.4" href="#SVGDTi7LmfI"/>'
          
            '<linearGradient id="SVGJiEVTbKl" x1="334" x2="346" y1="305.6" y2' +
            '="326.4" href="#SVGDTi7LmfI"/>'
          '<symbol id="SVGSzZ3ScHA" viewBox="0 0 348 240">'
          
            '<path fill="none" stroke="url(#SVGXkmP4I8j)" stroke-dasharray="1' +
            '48" stroke-linecap="round" stroke-miterlimit="10" stroke-width="' +
            '24" d="M267.2 24.3A40 40 0 1 1 296 92H12">'
          
            '<animate attributeName="stroke-dashoffset" dur="6s" repeatCount=' +
            '"indefinite" values="0; 2960"/>'
          '</path>'
          
            '<path fill="none" stroke="url(#SVGASYUMJpX)" stroke-dasharray="1' +
            '10" stroke-linecap="round" stroke-miterlimit="10" stroke-width="' +
            '24" d="M151.2 215.7A40 40 0 1 0 180 148H12">'
          
            '<animate attributeName="stroke-dashoffset" dur="6s" repeatCount=' +
            '"indefinite" values="0; 1540"/>'
          '</path>'
          '</symbol>'
          '</defs>'
          '<g opacity="0">'
          '<circle cx="96" cy="196" r="12" fill="url(#SVGDTi7LmfI)"/>'
          '<circle cx="222" cy="256" r="12" fill="url(#SVGyD0NHbnb)"/>'
          '<circle cx="172" cy="316" r="12" fill="url(#SVGoBHWrdfg)"/>'
          
            '<animateTransform id="SVGjsL5d6Iu" additive="sum" attributeName=' +
            '"transform" begin="1s;SVGjsL5d6Iu.end+1.17s" dur=".83s" type="tr' +
            'anslate" values="-24 0; 24 0"/>'
          
            '<animate id="SVG690EScmv" attributeName="opacity" begin="1s;SVG6' +
            '90EScmv.end+1.17s" dur=".83s" keyTimes="0; .17; .83; 1" values="' +
            '0; 1; 1; 0"/>'
          '</g>'
          '<g opacity="0">'
          '<circle cx="180" cy="196" r="12" fill="url(#SVGcGGeeber)"/>'
          '<circle cx="306" cy="256" r="12" fill="url(#SVG60NZYcXk)"/>'
          '<circle cx="256" cy="316" r="12" fill="url(#SVG3Zt6GdXo)"/>'
          
            '<animateTransform id="SVGhkautbMM" additive="sum" attributeName=' +
            '"transform" begin=".5s;SVGhkautbMM.end+1.17s" dur=".83s" type="t' +
            'ranslate" values="-24 0; 24 0"/>'
          
            '<animate id="SVG5H71ycek" attributeName="opacity" begin=".5s;SVG' +
            '5H71ycek.end+1.17s" dur=".83s" keyTimes="0; .17; .83; 1" values=' +
            '"0; 1; 1; 0"/>'
          '</g>'
          '<g opacity="0">'
          '<circle cx="264" cy="196" r="12" fill="url(#SVGKWr0reFy)"/>'
          '<circle cx="390" cy="256" r="12" fill="url(#SVGBTRqfcDz)"/>'
          '<circle cx="340" cy="316" r="12" fill="url(#SVGJiEVTbKl)"/>'
          
            '<animateTransform id="SVGp5VCNcZt" additive="sum" attributeName=' +
            '"transform" begin="0s;SVGp5VCNcZt.end+1.17s" dur=".83s" type="tr' +
            'anslate" values="-24 0; 24 0"/>'
          
            '<animate id="SVGtCVt6dJR" attributeName="opacity" begin="0s;SVGt' +
            'CVt6dJR.end+1.17s" dur=".83s" keyTimes="0; .17; .83; 1" values="' +
            '0; 1; 1; 0"/>'
          '</g>'
          
            '<use width="348" height="240" href="#SVGSzZ3ScHA" transform="tra' +
            'nslate(83 136)"/>'
          '</svg>')
        Colored = True
      end
      object b5_lblDustWind: TDaisyLabel
        Left = 792
        Top = 280
        Width = 146
        Height = 19
        TabOrder = 10
        Caption = 'Dust wind (dashes, use)'
      end
      object b5_svgClearDay: TDaisyAnimatedSVG
        Left = 1048
        Top = 72
        Width = 200
        Height = 200
        TabOrder = 11
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em"' +
            ' viewBox="0 0 512 512">'
          '<title>'
          'clear-day-fill</title>'
          '<defs>'
          
            '<linearGradient id="SVGJ7o51c0h" x1="150" x2="234" y1="119.2" y2' +
            '="264.8" gradientUnits="userSpaceOnUse">'
          '<stop offset="0" stop-color="#fbbf24"/>'
          '<stop offset=".5" stop-color="#fbbf24"/>'
          '<stop offset="1" stop-color="#f59e0b"/>'
          '</linearGradient>'
          '<symbol id="SVGdsIlseCu" viewBox="0 0 384 384">'
          
            '<circle cx="192" cy="192" r="84" fill="url(#SVGJ7o51c0h)" stroke' +
            '="#f8af18" stroke-miterlimit="10" stroke-width="6"/>'
          
            '<path fill="none" stroke="#fbbf24" stroke-linecap="round" stroke' +
            '-miterlimit="10" stroke-width="24" d="M192 61.7V12m0 360v-49.7m9' +
            '2.2-222.5l35-35M64.8 319.2l35.1-35.1m0-184.4l-35-35m254.5 254.5l' +
            '-35.1-35.1M61.7 192H12m360 0h-49.7">'
          
            '<animateTransform additive="sum" attributeName="transform" dur="' +
            '6s" repeatCount="indefinite" type="rotate" values="0 192 192; 45' +
            ' 192 192"/>'
          '</path>'
          '</symbol>'
          '</defs>'
          
            '<use width="384" height="384" href="#SVGdsIlseCu" transform="tra' +
            'nslate(64 64)"/>'
          '</svg>')
        Colored = True
      end
      object b5_lblClearDay: TDaisyLabel
        Left = 1048
        Top = 280
        Width = 174
        Height = 19
        TabOrder = 12
        Caption = 'Clear day (rotating sun, use)'
      end
      object b5_chkSVGActive: TDaisyCheckBox
        Left = 24
        Top = 232
        Width = 121
        Height = 30
        Cursor = crHandPoint
        TabOrder = 3
        TabStop = True
        Checked = True
        Caption = 'Animate SVG'
        OnChange = b5_SVGActiveChange
      end
      object b5_btnSVGRestart: TDaisyButton
        Left = 240
        Top = 232
        Width = 120
        Height = 40
        Cursor = crHandPoint
        TabOrder = 5
        TabStop = True
        OnClick = b5_SVGRestartClick
        Caption = 'Restart'
      end
    end
    object tabBadge: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 2
      Caption = 'Badge'
      object tabBadgePages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        object tabBadgeExample1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Badges'
          object b3_lblBadge: TLabel
            Left = 24
            Top = 8
            Width = 48
            Height = 21
            Caption = 'Badge'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblSizes: TLabel
            Left = 24
            Top = 84
            Width = 88
            Height = 21
            Caption = 'Badge sizes'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblColors: TLabel
            Left = 24
            Top = 168
            Width = 136
            Height = 21
            Caption = 'Badge with colors'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_bdgDefault: TDaisyBadge
            Left = 24
            Top = 40
            Width = 62
            Height = 24
            TabOrder = 0
            Caption = 'Badge'
          end
          object b3_bdgNeutral: TDaisyBadge
            Left = 128
            Top = 40
            Width = 67
            Height = 24
            Variant = dvNeutral
            TabOrder = 1
            Caption = 'neutral'
          end
          object b3_bdgPrimary: TDaisyBadge
            Left = 232
            Top = 40
            Width = 71
            Height = 24
            Variant = dvPrimary
            TabOrder = 2
            Caption = 'primary'
          end
          object b3_bdgSecondary: TDaisyBadge
            Left = 336
            Top = 40
            Width = 86
            Height = 24
            Variant = dvSecondary
            TabOrder = 3
            Caption = 'secondary'
          end
          object b3_bdgAccent: TDaisyBadge
            Left = 440
            Top = 40
            Width = 63
            Height = 24
            Variant = dvAccent
            TabOrder = 4
            Caption = 'accent'
          end
          object b3_bdgGhost: TDaisyBadge
            Left = 544
            Top = 40
            Width = 59
            Height = 24
            TabOrder = 5
            Style = dsGhost
            Caption = 'ghost'
          end
          object b3_bdgXS: TDaisyBadge
            Left = 24
            Top = 124
            Width = 44
            Height = 16
            Variant = dvPrimary
            SizeKind = dzXS
            TabOrder = 6
            Caption = 'Xsmall'
          end
          object b3_bdgSM: TDaisyBadge
            Left = 128
            Top = 122
            Width = 49
            Height = 20
            Variant = dvPrimary
            SizeKind = dzSM
            TabOrder = 7
            Caption = 'Small'
          end
          object b3_bdgMD: TDaisyBadge
            Left = 232
            Top = 120
            Width = 75
            Height = 24
            Variant = dvPrimary
            TabOrder = 8
            Caption = 'Medium'
          end
          object b3_bdgLG: TDaisyBadge
            Left = 336
            Top = 118
            Width = 67
            Height = 28
            Variant = dvPrimary
            SizeKind = dzLG
            TabOrder = 9
            Caption = 'Large'
          end
          object b3_bdgXL: TDaisyBadge
            Left = 440
            Top = 116
            Width = 82
            Height = 32
            Variant = dvPrimary
            SizeKind = dzXL
            TabOrder = 10
            Caption = 'Xlarge'
          end
          object b3_bdgColNeutral: TDaisyBadge
            Left = 24
            Top = 200
            Width = 67
            Height = 24
            Variant = dvNeutral
            TabOrder = 11
            Caption = 'neutral'
          end
          object b3_bdgColPrimary: TDaisyBadge
            Left = 128
            Top = 200
            Width = 71
            Height = 24
            Variant = dvPrimary
            TabOrder = 12
            Caption = 'primary'
          end
          object b3_bdgColSecondary: TDaisyBadge
            Left = 232
            Top = 200
            Width = 86
            Height = 24
            Variant = dvSecondary
            TabOrder = 13
            Caption = 'secondary'
          end
          object b3_bdgColAccent: TDaisyBadge
            Left = 336
            Top = 200
            Width = 63
            Height = 24
            Variant = dvAccent
            TabOrder = 14
            Caption = 'accent'
          end
          object b3_bdgColInfo: TDaisyBadge
            Left = 440
            Top = 200
            Width = 47
            Height = 24
            Variant = dvInfo
            TabOrder = 15
            Caption = 'info'
          end
          object b3_bdgColSuccess: TDaisyBadge
            Left = 544
            Top = 200
            Width = 69
            Height = 24
            Variant = dvSuccess
            TabOrder = 16
            Caption = 'success'
          end
          object b3_bdgColWarning: TDaisyBadge
            Left = 648
            Top = 200
            Width = 73
            Height = 24
            Variant = dvWarning
            TabOrder = 17
            Caption = 'warning'
          end
          object b3_bdgColError: TDaisyBadge
            Left = 752
            Top = 200
            Width = 54
            Height = 24
            Variant = dvError
            TabOrder = 18
            Caption = 'error'
          end
        end
        object tabBadgeExample2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Styles'
          object b3_lblSoft: TLabel
            Left = 24
            Top = 8
            Width = 159
            Height = 21
            Caption = 'Badge with soft style'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblOutline: TLabel
            Left = 24
            Top = 80
            Width = 185
            Height = 21
            Caption = 'Badge with outline style'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblDash: TLabel
            Left = 24
            Top = 152
            Width = 166
            Height = 21
            Caption = 'Badge with dash style'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_bdgSoftNeutral: TDaisyBadge
            Left = 24
            Top = 40
            Width = 67
            Height = 24
            Variant = dvNeutral
            TabOrder = 0
            Style = dsSoft
            Caption = 'neutral'
          end
          object b3_bdgSoftPrimary: TDaisyBadge
            Left = 128
            Top = 40
            Width = 71
            Height = 24
            Variant = dvPrimary
            TabOrder = 1
            Style = dsSoft
            Caption = 'primary'
          end
          object b3_bdgSoftSecondary: TDaisyBadge
            Left = 232
            Top = 40
            Width = 86
            Height = 24
            Variant = dvSecondary
            TabOrder = 2
            Style = dsSoft
            Caption = 'secondary'
          end
          object b3_bdgSoftAccent: TDaisyBadge
            Left = 336
            Top = 40
            Width = 63
            Height = 24
            Variant = dvAccent
            TabOrder = 3
            Style = dsSoft
            Caption = 'accent'
          end
          object b3_bdgSoftInfo: TDaisyBadge
            Left = 440
            Top = 40
            Width = 47
            Height = 24
            Variant = dvInfo
            TabOrder = 4
            Style = dsSoft
            Caption = 'info'
          end
          object b3_bdgSoftSuccess: TDaisyBadge
            Left = 544
            Top = 40
            Width = 69
            Height = 24
            Variant = dvSuccess
            TabOrder = 5
            Style = dsSoft
            Caption = 'success'
          end
          object b3_bdgSoftWarning: TDaisyBadge
            Left = 648
            Top = 40
            Width = 73
            Height = 24
            Variant = dvWarning
            TabOrder = 6
            Style = dsSoft
            Caption = 'warning'
          end
          object b3_bdgSoftError: TDaisyBadge
            Left = 752
            Top = 40
            Width = 54
            Height = 24
            Variant = dvError
            TabOrder = 7
            Style = dsSoft
            Caption = 'error'
          end
          object b3_bdgOutNeutral: TDaisyBadge
            Left = 24
            Top = 112
            Width = 67
            Height = 24
            Variant = dvNeutral
            TabOrder = 8
            Style = dsOutline
            Caption = 'neutral'
          end
          object b3_bdgOutPrimary: TDaisyBadge
            Left = 128
            Top = 112
            Width = 71
            Height = 24
            Variant = dvPrimary
            TabOrder = 9
            Style = dsOutline
            Caption = 'primary'
          end
          object b3_bdgOutSecondary: TDaisyBadge
            Left = 232
            Top = 112
            Width = 86
            Height = 24
            Variant = dvSecondary
            TabOrder = 10
            Style = dsOutline
            Caption = 'secondary'
          end
          object b3_bdgOutAccent: TDaisyBadge
            Left = 336
            Top = 112
            Width = 63
            Height = 24
            Variant = dvAccent
            TabOrder = 11
            Style = dsOutline
            Caption = 'accent'
          end
          object b3_bdgOutInfo: TDaisyBadge
            Left = 440
            Top = 112
            Width = 47
            Height = 24
            Variant = dvInfo
            TabOrder = 12
            Style = dsOutline
            Caption = 'info'
          end
          object b3_bdgOutSuccess: TDaisyBadge
            Left = 544
            Top = 112
            Width = 69
            Height = 24
            Variant = dvSuccess
            TabOrder = 13
            Style = dsOutline
            Caption = 'success'
          end
          object b3_bdgOutWarning: TDaisyBadge
            Left = 648
            Top = 112
            Width = 73
            Height = 24
            Variant = dvWarning
            TabOrder = 14
            Style = dsOutline
            Caption = 'warning'
          end
          object b3_bdgOutError: TDaisyBadge
            Left = 752
            Top = 112
            Width = 54
            Height = 24
            Variant = dvError
            TabOrder = 15
            Style = dsOutline
            Caption = 'error'
          end
          object b3_bdgDashNeutral: TDaisyBadge
            Left = 24
            Top = 184
            Width = 67
            Height = 24
            Variant = dvNeutral
            TabOrder = 16
            Style = dsDash
            Caption = 'neutral'
          end
          object b3_bdgDashPrimary: TDaisyBadge
            Left = 128
            Top = 184
            Width = 71
            Height = 24
            Variant = dvPrimary
            TabOrder = 17
            Style = dsDash
            Caption = 'primary'
          end
          object b3_bdgDashSecondary: TDaisyBadge
            Left = 232
            Top = 184
            Width = 86
            Height = 24
            Variant = dvSecondary
            TabOrder = 18
            Style = dsDash
            Caption = 'secondary'
          end
          object b3_bdgDashAccent: TDaisyBadge
            Left = 336
            Top = 184
            Width = 63
            Height = 24
            Variant = dvAccent
            TabOrder = 19
            Style = dsDash
            Caption = 'accent'
          end
          object b3_bdgDashInfo: TDaisyBadge
            Left = 440
            Top = 184
            Width = 47
            Height = 24
            Variant = dvInfo
            TabOrder = 20
            Style = dsDash
            Caption = 'info'
          end
          object b3_bdgDashSuccess: TDaisyBadge
            Left = 544
            Top = 184
            Width = 69
            Height = 24
            Variant = dvSuccess
            TabOrder = 21
            Style = dsDash
            Caption = 'success'
          end
          object b3_bdgDashWarning: TDaisyBadge
            Left = 648
            Top = 184
            Width = 73
            Height = 24
            Variant = dvWarning
            TabOrder = 22
            Style = dsDash
            Caption = 'warning'
          end
          object b3_bdgDashError: TDaisyBadge
            Left = 752
            Top = 184
            Width = 54
            Height = 24
            Variant = dvError
            TabOrder = 23
            Style = dsDash
            Caption = 'error'
          end
        end
        object tabBadgeExample3: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 2
          Caption = 'Special'
          object b3_lblNeutral: TLabel
            Left = 24
            Top = 8
            Width = 307
            Height = 21
            Caption = 'Neutral badge with outline or dash style'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblGhost: TLabel
            Left = 440
            Top = 8
            Width = 95
            Height = 21
            Caption = 'Badge ghost'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblEmpty: TLabel
            Left = 24
            Top = 80
            Width = 101
            Height = 21
            Caption = 'Empty badge'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_lblIcon: TLabel
            Left = 24
            Top = 160
            Width = 123
            Height = 21
            Caption = 'Badge with icon'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b3_bdgNeutralOutline: TDaisyBadge
            Left = 24
            Top = 40
            Width = 66
            Height = 24
            Variant = dvNeutral
            TabOrder = 0
            Style = dsOutline
            Caption = 'outline'
          end
          object b3_bdgNeutralDash: TDaisyBadge
            Left = 128
            Top = 40
            Width = 53
            Height = 24
            Variant = dvNeutral
            TabOrder = 1
            Style = dsDash
            Caption = 'dash'
          end
          object b3_bdgGhostMD: TDaisyBadge
            Left = 440
            Top = 40
            Width = 59
            Height = 24
            TabOrder = 2
            Style = dsGhost
            Caption = 'ghost'
          end
          object b3_bdgGhostLG: TDaisyBadge
            Left = 544
            Top = 38
            Width = 67
            Height = 28
            SizeKind = dzLG
            TabOrder = 3
            Style = dsGhost
            Caption = 'ghost'
          end
          object b3_bdgEmptyXS: TDaisyBadge
            Left = 24
            Top = 116
            Width = 16
            Height = 16
            Variant = dvPrimary
            SizeKind = dzXS
            TabOrder = 4
            Caption = ''
          end
          object b3_bdgEmptySM: TDaisyBadge
            Left = 72
            Top = 114
            Width = 20
            Height = 20
            Variant = dvSecondary
            SizeKind = dzSM
            TabOrder = 5
            Caption = ''
          end
          object b3_bdgEmptyMD: TDaisyBadge
            Left = 120
            Top = 112
            Width = 24
            Height = 24
            Variant = dvAccent
            TabOrder = 6
            Caption = ''
          end
          object b3_bdgEmptyLG: TDaisyBadge
            Left = 168
            Top = 110
            Width = 28
            Height = 28
            Variant = dvInfo
            SizeKind = dzLG
            TabOrder = 7
            Caption = ''
          end
          object b3_bdgEmptyXL: TDaisyBadge
            Left = 216
            Top = 108
            Width = 32
            Height = 32
            Variant = dvError
            SizeKind = dzXL
            TabOrder = 8
            Caption = ''
          end
          object b3_bdgIconInfo: TDaisyBadge
            Left = 24
            Top = 192
            Width = 67
            Height = 24
            Variant = dvInfo
            TabOrder = 9
            Caption = 'Info'
            Icon = diInfo
          end
          object b3_bdgIconSuccess: TDaisyBadge
            Left = 128
            Top = 192
            Width = 89
            Height = 24
            Variant = dvSuccess
            TabOrder = 10
            Caption = 'Success'
            Icon = diSuccess
          end
          object b3_bdgIconWarning: TDaisyBadge
            Left = 248
            Top = 192
            Width = 95
            Height = 24
            Variant = dvWarning
            TabOrder = 11
            Caption = 'Warning'
            Icon = diWarning
            IconPosition = bipRight
          end
          object b3_bdgIconError: TDaisyBadge
            Left = 368
            Top = 192
            Width = 73
            Height = 24
            Variant = dvError
            TabOrder = 12
            Caption = 'Error'
            Icon = diError
            IconPosition = bipRight
          end
          object b3_bdgIconAuto: TDaisyBadge
            Left = 470
            Top = 192
            Width = 102
            Height = 24
            Variant = dvSuccess
            TabOrder = 13
            Style = dsSoft
            Caption = 'Auto icon'
            Icon = diAuto
          end
        end
      end
    end
    object tabCard: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 3
      Caption = 'Card'
      object b1_lblCards: TLabel
        Left = 16
        Top = 8
        Width = 42
        Height = 21
        Caption = 'Cards'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_cardDefault: TDaisyCard
        Left = 16
        Top = 40
        Width = 300
        Height = 210
        TabOrder = 0
        Bordered = False
        Title = 'Life hack'
        Body = 
          'How to park your car at your garage, and then actually get out o' +
          'f it.'
        DesignSize = (
          300
          210)
        object b1_btnBuyDefault: TDaisyButton
          Left = 172
          Top = 142
          Width = 96
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          Anchors = [akRight, akBottom]
          TabOrder = 0
          TabStop = True
          Action = b1_actBuyNow
          Caption = 'Button'
        end
      end
      object b1_cardPrimary: TDaisyCard
        Left = 336
        Top = 40
        Width = 300
        Height = 210
        Variant = dvPrimary
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        TabOrder = 1
        Bordered = False
        Title = 'Primary card'
        Body = 'Cards can use any variant, just like buttons.'
        DesignSize = (
          300
          210)
        object b1_btnBuyPrimary: TDaisyButton
          Left = 172
          Top = 142
          Width = 96
          Height = 40
          Cursor = crHandPoint
          Variant = dvNeutral
          Anchors = [akRight, akBottom]
          TabOrder = 0
          TabStop = True
          Action = b1_actBuyNow
          Caption = 'Button'
        end
      end
      object b1_cardBordered: TDaisyCard
        Left = 656
        Top = 40
        Width = 300
        Height = 210
        ShadowSize = 0
        TabOrder = 2
        Style = dsOutline
        Title = 'Bordered'
        Body = 'A flat card with a border and no shadow.'
        DesignSize = (
          300
          210)
        object b1_btnBuyBordered: TDaisyButton
          Left = 172
          Top = 142
          Width = 96
          Height = 40
          Cursor = crHandPoint
          Variant = dvNeutral
          Anchors = [akRight, akBottom]
          TabOrder = 0
          TabStop = True
          Action = b1_actBuyNow
          Caption = 'Button'
        end
      end
    end
    object tabChart: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 4
      Caption = 'Chart'
      object tabChartPages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        object tabChartExample1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Line'
          object ch_lblLine: TDaisyLabel
            Left = 24
            Top = 8
            Width = 102
            Height = 19
            TabOrder = 0
            Caption = 'Line - two series'
          end
          object ch_lblArea: TDaisyLabel
            Left = 652
            Top = 8
            Width = 127
            Height = 19
            TabOrder = 1
            Caption = 'Line - area, no y axis'
          end
          object ch_chLine: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            Series = <
              item
                Name = 'Clicks'
                Data = '6500, 6418, 6456, 6526, 6356, 6456'
                Color = '#1A56DB'
              end
              item
                Name = 'CPC'
                Data = '6456, 6356, 6526, 6332, 6418, 6500'
                Color = '#7E3AF2'
              end>
            Labels.Strings = (
              '01 Feb'
              '02 Feb'
              '03 Feb'
              '04 Feb'
              '05 Feb'
              '06 Feb')
          end
          object ch_chArea: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctArea
            Series = <
              item
                Name = 'New users'
                Data = '6500, 6418, 6456, 6526, 6356, 6456'
                Color = '#1A56DB'
              end>
            Labels.Strings = (
              '01 Feb'
              '02 Feb'
              '03 Feb'
              '04 Feb'
              '05 Feb'
              '06 Feb')
            LegendPosition = dlpNone
            ShowYAxis = False
          end
        end
        object tabChartExample2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Column'
          object ch_lblColumn: TDaisyLabel
            Left = 24
            Top = 8
            Width = 125
            Height = 19
            TabOrder = 0
            Caption = 'Column - two series'
          end
          object ch_lblColumnStacked: TDaisyLabel
            Left = 652
            Top = 8
            Width = 110
            Height = 19
            TabOrder = 1
            Caption = 'Column - stacked'
          end
          object ch_chColumn: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            ChartType = dctColumn
            Series = <
              item
                Name = 'Organic'
                Data = '231, 122, 63, 421, 122, 323, 111'
                Color = '#1A56DB'
              end
              item
                Name = 'Social media'
                Data = '232, 113, 341, 224, 522, 411, 243'
                Color = '#FDBA8C'
              end>
            Labels.Strings = (
              'Mon'
              'Tue'
              'Wed'
              'Thu'
              'Fri'
              'Sat'
              'Sun')
          end
          object ch_chColumnStacked: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctColumn
            Series = <
              item
                Name = 'Organic'
                Data = '231, 122, 63, 421, 122, 323, 111'
                Color = '#1A56DB'
              end
              item
                Name = 'Social media'
                Data = '232, 113, 341, 224, 522, 411, 243'
                Color = '#FDBA8C'
              end>
            Labels.Strings = (
              'Mon'
              'Tue'
              'Wed'
              'Thu'
              'Fri'
              'Sat'
              'Sun')
            Stacked = True
          end
        end
        object tabChartExample3: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 2
          Caption = 'Bar'
          object ch_lblBar: TDaisyLabel
            Left = 24
            Top = 8
            Width = 160
            Height = 19
            TabOrder = 0
            Caption = 'Bar - income and expense'
          end
          object ch_lblBarLabels: TDaisyLabel
            Left = 652
            Top = 8
            Width = 101
            Height = 19
            TabOrder = 1
            Caption = 'Bar - data labels'
          end
          object ch_chBar: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            ChartType = dctBar
            Series = <
              item
                Name = 'Income'
                Data = '1420, 1620, 1820, 1420, 1650, 2120'
                Color = '#007A55'
              end
              item
                Name = 'Expense'
                Data = '788, 810, 866, 788, 1100, 1200'
                Color = '#C70036'
              end>
            Labels.Strings = (
              'Jul'
              'Aug'
              'Sep'
              'Oct'
              'Nov'
              'Dec')
            BarRadius = 6
            ValuePrefix = '$'
          end
          object ch_chBarLabels: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctBar
            Series = <
              item
                Name = 'Visits'
                Data = '420, 380, 290, 210, 160'
                Color = '#1A56DB'
              end>
            Labels.Strings = (
              'Direct'
              'Google'
              'Facebook'
              'LinkedIn'
              'Twitter')
            DataLabels = True
            LegendPosition = dlpNone
            ShowGrid = False
            ShowXAxis = False
          end
        end
        object tabChartExample4: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 3
          Caption = 'Pie'
          object ch_lblPie: TDaisyLabel
            Left = 24
            Top = 8
            Width = 99
            Height = 19
            TabOrder = 0
            Caption = 'Pie - data labels'
          end
          object ch_lblPieRight: TDaisyLabel
            Left = 652
            Top = 8
            Width = 152
            Height = 19
            TabOrder = 1
            Caption = 'Pie - legend on the right'
          end
          object ch_chPie: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            ChartType = dctPie
            Series = <
              item
                Name = 'Traffic'
                Data = '52.8, 26.8, 20.4'
              end>
            Labels.Strings = (
              'Direct'
              'Sponsor'
              'Affiliate')
            Colors.Strings = (
              '#1C64F2'
              '#16BDCA'
              '#9061F9')
            DataLabels = True
            ValueSuffix = '%'
          end
          object ch_chPieRight: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctPie
            Series = <
              item
                Name = 'Browsers'
                Data = '63, 20, 10, 7'
              end>
            Labels.Strings = (
              'Chrome'
              'Safari'
              'Firefox'
              'Edge')
            LegendPosition = dlpRight
            ValueSuffix = '%'
          end
        end
        object tabChartExample5: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 4
          Caption = 'Donut'
          object ch_lblDonut: TDaisyLabel
            Left = 24
            Top = 8
            Width = 164
            Height = 19
            TabOrder = 0
            Caption = 'Donut - total in the centre'
          end
          object ch_lblDonutThin: TDaisyLabel
            Left = 652
            Top = 8
            Width = 232
            Height = 19
            TabOrder = 1
            Caption = 'Donut - thin ring, legend on the right'
          end
          object ch_chDonut: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            ChartType = dctDonut
            Series = <
              item
                Name = 'Visitors'
                Data = '3500, 2350, 240, 540'
              end>
            Labels.Strings = (
              'Direct'
              'Sponsor'
              'Affiliate'
              'Email marketing')
            Colors.Strings = (
              '#1C64F2'
              '#16BDCA'
              '#FDBA8C'
              '#E74694')
            TotalLabel = 'Unique visitors'
          end
          object ch_chDonutThin: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctDonut
            Series = <
              item
                Name = 'Devices'
                Data = '58, 31, 11'
              end>
            Labels.Strings = (
              'Desktop'
              'Mobile'
              'Tablet')
            DataLabels = True
            LegendPosition = dlpRight
            ShowTotal = False
            HoleSize = 80
            ValueSuffix = '%'
          end
        end
        object tabChartExample6: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 5
          Caption = 'Radial'
          object ch_lblRadial: TDaisyLabel
            Left = 24
            Top = 8
            Width = 118
            Height = 19
            TabOrder = 0
            Caption = 'Radial - three rings'
          end
          object ch_lblRadialSingle: TDaisyLabel
            Left = 652
            Top = 8
            Width = 103
            Height = 19
            TabOrder = 1
            Caption = 'Radial - one ring'
          end
          object ch_chRadial: TDaisyChart
            Left = 24
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 2
            ChartType = dctRadial
            Series = <
              item
                Name = 'Progress'
                Data = '90, 85, 70'
              end>
            Labels.Strings = (
              'Done tasks'
              'In progress'
              'To do')
            Colors.Strings = (
              '#1C64F2'
              '#16BDCA'
              '#FDBA8C')
            TotalLabel = 'Average'
            ValueSuffix = '%'
          end
          object ch_chRadialSingle: TDaisyChart
            Left = 652
            Top = 36
            Width = 600
            Height = 400
            TabOrder = 3
            ChartType = dctRadial
            Series = <
              item
                Name = 'Progress'
                Data = '75'
              end>
            Labels.Strings = (
              'Progress')
            LegendPosition = dlpNone
            TotalLabel = 'Progress'
            ValueSuffix = '%'
          end
        end
      end
    end
    object tabChatbubble: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 5
      Caption = 'Chat bubble'
      object b4_chatStart: TDaisyChatBubble
        Left = 24
        Top = 8
        Width = 380
        Height = 76
        TabOrder = 0
        Caption = 'You were the Chosen One!'
        Header = 'Obi-Wan Kenobi'
        HeaderTime = '12:45'
        Footer = 'Delivered'
        AvatarText = #55357#56832
      end
      object b4_chatEnd: TDaisyChatBubble
        Left = 24
        Top = 96
        Width = 380
        Height = 76
        TabOrder = 1
        Caption = 'I hate you!'
        Placement = cpEnd
        Header = 'Anakin'
        HeaderTime = '12:46'
        Footer = 'Seen at 12:46'
        AvatarText = #55357#56845
      end
      object b4_chatSvg: TDaisyChatBubble
        Left = 24
        Top = 184
        Width = 380
        Height = 76
        TabOrder = 2
        Caption = 'SVG avatars work too.'
        Header = 'Heart'
        Footer = 'Sent'
        SVG.Strings = (
          
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill' +
            '="none" stroke="currentColor">'
          
            '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
            '6-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.76' +
            '5 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z"/>'
          '</svg>')
      end
      object b4_chatEmoji: TDaisyChatBubble
        Left = 24
        Top = 272
        Width = 380
        Height = 44
        TabOrder = 3
        Caption = 'Colour emoji: '#55356#57225' '#55357#56960' '#55357#56613' '#55356#57269
        AvatarText = #55357#56395
      end
      object b4_chatPrimary: TDaisyChatBubble
        Left = 424
        Top = 8
        Width = 380
        Height = 44
        Variant = dvPrimary
        TabOrder = 4
        Caption = 'Primary'
        AvatarText = #55357#56832
      end
      object b4_chatSecondary: TDaisyChatBubble
        Left = 424
        Top = 60
        Width = 380
        Height = 44
        Variant = dvSecondary
        TabOrder = 6
        Caption = 'Secondary'
        Placement = cpEnd
        AvatarText = #55357#56846
      end
      object b4_chatAccent: TDaisyChatBubble
        Left = 424
        Top = 112
        Width = 380
        Height = 44
        Variant = dvAccent
        TabOrder = 8
        Caption = 'Accent'
        AvatarText = #55356#57272
      end
      object b4_chatInfo: TDaisyChatBubble
        Left = 424
        Top = 164
        Width = 380
        Height = 44
        Variant = dvInfo
        TabOrder = 10
        Caption = 'Info'
        Placement = cpEnd
        AvatarText = #55357#56420
      end
      object b4_chatSuccess: TDaisyChatBubble
        Left = 424
        Top = 216
        Width = 380
        Height = 44
        Variant = dvSuccess
        TabOrder = 11
        Caption = 'Success'
        AvatarText = #55356#57173
      end
      object b4_chatWarning: TDaisyChatBubble
        Left = 424
        Top = 268
        Width = 380
        Height = 44
        Variant = dvWarning
        TabOrder = 12
        Caption = 'Warning'
        Placement = cpEnd
        AvatarText = #55357#56613
      end
      object b4_chatError: TDaisyChatBubble
        Left = 424
        Top = 320
        Width = 380
        Height = 44
        Variant = dvError
        TabOrder = 5
        Caption = 'Error'
        AvatarText = #55358#56598
      end
      object b4_chatNoAvatar: TDaisyChatBubble
        Left = 824
        Top = 8
        Width = 380
        Height = 76
        TabOrder = 7
        Caption = 'A bubble without an avatar.'
        Header = 'Anonymous'
        HeaderTime = 'now'
        Footer = 'Delivered'
        ShowAvatar = False
      end
      object b4_chatNoAvatarEnd: TDaisyChatBubble
        Left = 824
        Top = 96
        Width = 380
        Height = 76
        Variant = dvNeutral
        TabOrder = 9
        Caption = 'And one to the end.'
        Placement = cpEnd
        Header = 'Me'
        Footer = 'Seen'
        ShowAvatar = False
      end
      object b4_edtChatText: TDaisyTextInput
        Left = 848
        Top = 237
        Width = 356
        Height = 32
        Cursor = crIBeam
        SizeKind = dzSM
        TabOrder = 13
        TabStop = True
        Text = ''
        OnChange = b4_ChatEditChange
      end
      object b4_edtChatHeader: TDaisyTextInput
        Left = 848
        Top = 280
        Width = 356
        Height = 32
        Cursor = crIBeam
        SizeKind = dzSM
        TabOrder = 14
        TabStop = True
        Text = ''
        OnChange = b4_ChatEditChange
      end
      object b4_lblChatEdit: TDaisyLabel
        Left = 848
        Top = 216
        Width = 125
        Height = 19
        TabOrder = 15
        Caption = 'Edit the first bubble:'
      end
    end
    object tabCountdown: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 6
      Caption = 'Countdown'
      object b4_cdPlain: TDaisyCountdown
        Left = 24
        Top = 8
        Width = 44
        Height = 52
        Cursor = crHandPoint
        TabOrder = 0
        OnClick = b4_CountdownClick
        Segments = <
          item
            Value = 59
          end>
        Active = True
      end
      object b4_cdLarge: TDaisyCountdown
        Left = 100
        Top = 8
        Width = 70
        Height = 85
        Cursor = crHandPoint
        SizeKind = dzXL
        TabOrder = 1
        OnClick = b4_CountdownClick
        Segments = <
          item
            Value = 42
          end>
        Active = True
      end
      object b4_cdClock: TDaisyCountdown
        Left = 240
        Top = 8
        Width = 148
        Height = 52
        Cursor = crHandPoint
        TabOrder = 2
        OnClick = b4_CountdownClick
        Segments = <
          item
            Value = 10
          end
          item
            Value = 24
          end
          item
            Value = 59
          end>
        Separator = ':'
        Active = True
      end
      object b4_cdLabels: TDaisyCountdown
        Left = 440
        Top = 8
        Width = 353
        Height = 52
        Cursor = crHandPoint
        TabOrder = 3
        OnClick = b4_CountdownClick
        Segments = <
          item
            Value = 15
            Caption = 'days'
          end
          item
            Value = 10
            Caption = 'hours'
          end
          item
            Value = 24
            Caption = 'min'
          end
          item
            Value = 59
            Caption = 'sec'
          end>
        LabelPlacement = clAfter
        Active = True
      end
      object b4_cdBelow: TDaisyCountdown
        Left = 24
        Top = 104
        Width = 164
        Height = 71
        Cursor = crHandPoint
        TabOrder = 4
        OnClick = b4_CountdownClick
        Background = dbBase200
        Bordered = False
        Segments = <
          item
            Value = 10
            Caption = 'hours'
          end
          item
            Value = 24
            Caption = 'min'
          end
          item
            Value = 59
            Caption = 'sec'
          end>
        LabelPlacement = clBelow
        Active = True
      end
      object b4_cdBoxed: TDaisyCountdown
        Left = 320
        Top = 104
        Width = 236
        Height = 83
        Cursor = crHandPoint
        TabOrder = 5
        OnClick = b4_CountdownClick
        Background = dbBase200
        Bordered = False
        Segments = <
          item
            Value = 10
            Caption = 'hours'
          end
          item
            Value = 24
            Caption = 'min'
          end
          item
            Value = 59
            Caption = 'sec'
          end>
        LabelPlacement = clBelow
        Boxed = True
        Active = True
      end
      object b4_cdLive: TDaisyCountdown
        Left = 620
        Top = 104
        Width = 152
        Height = 83
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 6
        OnClick = b4_CountdownClick
        Background = dbBase200
        Bordered = False
        Segments = <
          item
            Caption = 'min'
          end
          item
            Value = 30
            Caption = 'sec'
          end>
        LabelPlacement = clBelow
        Boxed = True
        Active = True
        OnFinished = b4_CountdownFinished
      end
      object b4_cdMinutes: TDaisyCountdown
        Left = 24
        Top = 220
        Width = 152
        Height = 83
        Cursor = crHandPoint
        Variant = dvAccent
        TabOrder = 7
        OnClick = b4_CountdownClick
        Background = dbBase200
        Bordered = False
        Segments = <
          item
            Value = 10
            Caption = 'hours'
          end
          item
            Value = 24
            Caption = 'min'
          end
          item
            Value = 59
            Caption = 'sec'
          end>
        LabelPlacement = clBelow
        Boxed = True
        Active = True
        ShowSeconds = False
      end
    end
    object tabLabel: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 7
      Caption = 'Label'
      object b5_dlbHeading: TDaisyLabel
        Left = 24
        Top = 16
        Width = 189
        Height = 30
        SizeKind = dzXL
        TabOrder = 0
        Caption = 'A big heading label'
      end
      object b5_dlbBody: TDaisyLabel
        Left = 24
        Top = 56
        Width = 220
        Height = 19
        TabOrder = 2
        Caption = 'A normal label in the current theme'
      end
      object b5_dlbMuted: TDaisyLabel
        Left = 24
        Top = 84
        Width = 201
        Height = 19
        TabOrder = 4
        Caption = 'A muted label for secondary text'
        Muted = True
      end
      object b5_dlbEmoji: TDaisyLabel
        Left = 24
        Top = 112
        Width = 304
        Height = 25
        SizeKind = dzLG
        TabOrder = 1
        Caption = 'Colour emoji: '#55357#56832' '#55357#56960' '#55356#57225' '#55357#56613' '#55356#57173' '#55358#56598
      end
      object b5_dlbWrap: TDaisyLabel
        Left = 24
        Top = 148
        Width = 560
        Height = 38
        TabOrder = 3
        Caption = 
          'Labels can wrap long text over several lines, and they are drawn' +
          ' with Direct2D so emoji such as '#55357#56832' stay in colour.'
        WordWrap = True
      end
    end
    object tabList: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 8
      Caption = 'List'
      object b4_lstSecond: TDaisyList
        Left = 24
        Top = 8
        Width = 380
        Height = 256
        TabOrder = 0
        Items = <
          item
            Title = 'Dio Lupa'
            Subtitle = 'Remaining Reason'
            Icon.Emoji = #55356#57269
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M8 5v14l11-7z"/></svg>')
            Action2.SVG.Strings = (
              
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill' +
                '="none" stroke="currentColor">'
              
                '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
                '6-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.76' +
                '5 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z"/>'
              '</svg>')
          end
          item
            Title = 'Ellie Beilish'
            Subtitle = 'Bears of a fever'
            Icon.Emoji = #55356#57272
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M8 5v14l11-7z"/></svg>')
            Action2.SVG.Strings = (
              
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill' +
                '="none" stroke="currentColor">'
              
                '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
                '6-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.76' +
                '5 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z"/>'
              '</svg>')
          end
          item
            Title = 'Sabrino Gardener'
            Subtitle = 'Cappuccino'
            Icon.Emoji = #55357#56960
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M8 5v14l11-7z"/></svg>')
            Action2.SVG.Strings = (
              
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill' +
                '="none" stroke="currentColor">'
              
                '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
                '6-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.76' +
                '5 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z"/>'
              '</svg>')
          end>
        Header = 'Most played songs this week'
        OnItemClick = b4_ListItemClick
      end
      object b4_lstThird: TDaisyList
        Left = 424
        Top = 8
        Width = 380
        Height = 256
        TabOrder = 1
        Items = <
          item
            Title = 'Margherita Pizza'
            Subtitle = 'Order #1042'
            Description = 'Out for delivery, arriving in 10 minutes.'
            Icon.Emoji = #55356#57173
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M9 5l7 7-7 7"/></svg>')
          end
          item
            Title = 'Launch kit'
            Subtitle = 'Order #1043'
            Description = 'Packed and waiting for a courier.'
            Icon.Emoji = #55357#56960
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M9 5l7 7-7 7"/></svg>')
          end
          item
            Title = 'Party supplies'
            Subtitle = 'Order #1044'
            Description = 'Delivered yesterday.'
            Icon.Emoji = #55356#57225
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M9 5l7 7-7 7"/></svg>')
          end>
        Header = 'Third column grows'
        Layout = llThirdGrows
        OnItemClick = b4_ListItemClick
      end
      object b4_lstWrap: TDaisyList
        Left = 824
        Top = 8
        Width = 380
        Height = 259
        TabOrder = 2
        Items = <
          item
            Title = 'Fix login bug'
            Subtitle = 'High priority'
            Description = 
              'Users on older browsers cannot sign in after the latest release.' +
              ' Reproduce, patch and add a regression test.'
            Icon.Emoji = #55357#56613
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M9 5l7 7-7 7"/></svg>')
          end
          item
            Title = 'Automate reports'
            Subtitle = 'Medium priority'
            Description = 'Replace the weekly manual export with a scheduled bot run.'
            Icon.Emoji = #55358#56598
            Action.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"><path' +
                ' d="M9 5l7 7-7 7"/></svg>')
          end>
        Header = 'Third column wraps'
        Layout = llThirdWraps
        OnItemClick = b4_ListItemClick
      end
    end
    object tabScrollBox: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 9
      Caption = 'ScrollBox'
      object lblScrollHelp: TDaisyLabel
        Left = 24
        Top = 12
        Width = 1250
        Height = 32
        TabOrder = 0
        Caption = 
          'Themed scrolling: wheel, Shift-wheel, draggable thumbs, arrows, ' +
          'Page Up/Down, Home/End.'
        AutoFit = False
      end
      object btnScrollTop: TDaisyButton
        Left = 24
        Top = 52
        Width = 140
        Height = 40
        Cursor = crHandPoint
        TabOrder = 1
        TabStop = True
        OnClick = ScrollTopClick
        Caption = 'Reset both'
      end
      object btnScrollEnd: TDaisyButton
        Left = 180
        Top = 52
        Width = 150
        Height = 40
        Cursor = crHandPoint
        TabOrder = 2
        TabStop = True
        OnClick = ScrollEndClick
        Caption = 'Scroll to end'
      end
      object btnScrollReveal: TDaisyButton
        Left = 346
        Top = 52
        Width = 190
        Height = 40
        Cursor = crHandPoint
        TabOrder = 3
        TabStop = True
        OnClick = ScrollRevealClick
        Caption = 'Reveal last field'
      end
      object lblScrollVertical: TDaisyLabel
        Left = 24
        Top = 106
        Width = 560
        Height = 32
        TabOrder = 4
        Caption = 'Vertical content with editable fields'
        AutoFit = False
      end
      object lblScrollBoth: TDaisyLabel
        Left = 660
        Top = 106
        Width = 620
        Height = 32
        TabOrder = 5
        Caption = 'Both axes, nested scrolling and interactive controls'
        AutoFit = False
      end
      object scrollVertical: TDaisyScrollBox
        Left = 24
        Top = 148
        Width = 580
        Height = 420
        TabOrder = 6
        TabStop = True
        OnScroll = ScrollPositionChange
        object lblScrollWelcome: TDaisyLabel
          Left = 20
          Top = 16
          Width = 500
          Height = 32
          TabOrder = 0
          Caption = 'These controls are stored in the form designer.'
          AutoFit = False
        end
        object edtScrollName: TDaisyTextInput
          Left = 20
          Top = 64
          Width = 480
          Height = 40
          Cursor = crIBeam
          TabOrder = 1
          TabStop = True
          Text = ''
          Placeholder = 'Your name'
        end
        object chkScrollUpdates: TDaisyCheckBox
          Left = 20
          Top = 128
          Width = 190
          Height = 30
          Cursor = crHandPoint
          TabOrder = 2
          TabStop = True
          Caption = 'Receive product updates'
        end
        object pnlScrollMiddle: TDaisyPanel
          Left = 20
          Top = 220
          Width = 500
          Height = 180
          TabOrder = 3
          Bordered = False
          object lblScrollMiddle: TDaisyLabel
            Left = 20
            Top = 20
            Width = 450
            Height = 32
            TabOrder = 0
            Caption = 'The scrollbox inherits the current Daisy theme.'
            AutoFit = False
          end
          object btnScrollInside: TDaisyButton
            Left = 20
            Top = 76
            Width = 160
            Height = 40
            Cursor = crHandPoint
            TabOrder = 1
            TabStop = True
            OnClick = ScrollContentClick
            Caption = 'Click me'
          end
        end
        object lblScrollBottom: TDaisyLabel
          Left = 20
          Top = 520
          Width = 500
          Height = 32
          TabOrder = 4
          Caption = 'The final field can be revealed with ScrollInView.'
          AutoFit = False
        end
        object edtScrollLast: TDaisyTextInput
          Left = 20
          Top = 580
          Width = 480
          Height = 40
          Cursor = crIBeam
          TabOrder = 5
          TabStop = True
          Text = ''
          Placeholder = 'Last field - scroll or use Reveal'
        end
      end
      object scrollBoth: TDaisyScrollBox
        Left = 660
        Top = 148
        Width = 650
        Height = 420
        TabOrder = 7
        TabStop = True
        OnScroll = ScrollPositionChange
        object pnlScrollCanvas: TDaisyPanel
          Left = 20
          Top = 20
          Width = 940
          Height = 640
          TabOrder = 0
          Bordered = False
          object lblScrollCanvas: TDaisyLabel
            Left = 20
            Top = 20
            Width = 700
            Height = 32
            TabOrder = 0
            Caption = 
              'A large canvas: scroll horizontally to find the nested scrollbox' +
              '.'
            AutoFit = False
          end
          object edtScrollCanvas: TDaisyTextInput
            Left = 20
            Top = 76
            Width = 360
            Height = 40
            Cursor = crIBeam
            TabOrder = 1
            TabStop = True
            Text = ''
            Placeholder = 'An editable control on the canvas'
          end
          object btnScrollCanvas: TDaisyButton
            Left = 650
            Top = 76
            Width = 220
            Height = 40
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 2
            TabStop = True
            OnClick = ScrollContentClick
            Caption = 'Canvas action'
          end
          object scrollNested: TDaisyScrollBox
            Left = 520
            Top = 220
            Width = 350
            Height = 240
            TabOrder = 3
            TabStop = True
            ContentHeight = 500
            object lblScrollNested: TDaisyLabel
              Left = 16
              Top = 16
              Width = 300
              Height = 32
              TabOrder = 0
              Caption = 'Nested scroll area'
              AutoFit = False
            end
            object chkScrollNested: TDaisyCheckBox
              Left = 16
              Top = 80
              Width = 143
              Height = 30
              Cursor = crHandPoint
              TabOrder = 1
              TabStop = True
              Caption = 'Nested checkbox'
            end
            object btnScrollNested: TDaisyButton
              Left = 16
              Top = 400
              Width = 220
              Height = 40
              Cursor = crHandPoint
              TabOrder = 2
              TabStop = True
              OnClick = ScrollContentClick
              Caption = 'Nested action'
            end
          end
          object lblScrollCanvasEnd: TDaisyLabel
            Left = 20
            Top = 560
            Width = 850
            Height = 32
            TabOrder = 4
            Caption = 
              'End of canvas - child positions stay stable while the viewport m' +
              'oves.'
            AutoFit = False
          end
        end
      end
      object lblScrollPosition: TDaisyLabel
        Left = 24
        Top = 596
        Width = 1250
        Height = 32
        TabOrder = 8
        Caption = 'Vertical: 0 | Canvas: 0, 0'
        AutoFit = False
      end
    end
    object tabStat: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 10
      Caption = 'Stat'
      object b4_statBasic: TDaisyStat
        Left = 24
        Top = 8
        Width = 455
        Height = 104
        TabOrder = 0
        Items = <
          item
            Title = 'Total Page Views'
            Value = '89,400'
            Description = '21% more than last month'
          end
          item
            Title = 'Downloads'
            Value = '31K'
            Description = 'Jan 1st - Feb 1st'
          end
          item
            Title = 'New Users'
            Value = '4,200'
            Description = '+400 (22%)'
          end>
        OnActionClick = b4_StatActionClick
      end
      object b4_statIcons: TDaisyStat
        Left = 24
        Top = 142
        Width = 678
        Height = 104
        TabOrder = 1
        Items = <
          item
            Title = 'Likes'
            Value = '25.6K'
            Description = '21% more than last month'
            Icon.SVG.Strings = (
              
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill' +
                '="none" stroke="currentColor">'
              
                '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
                '6-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.76' +
                '5 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12Z"/>'
              '</svg>')
            FigureVariant = dvPrimary
          end
          item
            Title = 'Page Views'
            Value = '2.6M'
            Description = '21% more than last month'
            Icon.Emoji = #55357#56520
            FigureVariant = dvSecondary
          end
          item
            Title = 'Tasks done'
            Value = '86%'
            Description = '31 tasks remaining'
            Icon.Emoji = #9889
          end>
      end
      object b4_statCentered: TDaisyStat
        Left = 24
        Top = 272
        Width = 401
        Height = 104
        TabOrder = 2
        Items = <
          item
            Title = 'Downloads'
            Value = '31K'
            Description = 'Jan 1st - Feb 1st'
          end
          item
            Title = 'New Users'
            Value = '4,200'
            Description = '+400 (22%)'
          end
          item
            Title = 'New Registers'
            Value = '1,200'
            Description = '-90 (14%)'
          end>
        Centered = True
      end
      object b4_statVertical: TDaisyStat
        Left = 960
        Top = 8
        Width = 138
        Height = 312
        TabOrder = 3
        Items = <
          item
            Title = 'Downloads'
            Value = '31K'
            Description = 'Jan 1st - Feb 1st'
          end
          item
            Title = 'New Users'
            Value = '4,200'
            Description = '+400 (22%)'
          end
          item
            Title = 'New Registers'
            Value = '1,200'
            Description = '-90 (14%)'
          end>
        Direction = sdVertical
      end
      object b4_statCustom: TDaisyStat
        Left = 440
        Top = 272
        Width = 324
        Height = 136
        TabOrder = 4
        Items = <
          item
            Title = 'Account balance'
            Value = '$89,400'
            Variant = dvPrimary
            ActionCaption = 'Add funds'
            ActionVariant = dvSuccess
          end
          item
            Title = 'Current balance'
            Value = '$89,400'
            Variant = dvNeutral
            ActionCaption = 'Withdraw'
            ActionVariant = dvError
          end>
        OnActionClick = b4_StatActionClick
      end
    end
    object tabStatus: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 11
      Caption = 'Status'
      object b5_lblStatusSizes: TLabel
        Left = 24
        Top = 16
        Width = 25
        Height = 15
        Caption = 'Sizes'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b5_lblStatusColors: TLabel
        Left = 300
        Top = 16
        Width = 34
        Height = 15
        Caption = 'Colors'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b5_lblStatusMore: TLabel
        Left = 660
        Top = 16
        Width = 153
        Height = 15
        Caption = 'Ping, bounce, emoji and SVG'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b5_stSizeXs: TDaisyStatus
        Left = 24
        Top = 48
        Width = 8
        Height = 8
        SizeKind = dzXS
        TabOrder = 0
      end
      object b5_stSizeSm: TDaisyStatus
        Left = 64
        Top = 48
        Width = 8
        Height = 8
        SizeKind = dzSM
        TabOrder = 1
      end
      object b5_stSizeMd: TDaisyStatus
        Left = 104
        Top = 48
        Width = 16
        Height = 16
        TabOrder = 2
      end
      object b5_stSizeLg: TDaisyStatus
        Left = 144
        Top = 48
        Width = 24
        Height = 24
        SizeKind = dzLG
        TabOrder = 3
      end
      object b5_stSizeXl: TDaisyStatus
        Left = 184
        Top = 48
        Width = 32
        Height = 32
        SizeKind = dzXL
        TabOrder = 4
      end
      object b5_stNeutral: TDaisyStatus
        Left = 300
        Top = 48
        Width = 16
        Height = 16
        Variant = dvNeutral
        TabOrder = 5
      end
      object b5_stPrimary: TDaisyStatus
        Left = 336
        Top = 48
        Width = 16
        Height = 16
        Variant = dvPrimary
        TabOrder = 6
      end
      object b5_stSecondary: TDaisyStatus
        Left = 372
        Top = 48
        Width = 16
        Height = 16
        Variant = dvSecondary
        TabOrder = 7
      end
      object b5_stAccent: TDaisyStatus
        Left = 408
        Top = 48
        Width = 16
        Height = 16
        Variant = dvAccent
        TabOrder = 8
      end
      object b5_stInfo: TDaisyStatus
        Left = 444
        Top = 48
        Width = 16
        Height = 16
        Variant = dvInfo
        TabOrder = 9
      end
      object b5_stSuccess: TDaisyStatus
        Left = 480
        Top = 48
        Width = 16
        Height = 16
        Variant = dvSuccess
        TabOrder = 10
      end
      object b5_stWarning: TDaisyStatus
        Left = 516
        Top = 48
        Width = 16
        Height = 16
        Variant = dvWarning
        TabOrder = 11
      end
      object b5_stError: TDaisyStatus
        Left = 552
        Top = 48
        Width = 16
        Height = 16
        Variant = dvError
        TabOrder = 12
      end
      object b5_stPing: TDaisyStatus
        Left = 660
        Top = 48
        Width = 16
        Height = 16
        Variant = dvInfo
        TabOrder = 13
        Animation = saPing
      end
      object b5_stBounce: TDaisyStatus
        Left = 700
        Top = 44
        Width = 16
        Height = 16
        Variant = dvPrimary
        TabOrder = 14
        Animation = saBounce
      end
      object b5_stEmoji: TDaisyStatus
        Left = 740
        Top = 44
        Width = 36
        Height = 36
        SizeKind = dzLG
        TabOrder = 15
        Emoji = #55357#56613
      end
      object b5_stSvg: TDaisyStatus
        Left = 780
        Top = 44
        Width = 36
        Height = 36
        Variant = dvSuccess
        SizeKind = dzLG
        TabOrder = 16
        SVG.Strings = (
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
          'fill="none" stroke="currentColor" stroke-width="3">'
          '<path d="M4.5 12.75l6 6 9-13.5"/>'
          '</svg>')
      end
    end
    object tabSVGimage: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 12
      Caption = 'SVG image'
      object b5_svgHeart: TDaisySVGImage
        Left = 24
        Top = 16
        Width = 64
        Height = 64
        Variant = dvError
        TabOrder = 0
        SVG.Strings = (
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
          'fill="none" stroke="currentColor" stroke-width="1.5">'
          
            '<path d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.12' +
            '6-4.312 2.733'
          
            ' -.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7' +
            '.22 9 12 9 12s9-4.78 9-12Z"/>'
          '</svg>')
      end
      object b5_svgCheck: TDaisySVGImage
        Left = 104
        Top = 16
        Width = 64
        Height = 64
        Variant = dvSuccess
        TabOrder = 1
        SVG.Strings = (
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
          'fill="none" stroke="currentColor" stroke-width="2">'
          '<path d="M4.5 12.75l6 6 9-13.5"/>'
          '</svg>')
      end
      object b5_svgSettings: TDaisySVGImage
        Left = 184
        Top = 16
        Width = 64
        Height = 64
        Variant = dvPrimary
        TabOrder = 2
        SVG.Strings = (
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
          'fill="none" stroke="currentColor" stroke-width="2" '
          'stroke-linecap="round" stroke-linejoin="round">'
          '<path d="M6 9l6 6l6 -6"/>'
          '<path d="M9 12a3 3 0 1 0 6 0a3 3 0 0 0 -6 0"/>'
          '</svg>')
      end
      object b5_svgColor: TDaisySVGImage
        Left = 264
        Top = 16
        Width = 64
        Height = 64
        TabOrder = 3
        SVG.Strings = (
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">'
          '<circle cx="12" cy="12" r="10" fill="#FFC107"/>'
          '<circle cx="8.5" cy="10" r="1.5" fill="#333333"/>'
          '<circle cx="15.5" cy="10" r="1.5" fill="#333333"/>'
          
            '<path d="M7 14.5c1.2 2.5 8.8 2.5 10 0" fill="none" stroke="#E651' +
            '00" '
          'stroke-width="1.8" stroke-linecap="round"/>'
          '</svg>')
        Colored = True
      end
      object b5_DaisySVGImage1: TDaisySVGImage
        Left = 344
        Top = 16
        Width = 128
        Height = 105
        TabOrder = 4
        SVG.Strings = (
          
            '<svg viewBox="0 0 1024 1024" class="icon" version="1.1" xmlns="h' +
            'ttp://www.w3.org/2000/svg" fill="#000000"><g id="SVGRepo_bgCarri' +
            'er" stroke-width="0"></g><g id="SVGRepo_tracerCarrier" stroke-li' +
            'necap="round" stroke-linejoin="round"></g><g id="SVGRepo_iconCar' +
            'rier"><path d="M543.74 255c210.2-42.94 322.79 28.73 346.37 214C9' +
            '04.38 652.15 874 930.76 563 930.76q-35.73-0.9-108.27 0C178.08 90' +
            '3 132.15 652.15 146.43 469 170 283.73 282.6 212.06 492.8 255c5.8' +
            '6 1.49 15.78 1.55 20.37 0 14.83 1.54 24.71 1.48 30.57 0z" fill="' +
            '#FFFFFF"></path><path d="M885.45 439.64q2.73 14.16 4.66 29.34C90' +
            '4.38 652.15 874 930.76 563 930.76q-35.73-0.9-108.27 0c-88.34-8.8' +
            '6-153.15-40.47-200-85.36-20.43-72.24-23.51-150.22-18.17-218.74 2' +
            '3.58-185.26 136.17-256.93 346.37-214 5.86 1.49 15.78 1.55 20.37 ' +
            '0 14.78 1.55 24.7 1.49 30.56 0 110.33-22.54 193.77-13.5 251.57 2' +
            '7z" fill="#FFC6C6"></path><path d="M687.43 244.66c118.81 12.08 1' +
            '85.2 87 202.68 224.32C904.38 652.15 874 930.76 563 930.76q-35.73' +
            '-0.9-108.27 0c-58-5.82-105.92-21.46-145.22-44.24 223.8 24.26 333' +
            '.76-44.77 395.87-262.59 32.82-115.12 28.75-256-18-379.27z" fill=' +
            '"#FF9368"></path><path d="M405.59 339.46a135.21 61.95 0 1 0 270.' +
            '42 0 135.21 61.95 0 1 0-270.42 0Z" fill="#FFC6C6"></path><path d' +
            '="M453.84 951.26l-1.15-0.12c-68.87-6.91-128.3-27.68-176.65-61.74' +
            'C233 859 198.34 818 173.14 767.27c-50.37-101.34-53.43-219-47.13-' +
            '299.87l0.1-1c5.83-45.76 17.1-85.6 33.52-118.42 17-33.9 39.88-61.' +
            '34 68.11-81.56 31.69-22.69 70.78-36.75 116.17-41.8 44.05-4.9 95.' +
            '52-1.43 153 10.31l0.93 0.21a31.48 31.48 0 0 0 9.21 0.31l3.82-1.2' +
            '9 4.45 0.47c17.13 1.79 22.49 0.75 23.4 0.52l0.93-0.21c57.46-11.7' +
            '4 108.94-15.21 153-10.31 45.39 5 84.47 19.11 116.17 41.8 28.18 2' +
            '0.21 51.13 47.65 68.09 81.57 16.41 32.81 27.69 72.65 33.52 118.4' +
            '2l0.1 1c9.32 119.51 0.32 283.71-95.45 387.23C755.77 918.74 671 9' +
            '51.24 563 951.24h-0.52c-23.45-0.59-59.62-0.59-107.5 0zM518 909.8' +
            '4c18.15 0 33.27 0.15 45.25 0.45 50.49 0 95.42-7.82 133.56-23.18 ' +
            '34.28-13.8 63.95-34.09 88.19-60.3 47.27-51.1 100.32-154.3 84.72-' +
            '355.73-5.26-41-15.17-76.21-29.45-104.77-13.94-27.88-32.56-50.31-' +
            '55.27-66.58-25.92-18.56-58.51-30.13-96.85-34.4-39.7-4.42-86.76-1' +
            '.17-139.87 9.65-8 1.92-18.5 2.15-33.69 0.73a70 70 0 0 1-26.22-0.' +
            '73c-53.12-10.82-100.18-14.07-139.88-9.65-38.34 4.26-70.93 15.84-' +
            '96.85 34.4-22.76 16.3-41.38 38.7-55.33 66.58-14.29 28.56-24.2 63' +
            '.81-29.45 104.77-3.8 49.11-2.73 96.45 3.17 140.73 6.89 51.73 20.' +
            '3 97.9 39.85 137.23 47.26 95.07 130 149.31 245.83 161.24 23.58-0' +
            '.28 44.41-0.44 62.29-0.44z" fill=""></path><path d="M516.59 388.' +
            '26c-36.82 0-73.57-14.47-109.24-43a22.53 22.53 0 1 1 28.15-35.18c' +
            '55.32 44.27 106.86 44.27 162.18 0a22.53 22.53 0 1 1 28.15 35.18c' +
            '-35.66 28.53-72.42 43-109.24 43z" fill=""></path><path d="M518.2' +
            '8 363.59a22.55 22.55 0 0 1-21.66-28.77c32.47-112.64 71.48-185.13' +
            ' 119.27-221.62a22.53 22.53 0 1 1 27.35 35.8c-39.27 30-74 96.71-1' +
            '03.32 198.29a22.54 22.54 0 0 1-21.64 16.3z" fill=""></path><path' +
            ' d="M412.75 277.52q87.12 0 157.75-78.84-70.63-78.84-157.75-78.84' +
            'T255 198.68q70.62 78.84 157.75 78.84z" fill="#89D66D"></path><pa' +
            'th d="M416.86 298c-63.88 0-122.09-28.82-173-85.66l-12.24-13.67L2' +
            '43.85 185c50.92-56.84 109.12-85.65 173-85.65s122.09 28.82 173 85' +
            '.65l12.24 13.67-12.24 13.67C538.95 269.18 480.74 298 416.86 298z' +
            ' m-129.48-99.32c17.84 17.55 36.49 31.25 55.63 40.81a164.13 164.1' +
            '3 0 0 0 147.69 0c19.14-9.57 37.79-23.26 55.63-40.81-17.84-17.55-' +
            '36.49-31.25-55.63-40.81a164.13 164.13 0 0 0-147.69 0c-19.13 9.56' +
            '-37.79 23.25-55.63 40.81z" fill=""></path><path d="M396.72 182.1' +
            '6h143.35a15.36 15.36 0 0 1 15.36 15.36 15.36 15.36 0 0 1-15.36 1' +
            '5.36H396.72a15.36 15.36 0 0 1-15.36-15.36 15.36 15.36 0 0 1 15.3' +
            '6-15.36z" fill="#015200"></path></g></svg>')
        Colored = True
      end
    end
    object tabTable: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 13
      Caption = 'Table'
      object tabTablePages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 2
        object tabTableExample1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Tables'
          object b5_tbBasic: TDaisyTable
            Left = 24
            Top = 16
            Width = 580
            Height = 178
            TabOrder = 0
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
          end
          object b5_tbActive: TDaisyTable
            Left = 640
            Top = 16
            Width = 580
            Height = 178
            TabOrder = 1
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
                Active = True
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
          end
          object b5_tbBordered: TDaisyTable
            Left = 24
            Top = 208
            Width = 580
            Height = 178
            TabOrder = 2
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
          end
          object b5_tbHover: TDaisyTable
            Left = 640
            Top = 208
            Width = 580
            Height = 178
            TabOrder = 3
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
            HoverRows = True
          end
          object b5_tbZebra: TDaisyTable
            Left = 24
            Top = 400
            Width = 580
            Height = 178
            TabOrder = 4
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
            Zebra = True
          end
          object b5_tbCheckbox: TDaisyTable
            Left = 640
            Top = 400
            Width = 580
            Height = 178
            TabOrder = 5
            Columns = <
              item
                Caption = 'Column 4'
                Kind = ckCheckbox
              end
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  ''
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  ''
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
                Checked = True
              end
              item
                Cells.Strings = (
                  ''
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
          end
        end
        object tabTableExample2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Table features'
          object b5_tbAvatar: TDaisyTable
            Left = 24
            Top = 16
            Width = 580
            Height = 262
            TabOrder = 0
            Columns = <
              item
                Caption = 'Column 4'
                Kind = ckCheckbox
              end
              item
                Caption = 'Name'
                Kind = ckAvatar
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
                Kind = ckBadge
              end
              item
                Caption = 'Column 8'
                Kind = ckButton
              end>
            Rows = <
              item
                Cells.Strings = (
                  ''
                  'Hart Hagerty|United States'
                  'Desktop Support Technician'
                  'Purple'
                  'details')
                Icon.Emoji = #55357#56832
                Variant = dvPrimary
              end
              item
                Cells.Strings = (
                  ''
                  'Brice Swyre|China'
                  'Tax Accountant'
                  'Red'
                  'details')
                Icon.Emoji = #55358#56598
                Variant = dvError
              end
              item
                Cells.Strings = (
                  ''
                  'Marjy Ferencz|Russia'
                  'Office Assistant I'
                  'Crimson'
                  'details')
                Icon.Emoji = #55357#56420
                Variant = dvAccent
              end>
            OnButtonClick = b5_TableButtonClick
          end
          object b5_tbFooter: TDaisyTable
            Left = 640
            Top = 16
            Width = 580
            Height = 222
            TabOrder = 1
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end>
            ShowFooter = True
          end
          object b5_tbPinRows: TDaisyTable
            Left = 24
            Top = 300
            Width = 580
            Height = 220
            TabOrder = 2
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Red')
              end
              item
                Cells.Strings = (
                  'Marjy Ferencz'
                  'Office Assistant I'
                  'Crimson')
              end
              item
                Cells.Strings = (
                  'Yancy Tear'
                  'Community Outreach Specialist'
                  'Indigo')
              end
              item
                Cells.Strings = (
                  'Irma Vasilik'
                  'Editor'
                  'Orange')
              end
              item
                Cells.Strings = (
                  'Meghann Durtnal'
                  'Staff Accountant IV'
                  'Yellow')
              end
              item
                Cells.Strings = (
                  'Sammy Seston'
                  'Accountant I'
                  'Teal')
              end>
            ShowFooter = True
            PinRows = True
            AutoHeight = False
          end
          object b5_tbPinCols: TDaisyTable
            Left = 640
            Top = 300
            Width = 580
            Height = 220
            TabOrder = 3
            Columns = <
              item
                Caption = 'Name'
                Pinned = True
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Company'
              end
              item
                Caption = 'Location'
              end
              item
                Caption = 'Last Login'
              end
              item
                Caption = 'Favorite Color'
                Pinned = True
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Littel, Schaden and Vandervort'
                  'Canada'
                  '12/16/2020'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Zemlak, Daniel and Leannon'
                  'United States'
                  '12/5/2020'
                  'Purple')
              end
              item
                Cells.Strings = (
                  'Brice Swyre'
                  'Tax Accountant'
                  'Carroll Group'
                  'China'
                  '8/15/2020'
                  'Red')
              end
              item
                Cells.Strings = (
                  'Marjy Ferencz'
                  'Office Assistant I'
                  'Rowe-Schoen'
                  'Russia'
                  '3/25/2021'
                  'Crimson')
              end
              item
                Cells.Strings = (
                  'Yancy Tear'
                  'Community Outreach Specialist'
                  'Wyman-Ledner'
                  'Brazil'
                  '5/22/2020'
                  'Indigo')
              end>
            PinRows = True
            AutoHeight = False
          end
        end
        object tabTableExample3: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 2
          Caption = 'Table sizes'
          object b5_tbXs: TDaisyTable
            Left = 24
            Top = 16
            Width = 580
            Height = 71
            SizeKind = dzXS
            TabOrder = 0
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
          object b5_tbSm: TDaisyTable
            Left = 640
            Top = 16
            Width = 580
            Height = 101
            SizeKind = dzSM
            TabOrder = 1
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
          object b5_tbMd: TDaisyTable
            Left = 24
            Top = 140
            Width = 580
            Height = 134
            TabOrder = 2
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
          object b5_tbLg: TDaisyTable
            Left = 640
            Top = 140
            Width = 580
            Height = 173
            SizeKind = dzLG
            TabOrder = 3
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
          object b5_tbXl: TDaisyTable
            Left = 24
            Top = 336
            Width = 580
            Height = 215
            SizeKind = dzXL
            TabOrder = 4
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
          object b5_tbRtl: TDaisyTable
            Left = 640
            Top = 336
            Width = 580
            Height = 134
            BiDiMode = bdRightToLeft
            ParentBiDiMode = False
            TabOrder = 5
            Columns = <
              item
                Caption = 'Name'
              end
              item
                Caption = 'Job'
              end
              item
                Caption = 'Favorite Color'
              end>
            Rows = <
              item
                Cells.Strings = (
                  'Cy Ganderton'
                  'Quality Control Specialist'
                  'Blue')
              end
              item
                Cells.Strings = (
                  'Hart Hagerty'
                  'Desktop Support Technician'
                  'Purple')
              end>
          end
        end
      end
    end
  end
  object demoActions: TActionList
    Left = 1200
    Top = 16
    object b1_actBuyNow: TAction
      Caption = 'Buy Now'
      OnExecute = b1_CardActionClick
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
