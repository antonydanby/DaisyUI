object PaletteDemoForm: TPaletteDemoForm
  Caption = 'Demo-Feedback-VCL'
  ClientWidth = 1360
  ClientHeight = 840
  Font.Name = 'Segoe UI'
  Font.Height = -12
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  object header: TPanel
    Left = 0
    Top = 0
    Width = 1360
    Height = 108
    Align = alTop
    BevelOuter = bvNone
    ParentBackground = True
    ParentColor = True
    object selTheme: TDaisySelect
      Left = 24
      Top = 16
      Width = 300
      Height = 44
      LabelMode = slmBefore
      LabelText = 'Theme'
      Items.Strings = (
          'Light'
          'Dark'
          'Cupcake'
          'Dracula'
          'Corporate'
          'Pastel'
          'Wireframe'
          'CMYK'
          'Winter'
          'Dim'
          'Nord'
          'Silk'
          'Bumblebee'
          'Emerald'
          'Halloween'
          'Garden'
          'Forest'
          'Lofi'
          'Fantasy'
          'Autumn'
        )
      ItemIndex = 0
      OnChange = ThemeSelectChange
    end
    object chkTitleBar: TDaisyCheckBox
      Left = 360
      Top = 20
      Width = 220
      Height = 40
      Checked = True
      Caption = 'Themed title bar'
      OnChange = TitleBarChange
    end
    object themeCtl: TDaisyThemeController
      Left = 620
      Top = 20
      Width = 210
      Height = 40
      UncheckedTheme = dtLight
      CheckedTheme = dtDark
      Caption = 'Light / Dark'
      OnChange = ThemeControllerChange
    end
    object chkRTL: TDaisyCheckBox
      Left = 900
      Top = 20
      Width = 190
      Height = 40
      Caption = 'Right to Left'
      OnChange = RTLChange
    end
    object lblStatusLine: TDaisyLabel
      Left = 24
      Top = 68
      Width = 1280
      Height = 36
      Caption = 'Feedback examples - select a component tab; scroll the tab strip if needed.'
      AutoFit = False
    end
  end
  object pcMain: TDaisyPageControl
    Left = 0
    Top = 108
    Width = 1360
    Height = 732
    Align = alClient
    ActivePageIndex = 0
      object tabAlert: TDaisyTabSheet
        TabOrder = 0
        Caption = 'Alert'
        object b1_lblAlerts: TLabel
          Left = 16
          Top = 8
          Width = 44
          Height = 21
          Caption = 'Alerts'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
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
          Caption = 'Click "Buy Now" on a card to update this alert.'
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
          Style = dsSoft
          TabOrder = 2
          Caption = 'Warning: Invalid email address!'
        end
        object b1_alertError: TDaisyAlert
          Left = 16
          Top = 220
          Width = 560
          Height = 48
          Variant = dvError
          Style = dsOutline
          TabOrder = 3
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
        TabOrder = 1
        Caption = 'Loading'
        object b2_lblLoading: TLabel
          Left = 16
          Top = 8
          Width = 125
          Height = 21
          Caption = 'Loading buttons'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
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
          Font.Color = clWindowText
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
          Style = dsOutline
          TabOrder = 5
          TabStop = True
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
          Style = dsSoft
          TabOrder = 7
          TabStop = True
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
          Style = dsOutline
          TabOrder = 11
          TabStop = True
          Caption = 'Run (ball)'
          LoadingKind = dlBall
          Duration = 1500
          OnAnimationFinished = b2_AnimationFinished
        end
        object b2_lblLoadingCtl: TLabel
          Left = 16
          Top = 288
          Width = 132
          Height = 21
          Caption = 'Loading indicators'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object b2_lblLoadKinds: TLabel
          Left = 16
          Top = 376
          Width = 30
          Height = 15
          Caption = 'Kinds'
        end
        object b2_lblLoadSizes: TLabel
          Left = 400
          Top = 376
          Width = 27
          Height = 15
          Caption = 'Sizes'
        end
        object b2_lblLoadVariants: TLabel
          Left = 700
          Top = 376
          Width = 44
          Height = 15
          Caption = 'Variants'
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
      end
      object tabProgress: TDaisyTabSheet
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
        TabOrder = 3
        Caption = 'Radial progress'
              object b4_lblRadial: TDaisyLabel
                Left = 24
                Top = 16
                Width = 95
                Height = 19
                TabOrder = 20
                Caption = 'Radial progress'
              end
              object b4_radDefault: TDaisyRadialProgress
                Left = 24
                Top = 48
                Width = 80
                Height = 80
                TabOrder = 21
                Max = 100.000000000000000000
                Value = 70.000000000000000000
              end
              object b4_radPrimary: TDaisyRadialProgress
                Left = 124
                Top = 48
                Width = 80
                Height = 80
                Variant = dvPrimary
                TabOrder = 22
                Max = 100.000000000000000000
                Value = 50.000000000000000000
              end
              object b4_radSecondary: TDaisyRadialProgress
                Left = 224
                Top = 48
                Width = 80
                Height = 80
                Variant = dvSecondary
                TabOrder = 23
                Max = 100.000000000000000000
                Value = 85.000000000000000000
              end
              object b4_radAccent: TDaisyRadialProgress
                Left = 324
                Top = 48
                Width = 80
                Height = 80
                Variant = dvAccent
                TabOrder = 24
                Max = 100.000000000000000000
                Value = 25.000000000000000000
              end
              object b4_radInfo: TDaisyRadialProgress
                Left = 24
                Top = 148
                Width = 80
                Height = 80
                Variant = dvInfo
                TabOrder = 25
                Max = 100.000000000000000000
                Value = 60.000000000000000000
              end
              object b4_radSuccess: TDaisyRadialProgress
                Left = 124
                Top = 148
                Width = 80
                Height = 80
                Variant = dvSuccess
                TabOrder = 26
                Max = 100.000000000000000000
                Value = 100.000000000000000000
              end
              object b4_radWarning: TDaisyRadialProgress
                Left = 224
                Top = 148
                Width = 80
                Height = 80
                Variant = dvWarning
                TabOrder = 27
                Max = 100.000000000000000000
                Value = 40.000000000000000000
              end
              object b4_radError: TDaisyRadialProgress
                Left = 324
                Top = 148
                Width = 80
                Height = 80
                Variant = dvError
                TabOrder = 28
                Max = 100.000000000000000000
                Value = 15.000000000000000000
              end
              object b4_lblRadialCustom: TDaisyLabel
                Left = 24
                Top = 252
                Width = 150
                Height = 19
                TabOrder = 29
                Caption = 'Filled, thickness and text'
              end
              object b4_radFilled: TDaisyRadialProgress
                Left = 24
                Top = 288
                Width = 80
                Height = 80
                Variant = dvPrimary
                TabOrder = 30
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
                TabOrder = 31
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
                TabOrder = 32
                Max = 100.000000000000000000
                Value = 75.000000000000000000
                Thickness = 12
                DisplayText = '3 of 4'
              end
              object b4_radLive: TDaisyRadialProgress
                Left = 344
                Top = 288
                Width = 100
                Height = 100
                Variant = dvSuccess
                TabOrder = 33
                Max = 100.000000000000000000
                Value = 25.000000000000000000
                Thickness = 10
              end
        object btnRadialAdd: TDaisyButton
          Left = 24
          Top = 408
          Width = 100
          Height = 40
          Caption = 'Add 10%'
          OnClick = b4_ProgressAddClick
        end
        object btnRadialReset: TDaisyButton
          Left = 136
          Top = 408
          Width = 100
          Height = 40
          Caption = 'Reset'
          OnClick = b4_ProgressResetClick
        end
      end
      object tabToast: TDaisyTabSheet
        TabOrder = 4
        Caption = 'Toast'
        object b2_lblToast: TLabel
          Left = 16
          Top = 8
          Width = 40
          Height = 21
          Caption = 'Toast'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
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
        end
        object b2_lblToastHorz: TLabel
          Left = 16
          Top = 132
          Width = 58
          Height = 15
          Caption = 'Horizontal:'
        end
        object b2_lblToastVert: TLabel
          Left = 16
          Top = 212
          Width = 41
          Height = 15
          Caption = 'Vertical:'
        end
        object b2_lblToastHint: TLabel
          Left = 520
          Top = 8
          Width = 297
          Height = 15
          Caption = 'Messages appear in the toast area on this side of the tab.'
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
          Width = 1106
          Height = 406
          Align = alClient
          TabOrder = 0
        end
      end
      object tabToolTip: TDaisyTabSheet
        TabOrder = 5
        Caption = 'ToolTip'
        object ed_lblTipPlacement: TDaisyLabel
          Left = 24
          Top = 8
          Width = 62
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
          ShowHint = True
          TabOrder = 2
          TabStop = True
          Caption = 'Bottom'
          HintPlacement = dhpBottom
        end
        object ed_btnTipLeft: TDaisyButton
          Left = 296
          Top = 36
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Tooltip on the left'
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 3
          TabStop = True
          Caption = 'Left'
          HintPlacement = dhpLeft
        end
        object ed_btnTipRight: TDaisyButton
          Left = 432
          Top = 36
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Tooltip on the right'
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 4
          TabStop = True
          Caption = 'Right'
          HintPlacement = dhpRight
        end
        object ed_lblTipAlign: TDaisyLabel
          Left = 24
          Top = 92
          Width = 62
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
          ShowHint = True
          TabOrder = 6
          TabStop = True
          Caption = 'Start'
          HintPlacement = dhpBottom
          HintAlign = dhaStart
        end
        object ed_btnTipCenter: TDaisyButton
          Left = 160
          Top = 120
          Width = 100
          Height = 40
          Cursor = crHandPoint
          Hint = 'Aligned to the center'
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 7
          TabStop = True
          Caption = 'Center'
          HintPlacement = dhpBottom
        end
        object ed_btnTipEnd: TDaisyButton
          Left = 296
          Top = 120
          Width = 100
          Height = 40
          Cursor = crHandPoint
          Hint = 'Aligned to the end edge'
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 8
          TabStop = True
          Caption = 'End'
          HintPlacement = dhpBottom
          HintAlign = dhaEnd
        end
        object ed_lblTipVariants: TDaisyLabel
          Left = 700
          Top = 8
          Width = 51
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
          ShowHint = True
          TabOrder = 10
          TabStop = True
          Caption = 'Neutral'
          HintPlacement = dhpBottom
          HintVariant = dvNeutral
        end
        object ed_btnTipPrimary: TDaisyButton
          Left = 836
          Top = 36
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Primary tooltip'
          Variant = dvPrimary
          ShowHint = True
          TabOrder = 11
          TabStop = True
          Caption = 'Primary'
          HintPlacement = dhpBottom
          HintVariant = dvPrimary
        end
        object ed_btnTipSecondary: TDaisyButton
          Left = 972
          Top = 36
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Secondary tooltip'
          Variant = dvSecondary
          ShowHint = True
          TabOrder = 12
          TabStop = True
          Caption = 'Secondary'
          HintPlacement = dhpBottom
          HintVariant = dvSecondary
        end
        object ed_btnTipAccent: TDaisyButton
          Left = 1108
          Top = 36
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Accent tooltip'
          Variant = dvAccent
          ShowHint = True
          TabOrder = 13
          TabStop = True
          Caption = 'Accent'
          HintPlacement = dhpBottom
          HintVariant = dvAccent
        end
        object ed_btnTipInfo: TDaisyButton
          Left = 700
          Top = 120
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Info tooltip'
          Variant = dvInfo
          ShowHint = True
          TabOrder = 14
          TabStop = True
          Caption = 'Info'
          HintVariant = dvInfo
        end
        object ed_btnTipSuccess: TDaisyButton
          Left = 836
          Top = 120
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Success tooltip'
          Variant = dvSuccess
          ShowHint = True
          TabOrder = 15
          TabStop = True
          Caption = 'Success'
          HintVariant = dvSuccess
        end
        object ed_btnTipWarning: TDaisyButton
          Left = 972
          Top = 120
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Warning tooltip'
          Variant = dvWarning
          ShowHint = True
          TabOrder = 16
          TabStop = True
          Caption = 'Warning'
          HintVariant = dvWarning
        end
        object ed_btnTipError: TDaisyButton
          Left = 1108
          Top = 120
          Width = 120
          Height = 40
          Cursor = crHandPoint
          Hint = 'Error tooltip'
          Variant = dvError
          ShowHint = True
          TabOrder = 17
          TabStop = True
          Caption = 'Error'
          HintVariant = dvError
        end
        object ed_lblTipContent: TDaisyLabel
          Left = 24
          Top = 192
          Width = 199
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
          ShowHint = True
          TabOrder = 19
          TabStop = True
          Caption = 'Always open'
          HintPlacement = dhpBottom
          HintVariant = dvPrimary
          HintOpen = True
        end
        object ed_btnTipEmoji: TDaisyButton
          Left = 184
          Top = 220
          Width = 140
          Height = 40
          Cursor = crHandPoint
          Hint = #55356#57225' Party time '#55357#56960
          Variant = dvNeutral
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
          ShowHint = True
          TabOrder = 22
          TabStop = True
          Caption = 'Static SVG'
          HintVariant = dvSuccess
          HintSVG.Strings = (

              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
              'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
              'le cx="12" cy="12" r="9"/><path d="M8 12.5l3 3l5 -6"/></svg>')
        end
        object ed_btnTipSpinner: TDaisyButton
          Left = 664
          Top = 220
          Width = 140
          Height = 40
          Cursor = crHandPoint
          Hint = 'Working...'
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 23
          TabStop = True
          Caption = 'Animated SVG'
          HintSVG.Strings = (

              '<svg width="38" height="38" viewBox="0 0 38 38" xmlns="http://' +
              'www.w3.org/2000/svg" stroke="currentColor"><g fill="none" fill-' +
              'rule="evenodd"><g transform="translate(1 1)" stroke-width="2"><' +
              'circle stroke-opacity=".5" cx="18" cy="18" r="18"/><path d="M36' +
              ' 18c0-9.94-8.06-18-18-18"><animateTransform attributeName="tran' +
              'sform" type="rotate" from="0 18 18" to="360 18 18" dur="1s" rep' +
              'eatCount="indefinite"/></path></g></g></svg>')
        end
        object ed_btnTipPulse: TDaisyButton
          Left = 824
          Top = 220
          Width = 140
          Height = 40
          Cursor = crHandPoint
          Hint = 'Live'
          Variant = dvInfo
          ShowHint = True
          TabOrder = 24
          TabStop = True
          Caption = 'Pulse'
          HintVariant = dvInfo
          HintSVG.Strings = (

              '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="4" fill="cur' +
              'rentColor"><animate attributeName="r" values="4;10;4" dur="2s" ' +
              'repeatCount="indefinite"/></circle></svg>')
        end
        object ed_btnTipSVGOnly: TDaisyButton
          Left = 984
          Top = 220
          Width = 140
          Height = 40
          Cursor = crHandPoint
          Variant = dvNeutral
          ShowHint = True
          TabOrder = 25
          TabStop = True
          Caption = 'SVG only'
          HintSVG.Strings = (

              '<svg width="38" height="38" viewBox="0 0 38 38" xmlns="http://' +
              'www.w3.org/2000/svg" stroke="currentColor"><g fill="none" fill-' +
              'rule="evenodd"><g transform="translate(1 1)" stroke-width="2"><' +
              'circle stroke-opacity=".5" cx="18" cy="18" r="18"/><path d="M36' +
              ' 18c0-9.94-8.06-18-18-18"><animateTransform attributeName="tran' +
              'sform" type="rotate" from="0 18 18" to="360 18 18" dur="1s" rep' +
              'eatCount="indefinite"/></path></g></g></svg>')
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
          ShowHint = True
          TabOrder = 27
          TabStop = True
          Text = ''
          Placeholder = 'Hover over me'
          HintPlacement = dhpBottom
          HintAlign = dhaStart
        end
        object ed_tgTip: TDaisyToggle
          Left = 324
          Top = 363
          Width = 140
          Height = 30
          Cursor = crHandPoint
          Hint = 'Switches the feature on'
          ShowHint = True
          TabOrder = 28
          TabStop = True
          Caption = 'Hover me'
          HintPlacement = dhpRight
        end
        object ed_mnTipIcons: TDaisyMenu
          Left = 520
          Top = 358
          Width = 160
          Height = 52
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
          IconSize = mis24
          IconsOnly = True
          Orientation = moHorizontal
        end
        object ed_lblTipNote: TDaisyLabel
          Left = 24
          Top = 424
          Width = 700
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
