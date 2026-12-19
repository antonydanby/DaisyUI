object PaletteDemoForm: TPaletteDemoForm
  Left = 0
  Top = 0
  Caption = 'Demo-Layout-VCL'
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
      Width = 300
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
      Left = 360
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
      Left = 620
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
      Left = 900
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
        'Layout examples - select a component tab; scroll the tab strip i' +
        'f needed.'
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
    object tabFormstyler: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 0
      Caption = 'Form styler'
      object lblStylerHelp: TDaisyLabel
        Left = 24
        Top = 16
        Width = 1100
        Height = 36
        TabOrder = 0
        Caption = 
          'The form-owned Styler applies every selected theme and the theme' +
          'd title bar to this whole demo.'
        AutoFit = False
      end
      object stylerPreviewPanel: TDaisyPanel
        Left = 24
        Top = 80
        Width = 600
        Height = 160
        TabOrder = 1
      end
      object lblStylerThemeHelp: TDaisyLabel
        Left = 24
        Top = 264
        Width = 1100
        Height = 36
        TabOrder = 2
        Caption = 
          'Use the Theme selector, Light / Dark switch and Themed title bar' +
          ' checkbox above.'
        AutoFit = False
      end
    end
    object tabIndicator: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 1
      Caption = 'Indicator'
      object b1_lblIndicator: TLabel
        Left = 16
        Top = 8
        Width = 69
        Height = 21
        Caption = 'Indicator'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lblIndicatorPlacement: TLabel
        Left = 16
        Top = 148
        Width = 160
        Height = 15
        Caption = 'Placement: start / center / end'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblIndicatorResult: TLabel
        Left = 16
        Top = 280
        Width = 245
        Height = 15
        Caption = 'Click the Inbox button item to update this text.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_indBadge: TDaisyIndicator
        Left = 16
        Top = 40
        Width = 120
        Height = 88
        TabOrder = 0
        ItemText = '99'
        object b1_pnlBadge: TDaisyPanel
          Left = 0
          Top = 10
          Width = 106
          Height = 78
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indStatus: TDaisyIndicator
        Left = 156
        Top = 40
        Width = 120
        Height = 88
        TabOrder = 1
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvSuccess
        object b1_pnlStatus: TDaisyPanel
          Left = 0
          Top = 4
          Width = 116
          Height = 84
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indButton: TDaisyIndicator
        Left = 296
        Top = 40
        Width = 160
        Height = 88
        TabOrder = 2
        ItemKind = ikButton
        ItemText = 'Inbox'
        ItemVariant = dvPrimary
        OnItemClick = b1_IndicatorItemClick
        object b1_pnlButton: TDaisyPanel
          Left = 0
          Top = 20
          Width = 130
          Height = 68
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indLarge: TDaisyIndicator
        Left = 476
        Top = 40
        Width = 120
        Height = 88
        TabOrder = 3
        ItemText = '12'
        ItemVariant = dvError
        ItemSize = dzLG
        object b1_pnlLarge: TDaisyPanel
          Left = 0
          Top = 14
          Width = 104
          Height = 74
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indNew: TDaisyIndicator
        Left = 616
        Top = 40
        Width = 140
        Height = 88
        TabOrder = 4
        ItemText = 'NEW'
        ItemVariant = dvInfo
        ItemSize = dzSM
        object b1_pnlNew: TDaisyPanel
          Left = 0
          Top = 10
          Width = 124
          Height = 78
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP1: TDaisyIndicator
        Left = 16
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 5
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvPrimary
        HorizontalPlacement = ihStart
        object b1_pnlP1: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP2: TDaisyIndicator
        Left = 136
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 6
        ItemKind = ikStatus
        ItemText = '99'
        HorizontalPlacement = ihCenter
        object b1_pnlP2: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP3: TDaisyIndicator
        Left = 256
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 7
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvAccent
        VerticalPlacement = ivMiddle
        object b1_pnlP3: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP4: TDaisyIndicator
        Left = 376
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 8
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvWarning
        HorizontalPlacement = ihStart
        VerticalPlacement = ivBottom
        object b1_pnlP4: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP5: TDaisyIndicator
        Left = 496
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 9
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvInfo
        HorizontalPlacement = ihCenter
        VerticalPlacement = ivBottom
        object b1_pnlP5: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
      object b1_indP6: TDaisyIndicator
        Left = 616
        Top = 172
        Width = 104
        Height = 72
        TabOrder = 10
        ItemKind = ikStatus
        ItemText = '99'
        ItemVariant = dvError
        VerticalPlacement = ivBottom
        object b1_pnlP6: TDaisyPanel
          Left = 4
          Top = 4
          Width = 96
          Height = 64
          ShadowSize = 0
          TabOrder = 0
          Style = dsOutline
        end
      end
    end
    object tabJoin: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 2
      Caption = 'Join'
      object lblJoinHorizontal: TDaisyLabel
        Left = 24
        Top = 12
        Width = 580
        Height = 32
        TabOrder = 0
        Caption = 'Horizontal buttons - click any action'
        AutoFit = False
      end
      object joinHorizontal: TDaisyJoin
        Left = 24
        Top = 52
        Width = 450
        Height = 44
        TabOrder = 1
        object btnJoinH1: TDaisyButton
          Left = 0
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Previous'
        end
        object btnJoinH2: TDaisyButton
          Left = 109
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 1
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Page 1'
        end
        object btnJoinH3: TDaisyButton
          Left = 218
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 2
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Next'
        end
      end
      object lblJoinVertical: TDaisyLabel
        Left = 690
        Top = 12
        Width = 580
        Height = 32
        TabOrder = 2
        Caption = 'Vertical buttons'
        AutoFit = False
      end
      object joinVertical: TDaisyJoin
        Left = 690
        Top = 52
        Width = 130
        Height = 128
        TabOrder = 3
        Direction = jdVertical
        object btnJoinV1: TDaisyButton
          Left = 0
          Top = 0
          Width = 130
          Height = 40
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Cut'
        end
        object btnJoinV2: TDaisyButton
          Left = 0
          Top = 39
          Width = 130
          Height = 40
          Cursor = crHandPoint
          TabOrder = 1
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Copy'
        end
        object btnJoinV3: TDaisyButton
          Left = 0
          Top = 78
          Width = 130
          Height = 40
          Cursor = crHandPoint
          TabOrder = 2
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Paste'
        end
      end
      object lblJoinResponsive: TDaisyLabel
        Left = 24
        Top = 196
        Width = 580
        Height = 32
        TabOrder = 4
        Caption = 'Responsive: vertical below 360 logical pixels'
        AutoFit = False
      end
      object joinResponsive: TDaisyJoin
        Left = 24
        Top = 240
        Width = 500
        Height = 130
        TabOrder = 5
        Responsive = True
        Breakpoint = 360
        object btnJoinR1: TDaisyButton
          Left = 0
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'One'
        end
        object btnJoinR2: TDaisyButton
          Left = 109
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 1
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Two'
        end
        object btnJoinR3: TDaisyButton
          Left = 218
          Top = 0
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 2
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Three'
        end
      end
      object btnJoinResize: TDaisyButton
        Left = 370
        Top = 196
        Width = 154
        Height = 40
        Cursor = crHandPoint
        TabOrder = 6
        TabStop = True
        OnClick = JoinResizeClick
        Caption = 'Toggle width'
      end
      object lblJoinMixed: TDaisyLabel
        Left = 690
        Top = 196
        Width = 600
        Height = 32
        TabOrder = 7
        Caption = 'Mixed controls, nested indicator and working search'
        AutoFit = False
      end
      object joinMixed: TDaisyJoin
        Left = 690
        Top = 252
        Width = 600
        Height = 56
        TabOrder = 8
        object edtJoinSearch: TDaisyTextInput
          Left = 0
          Top = 0
          Width = 200
          Height = 40
          Cursor = crIBeam
          TabOrder = 0
          TabStop = True
          Text = ''
          Placeholder = 'Search products'
        end
        object selJoinCategory: TDaisySelect
          Left = 199
          Top = 0
          Width = 140
          Height = 40
          Hint = ''
          TabOrder = 1
          TabStop = True
          Items.Strings = (
            'All products'
            'Books'
            'Music')
          SVGItems = <>
          ItemIndex = 0
          Placeholder = 'Pick one'
        end
        object indJoinSearch: TDaisyIndicator
          Left = 338
          Top = 0
          Width = 142
          Height = 56
          TabOrder = 2
          ItemText = 'New'
          ItemSize = dzXS
          object btnJoinSearch: TDaisyButton
            Left = 0
            Top = 0
            Width = 120
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 1
            TabStop = True
            OnClick = JoinSearchClick
            Caption = 'Search'
          end
        end
      end
      object lblJoinRadius: TDaisyLabel
        Left = 24
        Top = 408
        Width = 580
        Height = 32
        TabOrder = 9
        Caption = 'Custom outer radius - inner corners remain square'
        AutoFit = False
      end
      object joinRadius: TDaisyJoin
        Left = 24
        Top = 452
        Width = 450
        Height = 48
        TabOrder = 10
        object btnJoinPill1: TDaisyButton
          Left = 0
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvSecondary
          CornerRadius = 24
          TabOrder = 0
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Start'
        end
        object btnJoinPill2: TDaisyButton
          Left = 119
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvSecondary
          CornerRadius = 24
          TabOrder = 1
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'Middle'
        end
        object btnJoinPill3: TDaisyButton
          Left = 238
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvSecondary
          CornerRadius = 24
          TabOrder = 2
          TabStop = True
          OnClick = JoinActionClick
          Caption = 'End'
        end
      end
      object lblJoinRadio: TDaisyLabel
        Left = 690
        Top = 408
        Width = 600
        Height = 32
        TabOrder = 11
        Caption = 'Radio-style buttons - one selection, keyboard activatable'
        AutoFit = False
      end
      object joinRadio: TDaisyJoin
        Left = 690
        Top = 452
        Width = 420
        Height = 48
        TabOrder = 12
        SingleSelect = True
        SelectedIndex = 0
        OnChange = JoinSelectionChange
        object btnJoinChoice1: TDaisyButton
          Left = 0
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 0
          TabStop = True
          Caption = 'Small'
        end
        object btnJoinChoice2: TDaisyButton
          Left = 119
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 1
          TabStop = True
          Caption = 'Medium'
        end
        object btnJoinChoice3: TDaisyButton
          Left = 238
          Top = 0
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 2
          TabStop = True
          Caption = 'Large'
        end
      end
      object lblJoinResult: TDaisyLabel
        Left = 24
        Top = 584
        Width = 1250
        Height = 32
        TabOrder = 13
        Caption = 
          'Ready. Try the buttons, search, responsive width and single sele' +
          'ction.'
        AutoFit = False
      end
    end
    object tabPanel: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 3
      Caption = 'Panel'
      object b5_pnlPlain: TDaisyPanel
        Left = 24
        Top = 16
        Width = 280
        Height = 120
        TabOrder = 0
        Bordered = False
        object b5_lblPanelTitle: TDaisyLabel
          Left = 16
          Top = 16
          Width = 105
          Height = 25
          SizeKind = dzLG
          TabOrder = 0
          Caption = 'A plain panel'
        end
        object b5_lblPanelText: TDaisyLabel
          Left = 16
          Top = 52
          Width = 248
          Height = 38
          TabOrder = 1
          Caption = 'Panels accept child controls, so they can hold anything.'
          WordWrap = True
          Muted = True
        end
      end
      object b5_pnlPrimary: TDaisyPanel
        Left = 320
        Top = 16
        Width = 280
        Height = 120
        Variant = dvPrimary
        TabOrder = 1
        Bordered = False
        object b5_lblPrimaryTitle: TDaisyLabel
          Left = 16
          Top = 16
          Width = 128
          Height = 25
          SizeKind = dzLG
          TabOrder = 0
          Caption = 'A primary panel'
        end
        object b5_lblPrimaryText: TDaisyLabel
          Left = 16
          Top = 52
          Width = 248
          Height = 19
          TabOrder = 1
          Caption = 'The label picks up the panel colours.'
          WordWrap = True
        end
      end
    end
    object tabStack: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 4
      Caption = 'Stack'
      object b1_lblStack: TLabel
        Left = 16
        Top = 8
        Width = 41
        Height = 21
        Caption = 'Stack'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lblStackHint: TLabel
        Left = 90
        Top = 12
        Width = 225
        Height = 15
        Caption = 'Click a stack to bring the next card forward'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblStackBottom: TLabel
        Left = 16
        Top = 44
        Width = 40
        Height = 15
        Caption = 'Bottom'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblStackTop: TLabel
        Left = 256
        Top = 44
        Width = 20
        Height = 15
        Caption = 'Top'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblStackStart: TLabel
        Left = 496
        Top = 44
        Width = 24
        Height = 15
        Caption = 'Start'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_lblStackEnd: TLabel
        Left = 736
        Top = 44
        Width = 20
        Height = 15
        Caption = 'End'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_stkBottom: TDaisyStack
        Left = 16
        Top = 72
        Width = 200
        Height = 150
        TabOrder = 0
        object b1_stkBottomC: TDaisyCard
          Left = 20
          Top = 43
          Width = 160
          Height = 107
          Variant = dvAccent
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkBottomB: TDaisyCard
          Left = 10
          Top = 21
          Width = 180
          Height = 121
          Variant = dvSecondary
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkBottomA: TDaisyCard
          Left = 0
          Top = 0
          Width = 200
          Height = 134
          Variant = dvPrimary
          TabOrder = 2
          Title = 'One'
          Body = 'The front card'
        end
      end
      object b1_stkTop: TDaisyStack
        Left = 256
        Top = 72
        Width = 200
        Height = 150
        TabOrder = 1
        Direction = sdTop
        object b1_stkTopC: TDaisyCard
          Left = 20
          Top = 0
          Width = 160
          Height = 107
          Variant = dvAccent
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkTopB: TDaisyCard
          Left = 10
          Top = 8
          Width = 180
          Height = 121
          Variant = dvSecondary
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkTopA: TDaisyCard
          Left = 0
          Top = 16
          Width = 200
          Height = 134
          Variant = dvPrimary
          TabOrder = 2
          Title = 'One'
          Body = 'The front card'
        end
      end
      object b1_stkStart: TDaisyStack
        Left = 496
        Top = 72
        Width = 200
        Height = 150
        TabOrder = 2
        Direction = sdStart
        object b1_stkStartC: TDaisyCard
          Left = 0
          Top = 15
          Width = 147
          Height = 120
          Variant = dvAccent
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkStartB: TDaisyCard
          Left = 8
          Top = 8
          Width = 166
          Height = 135
          Variant = dvSecondary
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkStartA: TDaisyCard
          Left = 16
          Top = 0
          Width = 184
          Height = 150
          Variant = dvPrimary
          TabOrder = 2
          Title = 'One'
          Body = 'The front card'
        end
      end
      object b1_stkEnd: TDaisyStack
        Left = 736
        Top = 72
        Width = 200
        Height = 150
        TabOrder = 3
        Direction = sdEnd
        object b1_stkEndC: TDaisyCard
          Left = 53
          Top = 15
          Width = 147
          Height = 120
          Variant = dvAccent
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkEndB: TDaisyCard
          Left = 26
          Top = 8
          Width = 166
          Height = 135
          Variant = dvSecondary
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkEndA: TDaisyCard
          Left = 0
          Top = 0
          Width = 184
          Height = 150
          Variant = dvPrimary
          TabOrder = 2
          Title = 'One'
          Body = 'The front card'
        end
      end
      object b1_stkPlainBottom: TDaisyStack
        Left = 16
        Top = 244
        Width = 200
        Height = 140
        TabOrder = 4
        object b1_stkPlainBottomC: TDaisyCard
          Left = 20
          Top = 41
          Width = 160
          Height = 99
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkPlainBottomB: TDaisyCard
          Left = 10
          Top = 20
          Width = 180
          Height = 112
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkPlainBottomA: TDaisyCard
          Left = 0
          Top = 0
          Width = 200
          Height = 124
          TabOrder = 2
          Title = 'One'
          Body = 'Click to see the next'
        end
      end
      object b1_stkNeutralTop: TDaisyStack
        Left = 256
        Top = 244
        Width = 200
        Height = 140
        TabOrder = 5
        Direction = sdTop
        object b1_stkNeutralTopC: TDaisyCard
          Left = 20
          Top = 0
          Width = 160
          Height = 99
          Variant = dvNeutral
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkNeutralTopB: TDaisyCard
          Left = 10
          Top = 8
          Width = 180
          Height = 112
          Variant = dvNeutral
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkNeutralTopA: TDaisyCard
          Left = 0
          Top = 16
          Width = 200
          Height = 124
          Variant = dvNeutral
          TabOrder = 2
          Title = 'One'
          Body = 'Click to see the next'
        end
      end
      object b1_stkPlainStart: TDaisyStack
        Left = 496
        Top = 244
        Width = 200
        Height = 140
        TabOrder = 6
        Direction = sdStart
        object b1_stkPlainStartC: TDaisyCard
          Left = 0
          Top = 14
          Width = 147
          Height = 112
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkPlainStartB: TDaisyCard
          Left = 8
          Top = 7
          Width = 166
          Height = 126
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkPlainStartA: TDaisyCard
          Left = 16
          Top = 0
          Width = 184
          Height = 140
          TabOrder = 2
          Title = 'One'
          Body = 'Click to see the next'
        end
      end
      object b1_stkNeutralEnd: TDaisyStack
        Left = 736
        Top = 244
        Width = 200
        Height = 140
        TabOrder = 7
        Direction = sdEnd
        object b1_stkNeutralEndC: TDaisyCard
          Left = 53
          Top = 14
          Width = 147
          Height = 112
          Variant = dvNeutral
          TabOrder = 0
          Title = 'Three'
        end
        object b1_stkNeutralEndB: TDaisyCard
          Left = 26
          Top = 7
          Width = 166
          Height = 126
          Variant = dvNeutral
          TabOrder = 1
          Title = 'Two'
        end
        object b1_stkNeutralEndA: TDaisyCard
          Left = 0
          Top = 0
          Width = 184
          Height = 140
          Variant = dvNeutral
          TabOrder = 2
          Title = 'One'
          Body = 'Click to see the next'
        end
      end
    end
    object tabTitlebarpanel: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 5
      Caption = 'Title bar panel'
      object b1_tbpMain: TDaisyTitleBarPanel
        Left = 0
        Top = 0
        Width = 1358
        Height = 30
        AutoAttach = False
        CustomButtons = <>
        object b1_badgeTitle: TDaisyBadge
          Left = 232
          Top = 5
          Width = 76
          Height = 24
          Variant = dvPrimary
          TabOrder = 2
          Caption = 'Basic-01'
        end
        object b1_edtTitleSearch: TDaisyTextInput
          Left = 320
          Top = 3
          Width = 220
          Height = 24
          Cursor = crIBeam
          SizeKind = dzXS
          TabOrder = 0
          TabStop = True
          Text = ''
          Placeholder = 'Search'
        end
        object b1_togTitle: TDaisyToggle
          Left = 560
          Top = 3
          Width = 60
          Height = 22
          Cursor = crHandPoint
          SizeKind = dzXS
          TabOrder = 1
          TabStop = True
          Caption = 'Pin'
        end
      end
      object lblTitleBarHelp: TDaisyLabel
        Left = 24
        Top = 144
        Width = 1100
        Height = 36
        TabOrder = 1
        Caption = 
          'Design-time title bar content preview (automatic native-title at' +
          'tachment is disabled here).'
        AutoFit = False
      end
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
