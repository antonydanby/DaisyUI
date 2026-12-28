object PaletteDemoForm: TPaletteDemoForm
  Left = 0
  Top = 0
  Caption = 'Demo-Actions-VCL'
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
        'Actions examples - select a component tab; scroll the tab strip ' +
        'if needed.'
      AutoFit = False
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
    object tabButton: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 0
      Caption = 'Button'
      object tabButtonPages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        object tabButtonAura: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Aura'
          object lblAuraKinds: TDaisyLabel
            Left = 16
            Top = 8
            Width = 800
            Height = 28
            SizeKind = dzLG
            TabOrder = 1
            Caption = 'Aura styles'
            AutoFit = False
          end
          object btnAuraDefault: TDaisyButton
            Left = 16
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 2
            TabStop = True
            Caption = 'Default'
            Aura = akDefault
          end
          object btnAuraDual: TDaisyButton
            Left = 186
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 3
            TabStop = True
            Caption = 'Dual'
            Aura = akDual
          end
          object btnAuraRainbow: TDaisyButton
            Left = 356
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 4
            TabStop = True
            Caption = 'Rainbow'
            Aura = akRainbow
          end
          object btnAuraHolo: TDaisyButton
            Left = 526
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 5
            TabStop = True
            Caption = 'Holo'
            Aura = akHolo
          end
          object btnAuraGold: TDaisyButton
            Left = 696
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 6
            TabStop = True
            Caption = 'Gold'
            Aura = akGold
          end
          object btnAuraSilver: TDaisyButton
            Left = 866
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 7
            TabStop = True
            Caption = 'Silver'
            Aura = akSilver
          end
          object btnAuraGlow: TDaisyButton
            Left = 1036
            Top = 40
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 8
            TabStop = True
            Caption = 'Glow'
            Aura = akGlow
          end
          object lblAuraSizes: TDaisyLabel
            Left = 16
            Top = 124
            Width = 800
            Height = 28
            SizeKind = dzLG
            TabOrder = 9
            Caption = 'Aura sizes'
            AutoFit = False
          end
          object btnAuraSizeXS: TDaisyButton
            Left = 16
            Top = 156
            Width = 124
            Height = 60
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 10
            TabStop = True
            Caption = 'XS'
            Aura = akRainbow
            AuraSize = azXS
          end
          object btnAuraSizeSM: TDaisyButton
            Left = 186
            Top = 156
            Width = 126
            Height = 62
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 11
            TabStop = True
            Caption = 'SM'
            Aura = akRainbow
            AuraSize = azSM
          end
          object btnAuraSizeMD: TDaisyButton
            Left = 356
            Top = 156
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 12
            TabStop = True
            Caption = 'MD'
            Aura = akRainbow
          end
          object btnAuraSizeLG: TDaisyButton
            Left = 526
            Top = 156
            Width = 130
            Height = 66
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 13
            TabStop = True
            Caption = 'LG'
            Aura = akRainbow
            AuraSize = azLG
          end
          object btnAuraSizeXL: TDaisyButton
            Left = 696
            Top = 156
            Width = 132
            Height = 68
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 14
            TabStop = True
            Caption = 'XL'
            Aura = akRainbow
            AuraSize = azXL
          end
          object lblAuraCustom: TDaisyLabel
            Left = 16
            Top = 250
            Width = 800
            Height = 28
            SizeKind = dzLG
            TabOrder = 15
            Caption = 'Custom colour, back colour and timing'
            AutoFit = False
          end
          object btnAuraColour: TDaisyButton
            Left = 16
            Top = 282
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 16
            TabStop = True
            Caption = 'Colour'
            Aura = akDefault
            AuraColor = clFuchsia
          end
          object btnAuraBack: TDaisyButton
            Left = 186
            Top = 282
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 17
            TabStop = True
            Caption = 'Back'
            Aura = akDual
            AuraColor = clAqua
            AuraBackColor = clNavy
          end
          object btnAuraStatic: TDaisyButton
            Left = 356
            Top = 282
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 18
            TabStop = True
            Caption = 'Static'
            Aura = akHolo
            AuraAnimated = False
          end
          object btnAuraFast: TDaisyButton
            Left = 526
            Top = 282
            Width = 128
            Height = 64
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 19
            TabStop = True
            Caption = 'Fast'
            Aura = akRainbow
            AuraDuration = 2000
          end
          object lblAuraCards: TDaisyLabel
            Left = 16
            Top = 366
            Width = 800
            Height = 28
            SizeKind = dzLG
            TabOrder = 20
            Caption = 'Cards with an aura'
            AutoFit = False
          end
          object cardAuraDefault: TDaisyCard
            Left = 16
            Top = 400
            Width = 292
            Height = 174
            TabOrder = 21
            Title = 'Default aura'
            Body = 'A card framed by an animated aura.'
            Aura = akDefault
          end
          object cardAuraRainbow: TDaisyCard
            Left = 336
            Top = 400
            Width = 292
            Height = 174
            TabOrder = 22
            Title = 'Rainbow aura'
            Body = 'A card framed by an animated aura.'
            Aura = akRainbow
          end
          object cardAuraHolo: TDaisyCard
            Left = 656
            Top = 400
            Width = 292
            Height = 174
            TabOrder = 23
            Title = 'Holo aura'
            Body = 'A card framed by an animated aura.'
            Aura = akHolo
          end
          object cardAuraGold: TDaisyCard
            Left = 976
            Top = 400
            Width = 292
            Height = 174
            TabOrder = 0
            Title = 'Gold aura'
            Body = 'A card framed by an animated aura.'
            Aura = akGold
          end
        end
        object tabButtonExample1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Sizes'
          object b1_lblSizes: TLabel
            Left = 16
            Top = 8
            Width = 92
            Height = 21
            Caption = 'Button sizes'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b1_btnXS: TDaisyButton
            Left = 16
            Top = 40
            Width = 96
            Height = 24
            Cursor = crHandPoint
            Variant = dvSecondary
            SizeKind = dzXS
            TabOrder = 0
            TabStop = True
            Caption = 'XS'
          end
          object b1_btnSM: TDaisyButton
            Left = 120
            Top = 40
            Width = 96
            Height = 32
            Cursor = crHandPoint
            Variant = dvSecondary
            SizeKind = dzSM
            TabOrder = 1
            TabStop = True
            Caption = 'SM'
          end
          object b1_btnMD: TDaisyButton
            Left = 224
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 2
            TabStop = True
            Caption = 'MD'
          end
          object b1_btnLG: TDaisyButton
            Left = 328
            Top = 40
            Width = 96
            Height = 48
            Cursor = crHandPoint
            Variant = dvSecondary
            SizeKind = dzLG
            TabOrder = 3
            TabStop = True
            Caption = 'LG'
          end
          object b1_btnXL: TDaisyButton
            Left = 432
            Top = 40
            Width = 96
            Height = 56
            Cursor = crHandPoint
            Variant = dvSecondary
            SizeKind = dzXL
            TabOrder = 4
            TabStop = True
            Caption = 'XL'
          end
        end
        object tabButtonExample2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 2
          Caption = 'Styles'
          object b1_lblStyles: TLabel
            Left = 16
            Top = 8
            Width = 99
            Height = 21
            Caption = 'Button styles'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b1_btnOutline: TDaisyButton
            Left = 16
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 0
            TabStop = True
            Style = dsOutline
            Caption = 'Outline'
          end
          object b1_btnDash: TDaisyButton
            Left = 120
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 1
            TabStop = True
            Style = dsDash
            Caption = 'Dash'
          end
          object b1_btnSoft: TDaisyButton
            Left = 224
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 2
            TabStop = True
            Style = dsSoft
            Caption = 'Soft'
          end
          object b1_btnGhost: TDaisyButton
            Left = 328
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 3
            TabStop = True
            Style = dsGhost
            Caption = 'Ghost'
          end
          object b1_btnDisabled: TDaisyButton
            Left = 432
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            Enabled = False
            TabOrder = 4
            TabStop = True
            Caption = 'Disabled'
          end
        end
        object tabButtonExample3: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 3
          Caption = 'Variants'
          object b1_lblVariants: TLabel
            Left = 16
            Top = 8
            Width = 117
            Height = 21
            Caption = 'Button variants'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b1_btnDefault: TDaisyButton
            Left = 16
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            TabOrder = 0
            TabStop = True
            Caption = 'Default'
          end
          object b1_btnNeutral: TDaisyButton
            Left = 120
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 1
            TabStop = True
            Caption = 'Neutral'
          end
          object b1_btnPrimary: TDaisyButton
            Left = 224
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 2
            TabStop = True
            Caption = 'Primary'
          end
          object b1_btnSecondary: TDaisyButton
            Left = 328
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 3
            TabStop = True
            Caption = 'Secondary'
          end
          object b1_btnAccent: TDaisyButton
            Left = 432
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvAccent
            TabOrder = 4
            TabStop = True
            Caption = 'Accent'
          end
          object b1_btnInfo: TDaisyButton
            Left = 536
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvInfo
            TabOrder = 5
            TabStop = True
            Caption = 'Info'
          end
          object b1_btnSuccess: TDaisyButton
            Left = 640
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvSuccess
            TabOrder = 6
            TabStop = True
            Caption = 'Success'
          end
          object b1_btnWarning: TDaisyButton
            Left = 744
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvWarning
            TabOrder = 7
            TabStop = True
            Caption = 'Warning'
          end
          object b1_btnError: TDaisyButton
            Left = 848
            Top = 40
            Width = 96
            Height = 40
            Cursor = crHandPoint
            Variant = dvError
            TabOrder = 8
            TabStop = True
            Caption = 'Error'
          end
        end
        object tabButtonCaptions: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 4
          Caption = 'Wrapping and alignment'
          object lblCaptionAlignment: TDaisyLabel
            Left = 24
            Top = 16
            Width = 1100
            Height = 30
            SizeKind = dzLG
            TabOrder = 0
            Caption = 'CaptionAlignment: left / centre / right (mirrored in RTL)'
            AutoFit = False
          end
          object btnCaptionAlign0: TDaisyButton
            Left = 24
            Top = 58
            Width = 300
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 1
            TabStop = True
            Caption = 'Left aligned'
            CaptionAlignment = caLeftAligned
          end
          object btnCaptionWrap0: TDaisyButton
            Left = 24
            Top = 148
            Width = 300
            Height = 100
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 2
            TabStop = True
            Style = dsSoft
            Caption = 'Review and approve the selected customer order before continuing'
            WordWrap = True
            CaptionAlignment = caLeftAligned
          end
          object btnCaptionAlign1: TDaisyButton
            Left = 364
            Top = 58
            Width = 300
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 3
            TabStop = True
            Caption = 'Centre aligned'
          end
          object btnCaptionWrap1: TDaisyButton
            Left = 364
            Top = 148
            Width = 300
            Height = 100
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 4
            TabStop = True
            Style = dsSoft
            Caption = 'Review and approve the selected customer order before continuing'
            WordWrap = True
          end
          object btnCaptionAlign2: TDaisyButton
            Left = 704
            Top = 58
            Width = 300
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 5
            TabStop = True
            Caption = 'Right aligned'
            CaptionAlignment = caRightAligned
          end
          object btnCaptionWrap2: TDaisyButton
            Left = 704
            Top = 148
            Width = 300
            Height = 100
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 6
            TabStop = True
            Style = dsSoft
            Caption = 'Review and approve the selected customer order before continuing'
            WordWrap = True
            CaptionAlignment = caRightAligned
          end
          object lblCaptionWrapping: TDaisyLabel
            Left = 24
            Top = 108
            Width = 1100
            Height = 30
            TabOrder = 7
            Caption = 
              'WordWrap = True; width controls the lines, height is designer-ed' +
              'itable'
            AutoFit = False
          end
          object btnCaptionSVG: TDaisyButton
            Left = 24
            Top = 276
            Width = 236
            Height = 100
            Cursor = crHandPoint
            Variant = dvSecondary
            TabOrder = 8
            TabStop = True
            Caption = 'An SVG icon beside a wrapped caption'
            WordWrap = True
            SVG.Strings = (
              
                '<svg viewBox="0 0 24 24"><path d="M10 3h4v7h7v4h-7v7h-4v-7H3v-4h' +
                '7z"/></svg>')
          end
          object btnCaptionBadge: TDaisyBadgeButton
            Left = 284
            Top = 276
            Width = 236
            Height = 100
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 9
            TabStop = True
            Caption = 'Unread messages for the whole team'
            WordWrap = True
            BadgeText = '12'
          end
          object btnCaptionDropdown: TDaisyDropdownMenu
            Left = 544
            Top = 276
            Width = 236
            Height = 100
            Cursor = crHandPoint
            Variant = dvAccent
            TabOrder = 10
            TabStop = True
            Caption = 'Select an action for the selected customer order'
            WordWrap = True
            Items = <
              item
                Caption = 'Review order'
              end
              item
                Caption = 'Approve order'
              end>
          end
          object btnCaptionLoading: TDaisyLoadingButton
            Left = 804
            Top = 276
            Width = 236
            Height = 100
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 11
            TabStop = True
            Caption = 'Preparing your selected documents'
            WordWrap = True
            Loading = True
          end
          object lblCaptionOptions: TDaisyLabel
            Left = 24
            Top = 406
            Width = 1100
            Height = 30
            TabOrder = 12
            Caption = 
              'Option captions also wrap: set AutoFit = False and choose the bo' +
              'unds'
            AutoFit = False
          end
          object chkCaptionWrap: TDaisyCheckBox
            Left = 24
            Top = 454
            Width = 236
            Height = 90
            Cursor = crHandPoint
            TabOrder = 13
            TabStop = True
            WordWrap = True
            Caption = 'I agree to the sample terms and conditions'
            AutoFit = False
          end
          object radCaptionWrap: TDaisyRadio
            Left = 284
            Top = 454
            Width = 236
            Height = 90
            Cursor = crHandPoint
            TabOrder = 14
            TabStop = True
            WordWrap = True
            Caption = 'Use the recommended configuration for this project'
            AutoFit = False
          end
          object tglCaptionWrap: TDaisyToggle
            Left = 544
            Top = 454
            Width = 236
            Height = 90
            Cursor = crHandPoint
            TabOrder = 15
            TabStop = True
            Caption = 'Notify the team when this operation completes'
            WordWrap = True
            AutoFit = False
          end
          object themeCaptionWrap: TDaisyThemeController
            Left = 804
            Top = 454
            Width = 236
            Height = 90
            Cursor = crHandPoint
            TabOrder = 16
            TabStop = True
            CheckedTheme = dtDark
            UncheckedTheme = dtLight
            Caption = 'Switch between the Light and Dark themes'
            WordWrap = True
            AutoFit = False
          end
        end
      end
    end
    object tabSquarebutton: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 1
      Caption = 'Square button'
      object b2_lblSquare: TLabel
        Left = 24
        Top = 16
        Width = 116
        Height = 21
        Caption = 'Square buttons'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_btnSquareXS: TDaisySquareButton
        Left = 24
        Top = 56
        Width = 24
        Height = 24
        Cursor = crHandPoint
        Variant = dvError
        SizeKind = dzXS
        TabOrder = 0
        TabStop = True
        Caption = #10084
      end
      object b2_btnSquareSM: TDaisySquareButton
        Left = 72
        Top = 56
        Width = 32
        Height = 32
        Cursor = crHandPoint
        Variant = dvNeutral
        SizeKind = dzSM
        TabOrder = 1
        TabStop = True
        Style = dsOutline
        Caption = #55357#56589
      end
      object b2_btnSquareMD: TDaisySquareButton
        Left = 128
        Top = 56
        Width = 40
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 2
        TabStop = True
        Caption = #55357#56596
      end
      object b2_btnSquareLG: TDaisySquareButton
        Left = 192
        Top = 56
        Width = 48
        Height = 48
        Cursor = crHandPoint
        Variant = dvSecondary
        SizeKind = dzLG
        TabOrder = 3
        TabStop = True
        Style = dsSoft
        Caption = #55357#56960
      end
      object b2_btnSquareXL: TDaisySquareButton
        Left = 264
        Top = 56
        Width = 56
        Height = 56
        Cursor = crHandPoint
        Variant = dvAccent
        SizeKind = dzXL
        TabOrder = 4
        TabStop = True
        Style = dsDash
        Caption = #9881
      end
      object b2_btnSquareGhost: TDaisySquareButton
        Left = 344
        Top = 56
        Width = 40
        Height = 40
        Cursor = crHandPoint
        TabOrder = 5
        TabStop = True
        Style = dsGhost
        Caption = #55357#56397
      end
    end
    object tabCirclebutton: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 2
      Caption = 'Circle button'
      object b2_lblCircle: TLabel
        Left = 24
        Top = 16
        Width = 106
        Height = 21
        Caption = 'Circle buttons'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_btnCircleXS: TDaisyCircleButton
        Left = 24
        Top = 56
        Width = 24
        Height = 24
        Cursor = crHandPoint
        Variant = dvWarning
        SizeKind = dzXS
        TabOrder = 0
        TabStop = True
        Caption = #11088
      end
      object b2_btnCircleSM: TDaisyCircleButton
        Left = 72
        Top = 56
        Width = 32
        Height = 32
        Cursor = crHandPoint
        Variant = dvNeutral
        SizeKind = dzSM
        TabOrder = 1
        TabStop = True
        Style = dsOutline
        Caption = #55357#56832
      end
      object b2_btnCircleMD: TDaisyCircleButton
        Left = 128
        Top = 56
        Width = 40
        Height = 40
        Cursor = crHandPoint
        Variant = dvError
        TabOrder = 2
        TabStop = True
        Style = dsSoft
        Caption = #55357#56613
      end
      object b2_btnCircleLG: TDaisyCircleButton
        Left = 192
        Top = 56
        Width = 48
        Height = 48
        Cursor = crHandPoint
        Variant = dvSuccess
        SizeKind = dzLG
        TabOrder = 3
        TabStop = True
        Caption = #10003
      end
      object b2_btnCircleXL: TDaisyCircleButton
        Left = 264
        Top = 56
        Width = 56
        Height = 56
        Cursor = crHandPoint
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 4
        TabStop = True
        Caption = #55357#56960
      end
      object b2_btnCircleGhost: TDaisyCircleButton
        Left = 344
        Top = 56
        Width = 40
        Height = 40
        Cursor = crHandPoint
        Variant = dvError
        TabOrder = 5
        TabStop = True
        Style = dsGhost
        Caption = #10084
      end
    end
    object tabBadgebutton: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 3
      Caption = 'Badge button'
      object b3_lblButton: TLabel
        Left = 24
        Top = 8
        Width = 136
        Height = 21
        Caption = 'Badge in a button'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b3_btnInbox: TDaisyBadgeButton
        Left = 24
        Top = 40
        Width = 136
        Height = 40
        Cursor = crHandPoint
        TabOrder = 0
        TabStop = True
        Action = b3_actInbox
        Caption = 'Inbox'
        BadgeText = '+99'
      end
      object b3_btnInboxSecondary: TDaisyBadgeButton
        Left = 176
        Top = 40
        Width = 136
        Height = 40
        Cursor = crHandPoint
        TabOrder = 1
        TabStop = True
        OnClick = b3_BadgeButtonClick
        Caption = 'Inbox'
        BadgeText = '+99'
        BadgeVariant = dvSecondary
      end
      object b3_btnNotify: TDaisyBadgeButton
        Left = 328
        Top = 40
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 2
        TabStop = True
        Action = b3_actNotify
        Caption = 'Inbox'
        BadgeText = '12'
        BadgeVariant = dvAccent
      end
      object b3_btnBadgeIcon: TDaisyBadgeButton
        Left = 544
        Top = 40
        Width = 160
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 3
        TabStop = True
        OnClick = b3_BadgeButtonClick
        Caption = 'Messages'
        BadgeText = 'New'
        BadgeVariant = dvSuccess
        BadgeIcon = diSuccess
      end
      object b3_btnBadgeSmall: TDaisyBadgeButton
        Left = 720
        Top = 40
        Width = 136
        Height = 32
        Cursor = crHandPoint
        SizeKind = dzSM
        TabOrder = 4
        TabStop = True
        OnClick = b3_BadgeButtonClick
        Style = dsOutline
        Caption = 'Alerts'
        BadgeText = '3'
        BadgeVariant = dvError
        BadgeStyle = dsSoft
        BadgeSize = dzXS
      end
    end
    object tabDropdownmenu: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 4
      Caption = 'Dropdown menu'
      object b2_lblDropdown: TLabel
        Left = 16
        Top = 8
        Width = 81
        Height = 21
        Caption = 'Dropdown'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblDropResult: TLabel
        Left = 16
        Top = 300
        Width = 77
        Height = 15
        Caption = 'Selected: none'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_ddMenu: TDaisyDropdownMenu
        Left = 16
        Top = 48
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 0
        TabStop = True
        Caption = 'File'
        Items = <
          item
            Caption = 'New'
            Description = 'Ctrl+N'
          end
          item
            Caption = 'Open...'
            Description = 'Ctrl+O'
          end
          item
            Caption = '-'
          end
          item
            Caption = 'Save'
            Description = 'Ctrl+S'
          end
          item
            Caption = 'Save as...'
            Enabled = False
          end
          item
            Caption = '-'
          end
          item
            Caption = 'Exit'
          end>
        OnItemClick = b2_DropdownItemClick
      end
      object b2_ddEnd: TDaisyDropdownMenu
        Left = 160
        Top = 48
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Variant = dvSecondary
        TabOrder = 1
        TabStop = True
        Style = dsOutline
        Caption = 'Bottom end'
        Items = <
          item
            Caption = 'Profile'
          end
          item
            Caption = 'Settings'
          end
          item
            Caption = 'Logout'
          end>
        Placement = dpBottomEnd
        OnItemClick = b2_DropdownItemClick
      end
      object b2_ddTop: TDaisyDropdownMenu
        Left = 324
        Top = 120
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Variant = dvAccent
        TabOrder = 2
        TabStop = True
        Style = dsSoft
        Caption = 'Top'
        Items = <
          item
            Caption = 'Alpha'
          end
          item
            Caption = 'Beta'
          end
          item
            Caption = 'Gamma'
          end>
        Placement = dpTopStart
        OnItemClick = b2_DropdownItemClick
      end
      object b2_ddSide: TDaisyDropdownMenu
        Left = 468
        Top = 48
        Width = 90
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 3
        TabStop = True
        Caption = 'Right'
        Items = <
          item
            Caption = 'One'
          end
          item
            Caption = 'Two'
          end>
        Placement = dpRight
        OnItemClick = b2_DropdownItemClick
      end
    end
    object tabFloatingactionbutton: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 5
      Caption = 'Floating action button'
      object b2_lblFab: TLabel
        Left = 16
        Top = 8
        Width = 178
        Height = 21
        Caption = 'Floating action buttons'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblFabResult: TLabel
        Left = 16
        Top = 340
        Width = 89
        Height = 15
        Caption = 'FAB action: none'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblArc: TLabel
        Left = 940
        Top = 8
        Width = 120
        Height = 21
        Caption = 'FAB flower (arc)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_fabDown: TDaisyFloatingActionButton
        Left = 188
        Top = 48
        Width = 48
        Height = 48
        Variant = dvPrimary
        TabOrder = 0
        TabStop = True
        Caption = '+'
        Items = <
          item
            Caption = #55357#56589
            Description = 'Search'
          end
          item
            Caption = #55357#56596
            Description = 'Notify'
          end
          item
            Caption = #9881
            Description = 'Settings'
          end>
        Direction = fdDown
        OnItemClick = b2_FabItemClick
      end
      object b2_fabRight: TDaisyFloatingActionButton
        Left = 16
        Top = 48
        Width = 56
        Height = 56
        Variant = dvSecondary
        SizeKind = dzLG
        TabOrder = 1
        TabStop = True
        Caption = '+'
        Items = <
          item
            Caption = #10084
          end
          item
            Caption = #11088
          end
          item
            Caption = #55357#56832
          end>
        Direction = fdRight
        OnItemClick = b2_FabItemClick
      end
      object b2_fabLeft: TDaisyFloatingActionButton
        Left = 560
        Top = 48
        Width = 56
        Height = 56
        Variant = dvAccent
        SizeKind = dzLG
        TabOrder = 2
        TabStop = True
        Caption = '+'
        Items = <
          item
            Caption = #55357#56960
          end
          item
            Caption = #55357#56613
          end
          item
            Caption = #55357#56397
          end>
        Direction = fdLeft
        OnItemClick = b2_FabItemClick
      end
      object b2_fabUp: TDaisyFloatingActionButton
        Left = 760
        Top = 300
        Width = 56
        Height = 56
        Variant = dvSuccess
        SizeKind = dzLG
        TabOrder = 3
        TabStop = True
        Caption = #55357#56960
        Items = <
          item
            Caption = #10003
            Description = 'Done'
          end
          item
            Caption = #55357#56596
            Description = 'Remind me'
          end
          item
            Caption = #10084
            Description = 'Favourite'
          end>
        OnItemClick = b2_FabItemClick
      end
      object b2_fabArc: TDaisyFloatingActionButton
        Left = 980
        Top = 300
        Width = 56
        Height = 56
        Variant = dvAccent
        SizeKind = dzLG
        TabOrder = 4
        TabStop = True
        Caption = '+'
        Items = <
          item
            Caption = #55357#56589
            Description = 'Search'
          end
          item
            Caption = #55357#56596
            Description = 'Notify'
          end
          item
            Caption = #10084
            Description = 'Like'
          end
          item
            Caption = #9881
            Description = 'Settings'
          end>
        Direction = fdArc
        OnItemClick = b2_FabItemClick
      end
    end
    object tabLoading: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 6
      Caption = 'Loading'
      object b2_lblLoading: TLabel
        Left = 16
        Top = 8
        Width = 125
        Height = 21
        Caption = 'Loading buttons'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblAnimation: TLabel
        Left = 16
        Top = 168
        Width = 144
        Height = 21
        Caption = 'Animation buttons'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblAnimStatus: TLabel
        Left = 16
        Top = 252
        Width = 81
        Height = 15
        Caption = 'Animation: idle'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblLoadingCtl: TLabel
        Left = 16
        Top = 288
        Width = 142
        Height = 21
        Caption = 'Loading indicators'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblLoadKinds: TLabel
        Left = 16
        Top = 376
        Width = 29
        Height = 15
        Caption = 'Kinds'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblLoadSizes: TLabel
        Left = 400
        Top = 376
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
      object b2_lblLoadVariants: TLabel
        Left = 700
        Top = 376
        Width = 41
        Height = 15
        Caption = 'Variants'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_btnLoadSpinner: TDaisyLoadingButton
        Left = 16
        Top = 48
        Width = 128
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 0
        TabStop = True
        Caption = 'Spinner'
        Loading = True
      end
      object b2_btnLoadRing: TDaisyLoadingButton
        Left = 156
        Top = 48
        Width = 128
        Height = 40
        Cursor = crHandPoint
        Variant = dvSecondary
        TabOrder = 1
        TabStop = True
        Caption = 'Ring'
        Loading = True
        LoadingKind = dlRing
      end
      object b2_btnLoadDots: TDaisyLoadingButton
        Left = 296
        Top = 48
        Width = 128
        Height = 40
        Cursor = crHandPoint
        Variant = dvAccent
        TabOrder = 2
        TabStop = True
        Caption = 'Dots'
        Loading = True
        LoadingKind = dlDots
      end
      object b2_btnLoadBars: TDaisyLoadingButton
        Left = 436
        Top = 48
        Width = 128
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 3
        TabStop = True
        Caption = 'Bars'
        Loading = True
        LoadingKind = dlBars
      end
      object b2_btnLoadBall: TDaisyLoadingButton
        Left = 576
        Top = 48
        Width = 128
        Height = 40
        Cursor = crHandPoint
        Variant = dvInfo
        TabOrder = 4
        TabStop = True
        Caption = 'Ball'
        Loading = True
        LoadingKind = dlBall
      end
      object b2_btnLoadRight: TDaisyLoadingButton
        Left = 16
        Top = 104
        Width = 160
        Height = 40
        Cursor = crHandPoint
        Variant = dvSuccess
        TabOrder = 5
        TabStop = True
        Style = dsOutline
        Caption = 'Indicator right'
        Loading = True
        IndicatorPosition = ipRight
      end
      object b2_btnLoadReplace: TDaisyLoadingButton
        Left = 188
        Top = 104
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Variant = dvWarning
        TabOrder = 6
        TabStop = True
        Caption = 'Replace'
        Loading = True
        IndicatorPosition = ipReplace
      end
      object b2_btnLoadCaption: TDaisyLoadingButton
        Left = 324
        Top = 104
        Width = 160
        Height = 40
        Cursor = crHandPoint
        Variant = dvError
        TabOrder = 7
        TabStop = True
        Style = dsSoft
        Caption = 'Save'
        Loading = True
        LoadingCaption = 'Saving...'
      end
      object b2_btnToggleLoading: TDaisyButton
        Left = 496
        Top = 104
        Width = 208
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 8
        TabStop = True
        Action = b2_actToggleLoading
        Caption = 'Toggle loading on all'
      end
      object b2_btnAnimDots: TDaisyAnimationButton
        Left = 16
        Top = 200
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 9
        TabStop = True
        Caption = 'Run (dots)'
        LoadingKind = dlDots
        OnAnimationFinished = b2_AnimationFinished
      end
      object b2_btnAnimBars: TDaisyAnimationButton
        Left = 172
        Top = 200
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Variant = dvSecondary
        TabOrder = 10
        TabStop = True
        Caption = 'Run (bars)'
        LoadingKind = dlBars
        Duration = 3000
        OnAnimationFinished = b2_AnimationFinished
      end
      object b2_btnAnimBall: TDaisyAnimationButton
        Left = 328
        Top = 200
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Variant = dvAccent
        TabOrder = 11
        TabStop = True
        Style = dsOutline
        Caption = 'Run (ball)'
        LoadingKind = dlBall
        Duration = 1500
        OnAnimationFinished = b2_AnimationFinished
      end
      object b2_ldSpinner: TDaisyLoading
        Left = 16
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 12
      end
      object b2_ldRing: TDaisyLoading
        Left = 72
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 13
        Kind = dlRing
      end
      object b2_ldDots: TDaisyLoading
        Left = 128
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 14
        Kind = dlDots
      end
      object b2_ldBars: TDaisyLoading
        Left = 184
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 15
        Kind = dlBars
      end
      object b2_ldBall: TDaisyLoading
        Left = 240
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 16
        Kind = dlBall
      end
      object b2_ldInfinity: TDaisyLoading
        Left = 296
        Top = 324
        Width = 40
        Height = 40
        Variant = dvPrimary
        SizeKind = dzXL
        TabOrder = 17
        Kind = dlInfinity
      end
      object b2_ldXs: TDaisyLoading
        Left = 400
        Top = 336
        Width = 16
        Height = 16
        Variant = dvAccent
        SizeKind = dzXS
        TabOrder = 18
      end
      object b2_ldSm: TDaisyLoading
        Left = 456
        Top = 334
        Width = 20
        Height = 20
        Variant = dvAccent
        SizeKind = dzSM
        TabOrder = 19
      end
      object b2_ldMd: TDaisyLoading
        Left = 512
        Top = 332
        Width = 24
        Height = 24
        Variant = dvAccent
        TabOrder = 20
      end
      object b2_ldLg: TDaisyLoading
        Left = 568
        Top = 328
        Width = 32
        Height = 32
        Variant = dvAccent
        SizeKind = dzLG
        TabOrder = 21
      end
      object b2_ldXl: TDaisyLoading
        Left = 624
        Top = 324
        Width = 40
        Height = 40
        Variant = dvAccent
        SizeKind = dzXL
        TabOrder = 22
      end
      object b2_ldNeutral: TDaisyLoading
        Left = 700
        Top = 328
        Width = 32
        Height = 32
        Variant = dvNeutral
        SizeKind = dzLG
        TabOrder = 23
        Kind = dlBars
      end
      object b2_ldPrimary: TDaisyLoading
        Left = 736
        Top = 328
        Width = 32
        Height = 32
        Variant = dvPrimary
        SizeKind = dzLG
        TabOrder = 24
        Kind = dlBars
      end
      object b2_ldSecondary: TDaisyLoading
        Left = 772
        Top = 328
        Width = 32
        Height = 32
        Variant = dvSecondary
        SizeKind = dzLG
        TabOrder = 25
        Kind = dlBars
      end
      object b2_ldAccent: TDaisyLoading
        Left = 808
        Top = 328
        Width = 32
        Height = 32
        Variant = dvAccent
        SizeKind = dzLG
        TabOrder = 26
        Kind = dlBars
      end
      object b2_ldInfo: TDaisyLoading
        Left = 844
        Top = 328
        Width = 32
        Height = 32
        Variant = dvInfo
        SizeKind = dzLG
        TabOrder = 27
        Kind = dlBars
      end
      object b2_ldSuccess: TDaisyLoading
        Left = 880
        Top = 328
        Width = 32
        Height = 32
        Variant = dvSuccess
        SizeKind = dzLG
        TabOrder = 28
        Kind = dlBars
      end
      object b2_ldWarning: TDaisyLoading
        Left = 916
        Top = 328
        Width = 32
        Height = 32
        Variant = dvWarning
        SizeKind = dzLG
        TabOrder = 29
        Kind = dlBars
      end
      object b2_ldError: TDaisyLoading
        Left = 952
        Top = 328
        Width = 32
        Height = 32
        Variant = dvError
        SizeKind = dzLG
        TabOrder = 30
        Kind = dlBars
      end
      object load_XXL_01: TDaisyLoading
        Left = 23
        Top = 460
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 31
        Kind = dlDots
      end
      object load_XXL_02: TDaisyLoading
        Left = 156
        Top = 460
        Width = 100
        Height = 100
        Variant = dvSecondary
        SizeKind = dzUserDefined
        TabOrder = 32
        Kind = dlBars
      end
      object load_XXL_03: TDaisyLoading
        Left = 296
        Top = 460
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 33
        Kind = dlBall
      end
      object load_XXL_04: TDaisyLoading
        Left = 436
        Top = 460
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 34
        Kind = dlInfinity
      end
    end
    object tabSwap: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 7
      Caption = 'Swap'
      object b1_lblSwap: TLabel
        Left = 16
        Top = 8
        Width = 41
        Height = 21
        Caption = 'Swap'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lblSwapText: TLabel
        Left = 16
        Top = 48
        Width = 85
        Height = 15
        Caption = 'Text, fade (click)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblSwapVolume: TLabel
        Left = 216
        Top = 48
        Width = 95
        Height = 15
        Caption = 'Volume, fade icon'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblSwapRotate: TLabel
        Left = 416
        Top = 48
        Width = 100
        Height = 15
        Caption = 'Sun / moon, rotate'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblSwapFlip: TLabel
        Left = 616
        Top = 48
        Width = 86
        Height = 15
        Caption = 'Sun / moon, flip'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblSwapInd: TLabel
        Left = 816
        Top = 48
        Width = 74
        Height = 15
        Caption = 'Indeterminate'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblSwapResult: TLabel
        Left = 16
        Top = 176
        Width = 126
        Height = 15
        Caption = 'Click a swap to toggle it'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_swText: TDaisySwap
        Left = 16
        Top = 72
        Width = 64
        Height = 32
        Cursor = crHandPoint
        TabOrder = 0
        TabStop = True
        OnText = 'ON'
        OffText = 'OFF'
        OnChange = b1_SwapChange
      end
      object b1_swVolume: TDaisySwap
        Left = 216
        Top = 72
        Width = 48
        Height = 48
        Cursor = crHandPoint
        TabOrder = 1
        TabStop = True
        OnIcon = 
          'M3 9h4l5 -4v14l-5 -4h-4z M15.5 8.5a5 5 0 0 1 0 7 M18.5 5.5a9 9 0' +
          ' 0 1 0 13'
        OffIcon = 'M3 9h4l5 -4v14l-5 -4h-4z M16 9l5 6 M21 9l-5 6'
        OnChange = b1_SwapChange
      end
      object b1_swRotate: TDaisySwap
        Left = 416
        Top = 72
        Width = 32
        Height = 32
        Cursor = crHandPoint
        TabOrder = 2
        TabStop = True
        Effect = seRotate
        OnIcon = 
          'M12 8a4 4 0 1 0 0 8a4 4 0 1 0 0 -8z M12 2v2 M12 20v2 M4.93 4.93l' +
          '1.41 1.41 M17.66 17.66l1.41 1.41 M2 12h2 M20 12h2 M6.34 17.66l-1' +
          '.41 1.41 M19.07 4.93l-1.41 1.41'
        OffIcon = 'M12 3a6 6 0 0 0 9 9a9 9 0 1 1 -9 -9z'
        OnChange = b1_SwapChange
      end
      object b1_swFlip: TDaisySwap
        Left = 616
        Top = 72
        Width = 48
        Height = 48
        Cursor = crHandPoint
        TabOrder = 3
        TabStop = True
        Effect = seFlip
        OnIcon = 
          'M12 8a4 4 0 1 0 0 8a4 4 0 1 0 0 -8z M12 2v2 M12 20v2 M4.93 4.93l' +
          '1.41 1.41 M17.66 17.66l1.41 1.41 M2 12h2 M20 12h2 M6.34 17.66l-1' +
          '.41 1.41 M19.07 4.93l-1.41 1.41'
        OffIcon = 'M12 3a6 6 0 0 0 9 9a9 9 0 1 1 -9 -9z'
        OnChange = b1_SwapChange
      end
      object b1_swInd: TDaisySwap
        Left = 816
        Top = 72
        Width = 64
        Height = 32
        Cursor = crHandPoint
        TabOrder = 4
        TabStop = True
        Indeterminate = True
        OnText = 'ON'
        OffText = 'OFF'
        IndeterminateText = '?'
        OnChange = b1_SwapChange
      end
    end
    object tabThemecontroller: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 8
      Caption = 'Theme controller'
      object b1_themeCtl: TDaisyThemeController
        Left = 24
        Top = 48
        Width = 133
        Height = 30
        Cursor = crHandPoint
        TabOrder = 0
        TabStop = True
        CheckedTheme = dtDark
        UncheckedTheme = dtLight
        Caption = 'Light / Dark'
        OnChange = ThemeControllerChange
      end
      object lblControllerHelp: TDaisyLabel
        Left = 24
        Top = 112
        Width = 1100
        Height = 36
        TabOrder = 1
        Caption = 
          'This controller and the header switch share Light / Dark themes;' +
          ' the selector offers every theme.'
        AutoFit = False
      end
    end
  end
  object demoActions: TActionList
    Left = 1200
    Top = 16
    object b2_actToggleLoading: TAction
      Caption = 'Toggle loading on all'
      OnExecute = b2_btnToggleLoadingClick
    end
    object b3_actInbox: TAction
      Caption = 'Inbox'
      OnExecute = b3_InboxExecute
    end
    object b3_actNotify: TAction
      Caption = 'Notifications'
      OnExecute = b3_NotifyExecute
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
