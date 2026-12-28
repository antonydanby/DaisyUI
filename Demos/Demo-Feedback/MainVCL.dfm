object PaletteDemoForm: TPaletteDemoForm
  Left = 0
  Top = 0
  Caption = 'Demo-Feedback-VCL'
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
        'Feedback examples - select a component tab; scroll the tab strip' +
        ' if needed.'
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
    object tabAlert: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 0
      Caption = 'Alert'
      object b1_lblAlerts: TLabel
        Left = 16
        Top = 8
        Width = 44
        Height = 21
        Caption = 'Alerts'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_alertStatus: TDaisyAlert
        Left = 16
        Top = 40
        Width = 560
        Height = 48
        Variant = dvInfo
        TabOrder = 0
        Caption = 'This is an informational alert.'
      end
      object b1_alertSuccess: TDaisyAlert
        Left = 16
        Top = 100
        Width = 560
        Height = 48
        Variant = dvSuccess
        TabOrder = 1
        Caption = 'Your purchase has been confirmed!'
      end
      object b1_alertWarning: TDaisyAlert
        Left = 16
        Top = 160
        Width = 560
        Height = 48
        Variant = dvWarning
        TabOrder = 2
        Style = dsSoft
        Caption = 'Warning: Invalid email address!'
      end
      object b1_alertError: TDaisyAlert
        Left = 16
        Top = 220
        Width = 560
        Height = 48
        Variant = dvError
        TabOrder = 3
        Style = dsOutline
        Caption = 'Error! Task failed successfully.'
      end
      object b1_alertDefault: TDaisyAlert
        Left = 16
        Top = 280
        Width = 560
        Height = 48
        TabOrder = 4
        Caption = 'New software update available.'
      end
    end
    object tabLoading: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 1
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
        Left = 16
        Top = 436
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 31
      end
      object load_XXL_02: TDaisyLoading
        Left = 188
        Top = 436
        Width = 100
        Height = 100
        Variant = dvInfo
        SizeKind = dzUserDefined
        TabOrder = 32
        Kind = dlBars
      end
      object load_XXL_03: TDaisyLoading
        Left = 360
        Top = 436
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 33
        Kind = dlInfinity
      end
      object load_XXL_04: TDaisyLoading
        Left = 543
        Top = 436
        Width = 100
        Height = 100
        Variant = dvPrimary
        SizeKind = dzUserDefined
        TabOrder = 34
        Kind = dlBall
      end
    end
    object tabProgress: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 2
      Caption = 'Progress'
      object b4_lblProgVariants: TDaisyLabel
        Left = 24
        Top = 8
        Width = 107
        Height = 19
        TabOrder = 0
        Caption = 'Progress variants'
      end
      object b4_prgDefault: TDaisyProgress
        Left = 24
        Top = 40
        Width = 320
        Height = 8
        TabOrder = 1
        Max = 100.000000000000000000
        Value = 40.000000000000000000
      end
      object b4_prgPrimary: TDaisyProgress
        Left = 24
        Top = 64
        Width = 320
        Height = 8
        Variant = dvPrimary
        TabOrder = 2
        Max = 100.000000000000000000
        Value = 50.000000000000000000
      end
      object b4_prgSecondary: TDaisyProgress
        Left = 24
        Top = 88
        Width = 320
        Height = 8
        Variant = dvSecondary
        TabOrder = 3
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_prgAccent: TDaisyProgress
        Left = 24
        Top = 112
        Width = 320
        Height = 8
        Variant = dvAccent
        TabOrder = 4
        Max = 100.000000000000000000
        Value = 70.000000000000000000
      end
      object b4_prgInfo: TDaisyProgress
        Left = 24
        Top = 136
        Width = 320
        Height = 8
        Variant = dvInfo
        TabOrder = 5
        Max = 100.000000000000000000
        Value = 30.000000000000000000
      end
      object b4_prgSuccess: TDaisyProgress
        Left = 24
        Top = 160
        Width = 320
        Height = 8
        Variant = dvSuccess
        TabOrder = 6
        Max = 100.000000000000000000
        Value = 80.000000000000000000
      end
      object b4_prgWarning: TDaisyProgress
        Left = 24
        Top = 184
        Width = 320
        Height = 8
        Variant = dvWarning
        TabOrder = 7
        Max = 100.000000000000000000
        Value = 90.000000000000000000
      end
      object b4_prgError: TDaisyProgress
        Left = 24
        Top = 208
        Width = 320
        Height = 8
        Variant = dvError
        TabOrder = 8
        Max = 100.000000000000000000
        Value = 20.000000000000000000
      end
      object b4_lblProgSizes: TDaisyLabel
        Left = 400
        Top = 8
        Width = 87
        Height = 19
        TabOrder = 9
        Caption = 'Progress sizes'
      end
      object b4_prgXS: TDaisyProgress
        Left = 400
        Top = 40
        Width = 300
        Height = 2
        Variant = dvPrimary
        SizeKind = dzXS
        TabOrder = 10
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_prgSM: TDaisyProgress
        Left = 400
        Top = 64
        Width = 300
        Height = 4
        Variant = dvPrimary
        SizeKind = dzSM
        TabOrder = 11
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_prgMD: TDaisyProgress
        Left = 400
        Top = 88
        Width = 300
        Height = 8
        Variant = dvPrimary
        TabOrder = 12
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_prgLG: TDaisyProgress
        Left = 400
        Top = 112
        Width = 300
        Height = 12
        Variant = dvPrimary
        SizeKind = dzLG
        TabOrder = 13
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_prgXL: TDaisyProgress
        Left = 400
        Top = 136
        Width = 300
        Height = 16
        Variant = dvPrimary
        SizeKind = dzXL
        ParentShowHint = False
        ShowHint = False
        TabOrder = 14
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_lblProgLive: TDaisyLabel
        Left = 24
        Top = 244
        Width = 193
        Height = 19
        TabOrder = 15
        Caption = 'Indeterminate and value driven'
      end
      object b4_prgIndeterminate: TDaisyProgress
        Left = 24
        Top = 280
        Width = 320
        Height = 8
        Variant = dvAccent
        TabOrder = 16
        Max = 100.000000000000000000
        Indeterminate = True
      end
      object b4_prgLive: TDaisyProgress
        Left = 24
        Top = 312
        Width = 320
        Height = 12
        Variant = dvSuccess
        SizeKind = dzLG
        TabOrder = 17
        Max = 100.000000000000000000
        Value = 25.000000000000000000
      end
      object b4_btnProgAdd: TDaisyButton
        Left = 24
        Top = 344
        Width = 100
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 18
        TabStop = True
        Action = b4_actProgAdd
        Caption = 'Button'
      end
      object b4_btnProgReset: TDaisyButton
        Left = 136
        Top = 344
        Width = 100
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 19
        TabStop = True
        Action = b4_actProgReset
        Caption = 'Button'
      end
    end
    object tabRadialprogress: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 3
      Caption = 'Radial progress'
      object b4_lblRadial: TDaisyLabel
        Left = 24
        Top = 16
        Width = 95
        Height = 19
        TabOrder = 0
        Caption = 'Radial progress'
      end
      object b4_radDefault: TDaisyRadialProgress
        Left = 24
        Top = 48
        Width = 80
        Height = 80
        TabOrder = 1
        Max = 100.000000000000000000
        Value = 70.000000000000000000
      end
      object b4_radPrimary: TDaisyRadialProgress
        Left = 124
        Top = 48
        Width = 80
        Height = 80
        Variant = dvPrimary
        TabOrder = 2
        Max = 100.000000000000000000
        Value = 50.000000000000000000
      end
      object b4_radSecondary: TDaisyRadialProgress
        Left = 224
        Top = 48
        Width = 80
        Height = 80
        Variant = dvSecondary
        TabOrder = 3
        Max = 100.000000000000000000
        Value = 85.000000000000000000
      end
      object b4_radAccent: TDaisyRadialProgress
        Left = 324
        Top = 48
        Width = 80
        Height = 80
        Variant = dvAccent
        TabOrder = 4
        Max = 100.000000000000000000
        Value = 25.000000000000000000
      end
      object b4_radInfo: TDaisyRadialProgress
        Left = 24
        Top = 148
        Width = 80
        Height = 80
        Variant = dvInfo
        TabOrder = 5
        Max = 100.000000000000000000
        Value = 60.000000000000000000
      end
      object b4_radSuccess: TDaisyRadialProgress
        Left = 124
        Top = 148
        Width = 80
        Height = 80
        Variant = dvSuccess
        TabOrder = 6
        Max = 100.000000000000000000
        Value = 100.000000000000000000
      end
      object b4_radWarning: TDaisyRadialProgress
        Left = 224
        Top = 148
        Width = 80
        Height = 80
        Variant = dvWarning
        TabOrder = 7
        Max = 100.000000000000000000
        Value = 40.000000000000000000
      end
      object b4_radError: TDaisyRadialProgress
        Left = 324
        Top = 148
        Width = 80
        Height = 80
        Variant = dvError
        TabOrder = 8
        Max = 100.000000000000000000
        Value = 15.000000000000000000
      end
      object b4_lblRadialCustom: TDaisyLabel
        Left = 24
        Top = 252
        Width = 150
        Height = 19
        TabOrder = 9
        Caption = 'Filled, thickness and text'
      end
      object b4_radFilled: TDaisyRadialProgress
        Left = 24
        Top = 288
        Width = 80
        Height = 80
        Variant = dvPrimary
        TabOrder = 10
        Max = 100.000000000000000000
        Value = 65.000000000000000000
        Filled = True
      end
      object b4_radThick: TDaisyRadialProgress
        Left = 124
        Top = 288
        Width = 80
        Height = 80
        Variant = dvSuccess
        TabOrder = 11
        Max = 100.000000000000000000
        Value = 75.000000000000000000
        Thickness = 3
      end
      object b4_radText: TDaisyRadialProgress
        Left = 224
        Top = 288
        Width = 100
        Height = 100
        Variant = dvAccent
        TabOrder = 12
        Max = 100.000000000000000000
        Value = 75.000000000000000000
        Thickness = 12
        DisplayText = '3 of 4'
      end
      object b4_radLive: TDaisyRadialProgress
        Left = 344
        Top = 288
        Width = 160
        Height = 160
        Variant = dvSuccess
        SizeKind = dzUserDefined
        TabOrder = 13
        Max = 100.000000000000000000
        Value = 25.000000000000000000
        Thickness = 10
      end
      object btnRadialAdd: TDaisyButton
        Left = 24
        Top = 408
        Width = 100
        Height = 40
        Cursor = crHandPoint
        TabOrder = 14
        TabStop = True
        OnClick = b4_ProgressAddClick
        Caption = 'Add 10%'
      end
      object btnRadialReset: TDaisyButton
        Left = 136
        Top = 408
        Width = 100
        Height = 40
        Cursor = crHandPoint
        TabOrder = 15
        TabStop = True
        OnClick = b4_ProgressResetClick
        Caption = 'Reset'
      end
      object progress_XXL_02: TDaisyRadialProgress
        Left = 535
        Top = 288
        Width = 200
        Height = 200
        Variant = dvInfo
        SizeKind = dzUserDefined
        TabOrder = 16
        Max = 100.000000000000000000
        Value = 65.000000000000000000
        Filled = True
      end
    end
    object tabToast: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 4
      Caption = 'Toast'
      object b2_lblToast: TLabel
        Left = 16
        Top = 8
        Width = 40
        Height = 21
        Caption = 'Toast'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b2_lblToastDuration: TLabel
        Left = 16
        Top = 52
        Width = 87
        Height = 15
        Caption = 'Disappears after:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblToastHorz: TLabel
        Left = 16
        Top = 132
        Width = 58
        Height = 15
        Caption = 'Horizontal:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblToastVert: TLabel
        Left = 16
        Top = 212
        Width = 41
        Height = 15
        Caption = 'Vertical:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_lblToastHint: TLabel
        Left = 520
        Top = 8
        Width = 297
        Height = 15
        Caption = 'Messages appear in the toast area on this side of the tab.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b2_selToastDuration: TDaisySelect
        Left = 16
        Top = 72
        Width = 200
        Height = 40
        Hint = ''
        TabOrder = 1
        TabStop = True
        Items.Strings = (
          '3 seconds'
          '4 seconds'
          '5 seconds'
          '8 seconds')
        SVGItems = <>
        ItemIndex = 2
        Placeholder = 'Pick one'
        OnChange = b2_ToastDurationChange
      end
      object b2_selToastHorz: TDaisySelect
        Left = 16
        Top = 152
        Width = 200
        Height = 40
        Hint = ''
        TabOrder = 2
        TabStop = True
        Items.Strings = (
          'Start'
          'Center'
          'End')
        SVGItems = <>
        ItemIndex = 2
        Placeholder = 'Pick one'
        OnChange = b2_ToastPlacementChange
      end
      object b2_selToastVert: TDaisySelect
        Left = 16
        Top = 232
        Width = 200
        Height = 40
        Hint = ''
        TabOrder = 3
        TabStop = True
        Items.Strings = (
          'Top'
          'Middle'
          'Bottom')
        SVGItems = <>
        ItemIndex = 2
        Placeholder = 'Pick one'
        OnChange = b2_ToastPlacementChange
      end
      object b2_btnToastInfo: TDaisyButton
        Left = 280
        Top = 72
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvInfo
        TabOrder = 4
        TabStop = True
        OnClick = b2_ToastPostClick
        Caption = 'Post info'
      end
      object b2_btnToastSuccess: TDaisyButton
        Tag = 1
        Left = 280
        Top = 128
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvSuccess
        TabOrder = 5
        TabStop = True
        OnClick = b2_ToastPostClick
        Caption = 'Post success'
      end
      object b2_btnToastWarning: TDaisyButton
        Tag = 2
        Left = 280
        Top = 184
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvWarning
        TabOrder = 6
        TabStop = True
        OnClick = b2_ToastPostClick
        Caption = 'Post warning'
      end
      object b2_btnToastError: TDaisyButton
        Tag = 3
        Left = 280
        Top = 240
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvError
        TabOrder = 7
        TabStop = True
        OnClick = b2_ToastPostClick
        Caption = 'Post error'
      end
      object b2_btnToastClear: TDaisyButton
        Left = 280
        Top = 296
        Width = 200
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        TabOrder = 8
        TabStop = True
        Action = b2_actToastClear
        Caption = 'Clear all'
      end
      object b2_toastDemo: TDaisyToast
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
      end
    end
    object tabToolTip: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 5
      Caption = 'ToolTip'
      object ed_lblTipPlacement: TDaisyLabel
        Left = 24
        Top = 8
        Width = 65
        Height = 19
        TabOrder = 0
        Caption = 'Placement'
      end
      object ed_btnTipTop: TDaisyButton
        Left = 24
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Tooltip on the top'
        Variant = dvNeutral
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        TabStop = True
        Caption = 'Top'
      end
      object ed_btnTipBottom: TDaisyButton
        Left = 160
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Tooltip on the bottom'
        Variant = dvNeutral
        HintPlacement = dhpBottom
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        TabStop = True
        Caption = 'Bottom'
      end
      object ed_btnTipLeft: TDaisyButton
        Left = 296
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Tooltip on the left'
        Variant = dvNeutral
        HintPlacement = dhpLeft
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        TabStop = True
        Caption = 'Left'
      end
      object ed_btnTipRight: TDaisyButton
        Left = 432
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Tooltip on the right'
        Variant = dvNeutral
        HintPlacement = dhpRight
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        TabStop = True
        Caption = 'Right'
      end
      object ed_lblTipAlign: TDaisyLabel
        Left = 24
        Top = 92
        Width = 65
        Height = 19
        TabOrder = 5
        Caption = 'Alignment'
      end
      object ed_btnTipStart: TDaisyButton
        Left = 24
        Top = 120
        Width = 100
        Height = 40
        Cursor = crHandPoint
        Hint = 'Aligned to the start edge'
        Variant = dvNeutral
        HintPlacement = dhpBottom
        HintAlign = dhaStart
        ParentShowHint = False
        ShowHint = True
        TabOrder = 6
        TabStop = True
        Caption = 'Start'
      end
      object ed_btnTipCenter: TDaisyButton
        Left = 160
        Top = 120
        Width = 100
        Height = 40
        Cursor = crHandPoint
        Hint = 'Aligned to the center'
        Variant = dvNeutral
        HintPlacement = dhpBottom
        ParentShowHint = False
        ShowHint = True
        TabOrder = 7
        TabStop = True
        Caption = 'Center'
      end
      object ed_btnTipEnd: TDaisyButton
        Left = 296
        Top = 120
        Width = 100
        Height = 40
        Cursor = crHandPoint
        Hint = 'Aligned to the end edge'
        Variant = dvNeutral
        HintPlacement = dhpBottom
        HintAlign = dhaEnd
        ParentShowHint = False
        ShowHint = True
        TabOrder = 8
        TabStop = True
        Caption = 'End'
      end
      object ed_lblTipVariants: TDaisyLabel
        Left = 700
        Top = 8
        Width = 52
        Height = 19
        TabOrder = 9
        Caption = 'Variants'
      end
      object ed_btnTipNeutral: TDaisyButton
        Left = 700
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Neutral tooltip'
        Variant = dvNeutral
        HintPlacement = dhpBottom
        HintVariant = dvNeutral
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        TabStop = True
        Caption = 'Neutral'
      end
      object ed_btnTipPrimary: TDaisyButton
        Left = 836
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Primary tooltip'
        Variant = dvPrimary
        HintPlacement = dhpBottom
        HintVariant = dvPrimary
        ParentShowHint = False
        ShowHint = True
        TabOrder = 11
        TabStop = True
        Caption = 'Primary'
      end
      object ed_btnTipSecondary: TDaisyButton
        Left = 972
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Secondary tooltip'
        Variant = dvSecondary
        HintPlacement = dhpBottom
        HintVariant = dvSecondary
        ParentShowHint = False
        ShowHint = True
        TabOrder = 12
        TabStop = True
        Caption = 'Secondary'
      end
      object ed_btnTipAccent: TDaisyButton
        Left = 1108
        Top = 36
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Accent tooltip'
        Variant = dvAccent
        HintPlacement = dhpBottom
        HintVariant = dvAccent
        ParentShowHint = False
        ShowHint = True
        TabOrder = 13
        TabStop = True
        Caption = 'Accent'
      end
      object ed_btnTipInfo: TDaisyButton
        Left = 700
        Top = 120
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Info tooltip'
        Variant = dvInfo
        HintVariant = dvInfo
        ParentShowHint = False
        ShowHint = True
        TabOrder = 14
        TabStop = True
        Caption = 'Info'
      end
      object ed_btnTipSuccess: TDaisyButton
        Left = 836
        Top = 120
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Success tooltip'
        Variant = dvSuccess
        HintVariant = dvSuccess
        ParentShowHint = False
        ShowHint = True
        TabOrder = 15
        TabStop = True
        Caption = 'Success'
      end
      object ed_btnTipWarning: TDaisyButton
        Left = 972
        Top = 120
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Warning tooltip'
        Variant = dvWarning
        HintVariant = dvWarning
        ParentShowHint = False
        ShowHint = True
        TabOrder = 16
        TabStop = True
        Caption = 'Warning'
      end
      object ed_btnTipError: TDaisyButton
        Left = 1108
        Top = 120
        Width = 120
        Height = 40
        Cursor = crHandPoint
        Hint = 'Error tooltip'
        Variant = dvError
        HintVariant = dvError
        ParentShowHint = False
        ShowHint = True
        TabOrder = 17
        TabStop = True
        Caption = 'Error'
      end
      object ed_lblTipContent: TDaisyLabel
        Left = 24
        Top = 192
        Width = 194
        Height = 19
        TabOrder = 18
        Caption = 'Open, emoji, long text and SVG'
      end
      object ed_btnTipOpen: TDaisyButton
        Left = 24
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = 'Always visible'
        Variant = dvPrimary
        HintPlacement = dhpBottom
        HintVariant = dvPrimary
        HintOpen = True
        ParentShowHint = False
        ShowHint = True
        TabOrder = 19
        TabStop = True
        Caption = 'Always open'
      end
      object ed_btnTipEmoji: TDaisyButton
        Left = 184
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = #55356#57225' Party time '#55357#56960
        Variant = dvNeutral
        ParentShowHint = False
        ShowHint = True
        TabOrder = 20
        TabStop = True
        Caption = 'Emoji'
      end
      object ed_btnTipLong: TDaisyButton
        Left = 344
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = 
          'A long tooltip wraps onto several lines once it reaches its maxi' +
          'mum width, just like the daisyUI tooltip.'
        Variant = dvNeutral
        ParentShowHint = False
        ShowHint = True
        TabOrder = 21
        TabStop = True
        Caption = 'Long text'
      end
      object ed_btnTipSVG: TDaisyButton
        Left = 504
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = 'Saved'
        Variant = dvSuccess
        HintSVG.Strings = (
          
            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
            'le cx="12" cy="12" r="9"/><path d="M8 12.5l3 3l5 -6"/></svg>')
        HintVariant = dvSuccess
        ParentShowHint = False
        ShowHint = True
        TabOrder = 22
        TabStop = True
        Caption = 'Static SVG'
      end
      object ed_btnTipSpinner: TDaisyButton
        Left = 664
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = 'Working...'
        Variant = dvNeutral
        HintSVG.Strings = (
          
            '<svg width="38" height="38" viewBox="0 0 38 38" xmlns="http://ww' +
            'w.w3.org/2000/svg" stroke="currentColor"><g fill="none" fill-rul' +
            'e="evenodd"><g transform="translate(1 1)" stroke-width="2"><circ' +
            'le stroke-opacity=".5" cx="18" cy="18" r="18"/><path d="M36 18c0' +
            '-9.94-8.06-18-18-18"><animateTransform attributeName="transform"' +
            ' type="rotate" from="0 18 18" to="360 18 18" dur="1s" repeatCoun' +
            't="indefinite"/></path></g></g></svg>')
        ParentShowHint = False
        ShowHint = True
        TabOrder = 23
        TabStop = True
        Caption = 'Animated SVG'
      end
      object ed_btnTipPulse: TDaisyButton
        Left = 824
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Hint = 'Live'
        Variant = dvInfo
        HintSVG.Strings = (
          
            '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="4" fill="cur' +
            'rentColor"><animate attributeName="r" values="4;10;4" dur="2s" r' +
            'epeatCount="indefinite"/></circle></svg>')
        HintVariant = dvInfo
        ParentShowHint = False
        ShowHint = True
        TabOrder = 24
        TabStop = True
        Caption = 'Pulse'
      end
      object ed_btnTipSVGOnly: TDaisyButton
        Left = 984
        Top = 220
        Width = 140
        Height = 40
        Cursor = crHandPoint
        Variant = dvNeutral
        HintSVG.Strings = (
          
            '<svg width="38" height="38" viewBox="0 0 38 38" xmlns="http://ww' +
            'w.w3.org/2000/svg" stroke="currentColor"><g fill="none" fill-rul' +
            'e="evenodd"><g transform="translate(1 1)" stroke-width="2"><circ' +
            'le stroke-opacity=".5" cx="18" cy="18" r="18"/><path d="M36 18c0' +
            '-9.94-8.06-18-18-18"><animateTransform attributeName="transform"' +
            ' type="rotate" from="0 18 18" to="360 18 18" dur="1s" repeatCoun' +
            't="indefinite"/></path></g></g></svg>')
        ParentShowHint = False
        ShowHint = True
        TabOrder = 25
        TabStop = True
        Caption = 'SVG only'
      end
      object ed_lblTipOther: TDaisyLabel
        Left = 24
        Top = 330
        Width = 91
        Height = 19
        TabOrder = 26
        Caption = 'Other controls'
      end
      object ed_tiTip: TDaisyTextInput
        Left = 24
        Top = 358
        Width = 260
        Height = 40
        Cursor = crIBeam
        Hint = 'Type your name here'
        HintPlacement = dhpBottom
        HintAlign = dhaStart
        ParentShowHint = False
        ShowHint = True
        TabOrder = 27
        TabStop = True
        Text = ''
        Placeholder = 'Hover over me'
      end
      object ed_tgTip: TDaisyToggle
        Left = 324
        Top = 363
        Width = 120
        Height = 30
        Cursor = crHandPoint
        Hint = 'Switches the feature on'
        HintPlacement = dhpRight
        ParentShowHint = False
        ShowHint = True
        TabOrder = 28
        TabStop = True
        Caption = 'Hover me'
      end
      object ed_mnTipIcons: TDaisyMenu
        Left = 520
        Top = 358
        Width = 152
        Height = 52
        ParentShowHint = False
        ShowHint = True
        TabOrder = 29
        Items = <
          item
            Caption = 'Home'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                ' d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
            Active = True
            Items = <>
          end
          item
            Caption = 'Search'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                'le cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
            Items = <>
          end
          item
            Caption = 'Mail'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                ' x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6l9 ' +
                '-6"/></svg>')
            Items = <>
          end>
        Orientation = moHorizontal
        IconSize = mis24
        IconsOnly = True
      end
      object ed_lblTipNote: TDaisyLabel
        Left = 24
        Top = 424
        Width = 895
        Height = 19
        TabOrder = 30
        Caption = 
          'Hover over a control. Tooltips use the standard Hint and ShowHin' +
          't properties, plus HintPlacement, HintAlign, HintVariant, HintOp' +
          'en and HintSVG.'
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
    object b2_actToastClear: TAction
      Caption = 'Clear all'
      OnExecute = b2_ToastClearClick
    end
    object b4_actProgAdd: TAction
      Caption = 'Add 10'
      OnExecute = b4_ProgressAddClick
    end
    object b4_actProgReset: TAction
      Caption = 'Reset'
      OnExecute = b4_ProgressResetClick
      OnUpdate = b4_actProgResetUpdate
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
