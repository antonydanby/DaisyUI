object PaletteDemoForm: TPaletteDemoForm
  Caption = 'Demo-Input-VCL'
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
          'Autumn'
          'Bumblebee'
          'CMYK'
          'Corporate'
          'Cupcake'
          'Dark'
          'Dim'
          'Dracula'
          'Emerald'
          'Fantasy'
          'Forest'
          'Garden'
          'Halloween'
          'Light'
          'Lofi'
          'Nord'
          'Pastel'
          'Silk'
          'Winter'
          'Wireframe'
        )
      ItemIndex = 13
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
      Caption = 'Input examples - select a component tab; scroll the tab strip if needed.'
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
      object tabCalendar: TDaisyTabSheet
        TabOrder = 0
        Caption = 'Calendar'
        object ed_lblCalSingle: TDaisyLabel
          Left = 24
          Top = 8
          Width = 69
          Height = 19
          TabOrder = 0
          Caption = 'Single date'
        end
        object ed_calSingle: TDaisyCalendar
          Left = 24
          Top = 36
          Width = 304
          Height = 328
          Cursor = crHandPoint
          TabOrder = 1
          TabStop = True
          SelectedDate = 46331.000000000000000000
          OnChange = ed_CalendarChange
        end
        object ed_lblCalRange: TDaisyLabel
          Left = 364
          Top = 8
          Width = 70
          Height = 19
          TabOrder = 2
          Caption = 'Date range'
        end
        object ed_calRange: TDaisyCalendar
          Left = 364
          Top = 36
          Width = 304
          Height = 328
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 3
          TabStop = True
          SelectedDate = 46331.000000000000000000
          SelectionMode = csRange
          OnChange = ed_CalendarChange
        end
        object ed_lblCalOptions: TDaisyLabel
          Left = 704
          Top = 8
          Width = 51
          Height = 19
          TabOrder = 4
          Caption = 'Options'
        end
        object ed_calOptions: TDaisyCalendar
          Left = 704
          Top = 36
          Width = 304
          Height = 328
          Cursor = crHandPoint
          Variant = dvAccent
          TabOrder = 5
          TabStop = True
          SelectedDate = 46331.000000000000000000
          OnChange = ed_CalendarChange
        end
        object ed_lblFirstDay: TDaisyLabel
          Left = 1040
          Top = 36
          Width = 108
          Height = 19
          TabOrder = 6
          Caption = 'First day of week:'
        end
        object ed_selFirstDay: TDaisySelect
          Left = 1040
          Top = 60
          Width = 200
          Height = 40
          Hint = ''
          TabOrder = 7
          TabStop = True
          Items.Strings = (
            'Monday'
            'Tuesday'
            'Wednesday'
            'Thursday'
            'Friday'
            'Saturday'
            'Sunday')
          ItemIndex = 0
          Placeholder = 'Pick one'
          OnChange = ed_CalendarOptionChange
        end
        object ed_chkOutsideDays: TDaisyCheckBox
          Left = 1040
          Top = 116
          Width = 154
          Height = 30
          Cursor = crHandPoint
          TabOrder = 8
          TabStop = True
          OnClick = ed_CalendarOptionChange
          Caption = 'Show outside days'
        end
        object ed_btnCalToday: TDaisyButton
          Left = 1040
          Top = 160
          Width = 200
          Height = 40
          Cursor = crHandPoint
          Variant = dvNeutral
          TabOrder = 9
          TabStop = True
          OnClick = ed_CalendarTodayClick
          Caption = 'Go to today'
        end
      end
      object tabCheckbox: TDaisyTabSheet
        TabOrder = 1
        Caption = 'Check box'
        object checkExample0: TDaisyCheckBox
          Left = 24
          Top = 24
          Width = 250
          Height = 40
          Caption = 'Unchecked'
        end
        object checkExample1: TDaisyCheckBox
          Left = 24
          Top = 88
          Width = 250
          Height = 40
          Caption = 'Checked'
          Checked = True
        end
        object checkExample2: TDaisyCheckBox
          Left = 24
          Top = 152
          Width = 250
          Height = 40
          Caption = 'Accent'
          Variant = dvAccent
          Checked = True
        end
        object checkExample3: TDaisyCheckBox
          Left = 24
          Top = 216
          Width = 250
          Height = 40
          Caption = 'Disabled'
          Enabled = False
          Checked = True
        end
      end
      object tabDatepicker: TDaisyTabSheet
        TabOrder = 2
        Caption = 'Date picker'
        object ed_lblCalPicker: TDaisyLabel
          Left = 24
          Top = 16
          Width = 71
          Height = 19
          TabOrder = 10
          Caption = 'Date picker'
        end
        object ed_dpCalendar: TDaisyDatePicker
          Left = 24
          Top = 40
          Width = 200
          Height = 40
          Cursor = crIBeam
          TabOrder = 11
          TabStop = True
          Text = ''
          Placeholder = 'Pick a date'
          OnDateChange = ed_DatePickerChange
        end
        object ed_lblPlacement: TDaisyLabel
          Left = 24
          Top = 104
          Width = 112
          Height = 19
          TabOrder = 12
          Caption = 'Popup placement:'
        end
        object ed_selPlacement: TDaisySelect
          Left = 24
          Top = 128
          Width = 200
          Height = 40
          Hint = ''
          TabOrder = 13
          TabStop = True
          Items.Strings = (
            'Show below'
            'Show above'
            'Show on left'
            'Show on right')
          ItemIndex = 0
          Placeholder = 'Pick one'
          OnChange = ed_DatePlacementChange
        end
      end
      object tabFieldset: TDaisyTabSheet
        TabOrder = 3
        Caption = 'Field set'
        object b1_lblFieldSet: TLabel
          Left = 16
          Top = 8
          Width = 61
          Height = 21
          Caption = 'FieldSet'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object b1_fsBasic: TDaisyFieldSet
          Left = 16
          Top = 40
          Width = 300
          Height = 150
          TabOrder = 0
          Legend = 'Page title'
          Description = 'You can edit the page title later on from settings'
          object b1_edtFsTitle: TDaisyTextInput
            Left = 16
            Top = 44
            Width = 268
            Height = 40
            Cursor = crIBeam
            TabOrder = 0
            TabStop = True
            Text = ''
            Placeholder = 'My awesome page'
          end
        end
        object b1_fsLogin: TDaisyFieldSet
          Left = 336
          Top = 40
          Width = 300
          Height = 220
          TabOrder = 1
          Legend = 'Login'
          object b1_edtFsEmail: TDaisyTextInput
            Left = 16
            Top = 44
            Width = 268
            Height = 40
            Cursor = crIBeam
            TabOrder = 0
            TabStop = True
            Text = ''
            Placeholder = 'Email'
          end
          object b1_edtFsPassword: TDaisyTextInput
            Left = 16
            Top = 92
            Width = 268
            Height = 40
            Cursor = crIBeam
            TabOrder = 1
            TabStop = True
            Text = ''
            Placeholder = 'Password'
            PasswordChar = '*'
          end
          object b1_btnFsLogin: TDaisyButton
            Left = 16
            Top = 148
            Width = 268
            Height = 40
            Cursor = crHandPoint
            Variant = dvNeutral
            TabOrder = 2
            TabStop = True
            Caption = 'Login'
          end
        end
        object b1_fsSoft: TDaisyFieldSet
          Left = 656
          Top = 40
          Width = 300
          Height = 150
          Variant = dvPrimary
          Style = dsSoft
          TabOrder = 2
          Legend = 'Preferences'
          object b1_chkFsNews: TDaisyCheckBox
            Left = 16
            Top = 48
            Width = 184
            Height = 30
            Cursor = crHandPoint
            TabOrder = 0
            TabStop = True
            Caption = 'Send me the newsletter'
          end
          object b1_chkFsTips: TDaisyCheckBox
            Left = 16
            Top = 88
            Width = 173
            Height = 30
            Cursor = crHandPoint
            TabOrder = 1
            TabStop = True
            Caption = 'Show tips on start-up'
          end
        end
        object b1_fsOutline: TDaisyFieldSet
          Left = 16
          Top = 210
          Width = 300
          Height = 110
          Variant = dvAccent
          Style = dsOutline
          TabOrder = 3
          Legend = 'Outline'
          Description = 'Border only, no background'
        end
      end
      object tabRadio: TDaisyTabSheet
        TabOrder = 4
        Caption = 'Radio'
        object ed_lblRadioBasic: TDaisyLabel
          Left = 24
          Top = 8
          Width = 36
          Height = 19
          TabOrder = 0
          Caption = 'Group'
        end
        object ed_rbOptionA: TDaisyRadio
          Left = 24
          Top = 36
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 1
          TabStop = True
          Caption = 'Option A'
          Checked = True
          OnChange = ed_RadioChange
        end
        object ed_rbOptionB: TDaisyRadio
          Left = 24
          Top = 72
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 2
          TabStop = True
          Caption = 'Option B'
          OnChange = ed_RadioChange
        end
        object ed_rbOptionC: TDaisyRadio
          Left = 24
          Top = 108
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 3
          TabStop = True
          Caption = 'Option C'
          OnChange = ed_RadioChange
        end
        object ed_rbDisabled: TDaisyRadio
          Left = 24
          Top = 144
          Width = 110
          Height = 30
          Variant = dvPrimary
          Enabled = False
          TabOrder = 4
          TabStop = True
          Caption = 'Disabled'
        end
        object ed_rbDisabledOn: TDaisyRadio
          Left = 24
          Top = 180
          Width = 140
          Height = 30
          Variant = dvPrimary
          Enabled = False
          GroupIndex = 5
          TabOrder = 5
          TabStop = True
          Caption = 'Disabled on'
          Checked = True
        end
        object ed_lblRadioSizes: TDaisyLabel
          Left = 260
          Top = 8
          Width = 30
          Height = 19
          TabOrder = 6
          Caption = 'Sizes'
        end
        object ed_rbXs: TDaisyRadio
          Left = 260
          Top = 36
          Width = 130
          Height = 22
          Cursor = crHandPoint
          Variant = dvSecondary
          SizeKind = dzXS
          GroupIndex = 11
          TabOrder = 7
          TabStop = True
          Caption = 'Extra small'
          Checked = True
        end
        object ed_rbSm: TDaisyRadio
          Left = 260
          Top = 70
          Width = 100
          Height = 26
          Cursor = crHandPoint
          Variant = dvSecondary
          SizeKind = dzSM
          GroupIndex = 12
          TabOrder = 8
          TabStop = True
          Caption = 'Small'
          Checked = True
        end
        object ed_rbMd: TDaisyRadio
          Left = 260
          Top = 108
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvSecondary
          GroupIndex = 13
          TabOrder = 9
          TabStop = True
          Caption = 'Medium'
          Checked = True
        end
        object ed_rbLg: TDaisyRadio
          Left = 260
          Top = 148
          Width = 110
          Height = 34
          Cursor = crHandPoint
          Variant = dvSecondary
          SizeKind = dzLG
          GroupIndex = 14
          TabOrder = 10
          TabStop = True
          Caption = 'Large'
          Checked = True
        end
        object ed_rbXl: TDaisyRadio
          Left = 260
          Top = 192
          Width = 140
          Height = 38
          Cursor = crHandPoint
          Variant = dvSecondary
          SizeKind = dzXL
          GroupIndex = 15
          TabOrder = 11
          TabStop = True
          Caption = 'Extra large'
          Checked = True
        end
        object ed_lblRadioVariants: TDaisyLabel
          Left = 520
          Top = 8
          Width = 47
          Height = 19
          TabOrder = 12
          Caption = 'Variants'
        end
        object ed_rbNeutral: TDaisyRadio
          Left = 520
          Top = 36
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvNeutral
          GroupIndex = 21
          TabOrder = 13
          TabStop = True
          Caption = 'Neutral'
          Checked = True
        end
        object ed_rbPrimary: TDaisyRadio
          Left = 520
          Top = 70
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          GroupIndex = 22
          TabOrder = 14
          TabStop = True
          Caption = 'Primary'
          Checked = True
        end
        object ed_rbSecondary: TDaisyRadio
          Left = 520
          Top = 104
          Width = 120
          Height = 30
          Cursor = crHandPoint
          Variant = dvSecondary
          GroupIndex = 23
          TabOrder = 15
          TabStop = True
          Caption = 'Secondary'
          Checked = True
        end
        object ed_rbAccent: TDaisyRadio
          Left = 520
          Top = 138
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvAccent
          GroupIndex = 24
          TabOrder = 16
          TabStop = True
          Caption = 'Accent'
          Checked = True
        end
        object ed_rbInfo: TDaisyRadio
          Left = 520
          Top = 172
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvInfo
          GroupIndex = 25
          TabOrder = 17
          TabStop = True
          Caption = 'Info'
          Checked = True
        end
        object ed_rbSuccess: TDaisyRadio
          Left = 520
          Top = 206
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          GroupIndex = 26
          TabOrder = 18
          TabStop = True
          Caption = 'Success'
          Checked = True
        end
        object ed_rbWarning: TDaisyRadio
          Left = 520
          Top = 240
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvWarning
          GroupIndex = 27
          TabOrder = 19
          TabStop = True
          Caption = 'Warning'
          Checked = True
        end
        object ed_rbError: TDaisyRadio
          Left = 520
          Top = 274
          Width = 110
          Height = 30
          Cursor = crHandPoint
          Variant = dvError
          GroupIndex = 28
          TabOrder = 20
          TabStop = True
          Caption = 'Error'
          Checked = True
        end
        object ed_lblRadioPlan: TDaisyLabel
          Left = 780
          Top = 8
          Width = 29
          Height = 19
          TabOrder = 21
          Caption = 'Plan'
        end
        object ed_rbFree: TDaisyRadio
          Left = 780
          Top = 36
          Width = 90
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          GroupIndex = 3
          TabOrder = 22
          TabStop = True
          Caption = 'Free'
          Checked = True
          OnChange = ed_RadioChange
        end
        object ed_rbPro: TDaisyRadio
          Left = 780
          Top = 72
          Width = 90
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          GroupIndex = 3
          TabOrder = 23
          TabStop = True
          Caption = 'Pro'
          OnChange = ed_RadioChange
        end
        object ed_rbTeam: TDaisyRadio
          Left = 780
          Top = 108
          Width = 90
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          GroupIndex = 3
          TabOrder = 24
          TabStop = True
          Caption = 'Team'
          OnChange = ed_RadioChange
        end
      end
      object tabRange: TDaisyTabSheet
        TabOrder = 5
        Caption = 'Range'
        object b2_lblRange: TLabel
          Left = 16
          Top = 8
          Width = 48
          Height = 21
          Caption = 'Range'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object b2_lblRangeValue: TLabel
          Left = 16
          Top = 304
          Width = 46
          Height = 15
          Caption = 'Value: 40'
        end
        object b2_rngDefault: TDaisyRange
          Left = 16
          Top = 40
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvNeutral
          TabOrder = 0
          TabStop = True
          Max = 100.000000000000000000
          Value = 40.000000000000000000
          Step = 1.000000000000000000
          OnChange = b2_RangeChange
        end
        object b2_rngPrimary: TDaisyRange
          Left = 16
          Top = 72
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 1
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngSecondary: TDaisyRange
          Left = 16
          Top = 104
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvSecondary
          TabOrder = 2
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngAccent: TDaisyRange
          Left = 16
          Top = 136
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvAccent
          TabOrder = 3
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngInfo: TDaisyRange
          Left = 16
          Top = 168
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvInfo
          TabOrder = 4
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngSuccess: TDaisyRange
          Left = 16
          Top = 200
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvSuccess
          TabOrder = 5
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngWarning: TDaisyRange
          Left = 16
          Top = 232
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvWarning
          TabOrder = 6
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngError: TDaisyRange
          Left = 16
          Top = 264
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvError
          TabOrder = 7
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngXS: TDaisyRange
          Left = 340
          Top = 40
          Width = 300
          Height = 24
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXS
          TabOrder = 8
          TabStop = True
          Max = 100.000000000000000000
          Value = 30.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngSM: TDaisyRange
          Left = 340
          Top = 72
          Width = 300
          Height = 28
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzSM
          TabOrder = 9
          TabStop = True
          Max = 100.000000000000000000
          Value = 30.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngMD: TDaisyRange
          Left = 340
          Top = 104
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 10
          TabStop = True
          Max = 100.000000000000000000
          Value = 30.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngLG: TDaisyRange
          Left = 340
          Top = 136
          Width = 300
          Height = 36
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzLG
          TabOrder = 11
          TabStop = True
          Max = 100.000000000000000000
          Value = 30.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngXL: TDaisyRange
          Left = 340
          Top = 172
          Width = 300
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXL
          TabOrder = 12
          TabStop = True
          Max = 100.000000000000000000
          Value = 30.000000000000000000
          Step = 1.000000000000000000
        end
        object b2_rngSteps: TDaisyRange
          Left = 340
          Top = 216
          Width = 300
          Height = 63
          Cursor = crHandPoint
          Variant = dvNeutral
          TabOrder = 13
          TabStop = True
          Max = 100.000000000000000000
          Value = 50.000000000000000000
          Step = 25.000000000000000000
          TickCount = 5
          TickLabels.Strings = (
            '0'
            '25'
            '50'
            '75'
            '100')
        end
        object b2_rngNoFill: TDaisyRange
          Left = 340
          Top = 287
          Width = 300
          Height = 32
          Cursor = crHandPoint
          Variant = dvAccent
          TabOrder = 14
          TabStop = True
          Max = 100.000000000000000000
          Value = 70.000000000000000000
          Step = 1.000000000000000000
          ShowFill = False
        end
        object b2_rngVertical: TDaisyRange
          Left = 680
          Top = 40
          Width = 32
          Height = 240
          Cursor = crHandPoint
          Variant = dvSecondary
          TabOrder = 15
          TabStop = True
          Max = 100.000000000000000000
          Value = 60.000000000000000000
          Step = 1.000000000000000000
          Orientation = roVertical
        end
        object b2_rngVerticalSteps: TDaisyRange
          Left = 740
          Top = 40
          Width = 44
          Height = 240
          Cursor = crHandPoint
          Variant = dvSuccess
          TabOrder = 16
          TabStop = True
          Max = 100.000000000000000000
          Value = 40.000000000000000000
          Step = 20.000000000000000000
          Orientation = roVertical
          TickCount = 6
        end
      end
      object tabRating: TDaisyTabSheet
        TabOrder = 6
        Caption = 'Rating'
        object b2_lblRating: TLabel
          Left = 16
          Top = 8
          Width = 50
          Height = 21
          Caption = 'Rating'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object b2_lblRatingValue: TLabel
          Left = 16
          Top = 288
          Width = 63
          Height = 15
          Caption = 'Rating: 3 / 5'
        end
        object b2_ratDefault: TDaisyRating
          Left = 16
          Top = 40
          Width = 120
          Height = 24
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          Value = 3.000000000000000000
          OnChange = b2_RatingChange
        end
        object b2_ratHalf: TDaisyRating
          Left = 16
          Top = 80
          Width = 120
          Height = 24
          Cursor = crHandPoint
          TabOrder = 1
          TabStop = True
          Value = 2.500000000000000000
          AllowHalf = True
        end
        object b2_ratHeart: TDaisyRating
          Left = 16
          Top = 120
          Width = 136
          Height = 24
          Cursor = crHandPoint
          Variant = dvError
          TabOrder = 2
          TabStop = True
          Value = 4.000000000000000000
          Shape = rsHeart
        end
        object b2_ratReadOnly: TDaisyRating
          Left = 16
          Top = 160
          Width = 120
          Height = 24
          TabOrder = 3
          TabStop = True
          Value = 4.000000000000000000
          ReadOnly = True
        end
        object b2_ratMulti: TDaisyRating
          Left = 16
          Top = 200
          Width = 120
          Height = 24
          Cursor = crHandPoint
          TabOrder = 4
          TabStop = True
          Value = 3.000000000000000000
          Shape = rsStar
          MultiColor = True
        end
        object b2_ratClear: TDaisyRating
          Left = 16
          Top = 240
          Width = 120
          Height = 24
          Cursor = crHandPoint
          TabOrder = 5
          TabStop = True
          Value = 2.000000000000000000
          AllowClear = True
        end
        object b2_ratXS: TDaisyRating
          Left = 340
          Top = 40
          Width = 80
          Height = 16
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXS
          TabOrder = 6
          TabStop = True
          Value = 3.000000000000000000
        end
        object b2_ratSM: TDaisyRating
          Left = 340
          Top = 72
          Width = 100
          Height = 20
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzSM
          TabOrder = 7
          TabStop = True
          Value = 3.000000000000000000
        end
        object b2_ratMD: TDaisyRating
          Left = 340
          Top = 108
          Width = 120
          Height = 24
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 8
          TabStop = True
          Value = 3.000000000000000000
        end
        object b2_ratLG: TDaisyRating
          Left = 340
          Top = 148
          Width = 140
          Height = 28
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzLG
          TabOrder = 9
          TabStop = True
          Value = 3.000000000000000000
        end
        object b2_ratXL: TDaisyRating
          Left = 340
          Top = 192
          Width = 160
          Height = 32
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXL
          TabOrder = 10
          TabStop = True
          Value = 3.000000000000000000
        end
        object b2_ratThree: TDaisyRating
          Left = 640
          Top = 40
          Width = 72
          Height = 24
          Cursor = crHandPoint
          TabOrder = 11
          TabStop = True
          Value = 2.000000000000000000
          Count = 3
        end
        object b2_ratTen: TDaisyRating
          Left = 640
          Top = 80
          Width = 276
          Height = 24
          Cursor = crHandPoint
          Variant = dvSecondary
          TabOrder = 12
          TabStop = True
          Value = 7.000000000000000000
          Count = 10
          Shape = rsHeart
        end
      end
      object tabSelect: TDaisyTabSheet
        TabOrder = 7
        Caption = 'Select'
        object b5_selBasic: TDaisySelect
          Left = 24
          Top = 16
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 0
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
        end
        object b5_selGhost: TDaisySelect
          Left = 230
          Top = 16
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 1
          TabStop = True
          Style = dsGhost
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
        end
        object b5_selLegend: TDaisySelect
          Left = 436
          Top = 16
          Width = 190
          Height = 86
          Hint = 'Pick the best one'
          TabOrder = 2
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
          Legend = 'Browsers'
        end
        object b5_selBefore: TDaisySelect
          Left = 642
          Top = 16
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 3
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
          LabelText = 'Type'
          LabelMode = slmBefore
        end
        object b5_selAfter: TDaisySelect
          Left = 848
          Top = 16
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 4
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
          LabelText = 'Colour'
          LabelMode = slmAfter
        end
        object b5_selFloating: TDaisySelect
          Left = 1054
          Top = 24
          Width = 190
          Height = 48
          Hint = ''
          TabOrder = 5
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Pick one'
          LabelText = 'Colour'
          LabelMode = slmFloating
        end
        object b5_selXs: TDaisySelect
          Left = 24
          Top = 116
          Width = 190
          Height = 24
          Hint = ''
          SizeKind = dzXS
          TabOrder = 6
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Extra small'
        end
        object b5_selSm: TDaisySelect
          Left = 230
          Top = 116
          Width = 190
          Height = 32
          Hint = ''
          SizeKind = dzSM
          TabOrder = 7
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Small'
        end
        object b5_selMd: TDaisySelect
          Left = 436
          Top = 116
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 8
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Medium'
        end
        object b5_selLg: TDaisySelect
          Left = 642
          Top = 116
          Width = 190
          Height = 48
          Hint = ''
          SizeKind = dzLG
          TabOrder = 9
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Large'
        end
        object b5_selXl: TDaisySelect
          Left = 848
          Top = 116
          Width = 190
          Height = 56
          Hint = ''
          SizeKind = dzXL
          TabOrder = 10
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Extra large'
        end
        object b5_selPrimary: TDaisySelect
          Left = 24
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvPrimary
          TabOrder = 11
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Primary'
        end
        object b5_selSecondary: TDaisySelect
          Left = 230
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvSecondary
          TabOrder = 12
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Secondary'
        end
        object b5_selAccent: TDaisySelect
          Left = 436
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvAccent
          TabOrder = 13
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Accent'
        end
        object b5_selInfo: TDaisySelect
          Left = 642
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvInfo
          TabOrder = 14
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Info'
        end
        object b5_selSuccess: TDaisySelect
          Left = 848
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvSuccess
          TabOrder = 15
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Success'
        end
        object b5_selWarning: TDaisySelect
          Left = 1054
          Top = 196
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvWarning
          TabOrder = 16
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Warning'
        end
        object b5_selError: TDaisySelect
          Left = 24
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvError
          TabOrder = 17
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Error'
        end
        object b5_selDisabled: TDaisySelect
          Left = 230
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          Enabled = False
          TabOrder = 18
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Disabled'
        end
        object b5_selEmoji: TDaisySelect
          Left = 436
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 19
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'With emoji'
          Emoji = #55356#57256
        end
        object b5_selSvg: TDaisySelect
          Left = 642
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 20
          TabStop = True
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'With SVG'
          SVG.Strings = (
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" '
            'fill="none" stroke="currentColor" stroke-width="2">'
            '<path d="M9 12a3 3 0 1 0 6 0a3 3 0 0 0 -6 0"/>'
            '</svg>')
        end
        object b5_selSoft: TDaisySelect
          Left = 848
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          Variant = dvPrimary
          TabOrder = 21
          TabStop = True
          Style = dsSoft
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Soft'
        end
        object b5_selDash: TDaisySelect
          Left = 1054
          Top = 252
          Width = 190
          Height = 40
          Hint = ''
          TabOrder = 22
          TabStop = True
          Style = dsDash
          Items.Strings = (
            'Crimson'
            'Amber'
            'Emerald'
            'Azure')
          Placeholder = 'Dashed'
        end
        object selEmojiOnly: TDaisySelect
          Left = 24
          Top = 332
          Width = 190
          Height = 94
          SizeKind = dzLG
          TabOrder = 23
          TabStop = True
          Items.Strings = (
            #55357#56832
            #55356#57177
            #55357#56960
            #55356#57225
            #55356#57119
            #55357#56369
            #55356#57166
            #55356#57256)
          ItemIndex = 0
          Legend = 'Colour emoji only'
          Hint = 'Emoji in Items; no captions'
          DropDownRows = 5
          OnChange = ImageSelectChange
        end
        object selSVGOnly: TDaisySelect
          Left = 230
          Top = 332
          Width = 190
          Height = 94
          SizeKind = dzLG
          TabOrder = 24
          TabStop = True
          SVGItems = <
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10" fill="#f59e0b"/>'
                '<circle cx="9" cy="10" r="1.2" fill="#422006"/>'
                '<circle cx="15" cy="10" r="1.2" fill="#422006"/>'
                '<path d="M7 14 Q12 20 17 14" fill="none" stroke="#422006" stroke-width="2"/></svg>')
            end
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><rect x="2" y="2" width="20" height="20" rx="4" fill="#10b981"/>'
                '<path d="M6 12 L10 16 L18 8" fill="none" stroke="#ffffff" stroke-width="3"/></svg>')
            end
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><path d="M12 1 L23 21 H1 Z" fill="#8b5cf6"/>'
                '<circle cx="12" cy="16" r="2" fill="#ffffff"/></svg>')
            end>
          ItemIndex = 0
          Legend = 'SVG images only'
          Hint = 'Edit the SVGItems collection'
          OnChange = ImageSelectChange
        end
        object selSVGCaption: TDaisySelect
          Left = 436
          Top = 332
          Width = 270
          Height = 94
          SizeKind = dzLG
          TabOrder = 25
          TabStop = True
          Items.Strings = (
            'Ready'
            'In progress'
            'Needs attention')
          SVGItems = <
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10" fill="#10b981"/>'
                '<path d="M6 12 L10 16 L18 8" fill="none" stroke="#ffffff" stroke-width="3"/></svg>')
            end
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10" fill="#3b82f6"/>'
                '<path d="M12 5 V12 L17 15" fill="none" stroke="#ffffff" stroke-width="2"/></svg>')
            end
            item
              SVG.Strings = (
                '<svg viewBox="0 0 24 24"><path d="M12 1 L23 21 H1 Z" fill="#f59e0b"/>'
                '<path d="M12 7 V13 M12 16 V18" fill="none" stroke="#422006" stroke-width="2"/></svg>')
            end>
          ItemIndex = 0
          Legend = 'SVG with optional captions'
          Hint = 'Items and SVGItems share indexes'
          OnChange = ImageSelectChange
        end
        object lblImageSelectHelp: TDaisyLabel
          Left = 24
          Top = 456
          Width = 1220
          Height = 44
          TabOrder = 26
          Caption = 'Image choices work with the mouse, arrow keys and Enter. Try Light / Dark and RTL using the controls above.'
          AutoFit = False
        end
      end
      object tabTextarea: TDaisyTabSheet
        TabOrder = 8
        Caption = 'Text area'
        object ed_taBasic: TDaisyTextArea
          Left = 24
          Top = 12
          Width = 380
          Height = 112
          Cursor = crIBeam
          TabOrder = 0
          TabStop = True
          Text = ''
          Placeholder = 'Bio'
        end
        object ed_taLong: TDaisyTextArea
          Left = 424
          Top = 12
          Width = 380
          Height = 112
          Cursor = crIBeam
          Variant = dvPrimary
          TabOrder = 1
          TabStop = True
          Text =
            'Line 1 - scroll me'#13#10'Line 2'#13#10'Line 3'#13#10'Line 4'#13#10'Line 5'#13#10'Line 6'#13#10'Line' +
            ' 7'#13#10'Line 8 '#55357#56832#13#10'Line 9'#13#10'Line 10'
        end
        object ed_taGhost: TDaisyTextArea
          Left = 824
          Top = 12
          Width = 380
          Height = 112
          Cursor = crIBeam
          Style = dsGhost
          TabOrder = 2
          TabStop = True
          Text = ''
          Placeholder = 'Ghost text area'
        end
      end
      object tabTextinput: TDaisyTabSheet
        TabOrder = 9
        Caption = 'Text input'
        object ed_tiBasic: TDaisyTextInput
          Left = 24
          Top = 12
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 0
          TabStop = True
          Text = ''
          Placeholder = 'Type here'
        end
        object ed_tiGhost: TDaisyTextInput
          Left = 324
          Top = 12
          Width = 280
          Height = 40
          Cursor = crIBeam
          Style = dsGhost
          TabOrder = 1
          TabStop = True
          Text = ''
          Placeholder = 'Ghost'
        end
        object ed_tiPrimary: TDaisyTextInput
          Left = 624
          Top = 12
          Width = 280
          Height = 40
          Cursor = crIBeam
          Variant = dvPrimary
          TabOrder = 2
          TabStop = True
          Text = ''
          Placeholder = 'Primary'
        end
        object ed_tiDisabled: TDaisyTextInput
          Left = 924
          Top = 12
          Width = 280
          Height = 40
          Cursor = crIBeam
          Enabled = False
          TabOrder = 3
          TabStop = True
          Text = ''
          Placeholder = 'Disabled'
        end
        object ed_tiSearch: TDaisyTextInput
          Left = 24
          Top = 68
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 4
          TabStop = True
          Text = ''
          Placeholder = 'Search'
          StartSVG.Strings = (

              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
              'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
              'le cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
        end
        object ed_tiEmoji: TDaisyTextInput
          Left = 324
          Top = 68
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 5
          TabStop = True
          Text = 'Emoji '#55357#56832#55357#56960
          StartEmoji = #55357#56589
        end
        object ed_tiPassword: TDaisyTextInput
          Left = 624
          Top = 68
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 6
          TabStop = True
          Text = 'secret'
          Placeholder = 'Password'
          PasswordChar = '*'
          StartSVG.Strings = (

              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
              'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
              'le cx="8" cy="15" r="4"/><path d="M10.85 12.15l8.15 -8.15"/><pat' +
              'h d="M15 8l3 3"/></svg>')
        end
        object ed_tiEmail: TDaisyTextInput
          Left = 924
          Top = 68
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 7
          TabStop = True
          Text = ''
          Placeholder = 'Email'
          EndSVG.Strings = (
            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">'
            '<rect x="3" y="5" width="18" height="14" rx="2"/>'
            '<path d="M4 7l8 6 8 -6"/></svg>')
        end
        object ed_tiXs: TDaisyTextInput
          Left = 24
          Top = 124
          Width = 200
          Height = 24
          Cursor = crIBeam
          SizeKind = dzXS
          TabOrder = 8
          TabStop = True
          Text = ''
          Placeholder = 'Xsmall'
        end
        object ed_tiSm: TDaisyTextInput
          Left = 244
          Top = 124
          Width = 200
          Height = 32
          Cursor = crIBeam
          SizeKind = dzSM
          TabOrder = 9
          TabStop = True
          Text = ''
          Placeholder = 'Small'
        end
        object ed_tiMd: TDaisyTextInput
          Left = 464
          Top = 124
          Width = 200
          Height = 40
          Cursor = crIBeam
          TabOrder = 10
          TabStop = True
          Text = ''
          Placeholder = 'Medium'
        end
        object ed_tiLg: TDaisyTextInput
          Left = 684
          Top = 124
          Width = 240
          Height = 48
          Cursor = crIBeam
          SizeKind = dzLG
          TabOrder = 11
          TabStop = True
          Text = ''
          Placeholder = 'Large'
        end
        object ed_tiXl: TDaisyTextInput
          Left = 944
          Top = 124
          Width = 260
          Height = 56
          Cursor = crIBeam
          SizeKind = dzXL
          TabOrder = 12
          TabStop = True
          Text = ''
          Placeholder = 'Xlarge'
        end
        object ed_tiLegend: TDaisyTextInput
          Left = 24
          Top = 204
          Width = 280
          Height = 90
          Cursor = crIBeam
          TabOrder = 13
          TabStop = True
          Text = ''
          Placeholder = 'Type here'
          Legend = 'Your name'
          HelperText = 'Optional'
        end
        object ed_tiFloating: TDaisyTextInput
          Left = 324
          Top = 212
          Width = 280
          Height = 48
          Cursor = crIBeam
          TabOrder = 14
          TabStop = True
          Text = ''
          Placeholder = 'mail@site.com'
          LabelText = 'Email'
          LabelMode = ilmFloating
        end
        object ed_tiBefore: TDaisyTextInput
          Left = 624
          Top = 212
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 15
          TabStop = True
          Text = ''
          Placeholder = 'URL'
          LabelText = 'https://'
          LabelMode = ilmBefore
        end
        object ed_tiAfter: TDaisyTextInput
          Left = 924
          Top = 212
          Width = 280
          Height = 40
          Cursor = crIBeam
          TabOrder = 16
          TabStop = True
          Text = ''
          Placeholder = 'domain'
          LabelText = '.com'
          LabelMode = ilmAfter
        end
        object ed_tiSuccess: TDaisyTextInput
          Left = 24
          Top = 316
          Width = 280
          Height = 40
          Cursor = crIBeam
          Variant = dvSuccess
          TabOrder = 17
          TabStop = True
          Text = ''
          Placeholder = 'Success'
        end
        object ed_tiWarning: TDaisyTextInput
          Left = 324
          Top = 316
          Width = 280
          Height = 40
          Cursor = crIBeam
          Variant = dvWarning
          TabOrder = 18
          TabStop = True
          Text = ''
          Placeholder = 'Warning'
        end
        object ed_tiError: TDaisyTextInput
          Left = 624
          Top = 316
          Width = 280
          Height = 40
          Cursor = crIBeam
          Variant = dvError
          TabOrder = 19
          TabStop = True
          Text = ''
          Placeholder = 'Error'
        end
        object ed_tiSoft: TDaisyTextInput
          Left = 924
          Top = 316
          Width = 280
          Height = 40
          Cursor = crIBeam
          Variant = dvSecondary
          Style = dsSoft
          TabOrder = 20
          TabStop = True
          Text = ''
          Placeholder = 'Soft'
        end
      end
      object tabToggle: TDaisyTabSheet
        TabOrder = 10
        Caption = 'Toggle'
        object ed_tgBasic: TDaisyToggle
          Left = 24
          Top = 12
          Width = 101
          Height = 30
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          Caption = 'Toggle'
        end
        object ed_tgChecked: TDaisyToggle
          Left = 150
          Top = 12
          Width = 112
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 1
          TabStop = True
          Checked = True
          Caption = 'Checked'
        end
        object ed_tgDisabled: TDaisyToggle
          Left = 290
          Top = 12
          Width = 112
          Height = 30
          Cursor = crHandPoint
          Enabled = False
          TabOrder = 2
          TabStop = True
          Caption = 'Disabled'
        end
        object ed_tgDisabledOn: TDaisyToggle
          Left = 430
          Top = 12
          Width = 132
          Height = 30
          Cursor = crHandPoint
          Enabled = False
          TabOrder = 3
          TabStop = True
          Checked = True
          Caption = 'Disabled on'
        end
        object ed_tgIcons: TDaisyToggle
          Left = 590
          Top = 12
          Width = 124
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          TabOrder = 4
          TabStop = True
          Checked = True
          Caption = 'With icons'
          ShowIcons = True
        end
        object ed_tgXs: TDaisyToggle
          Left = 24
          Top = 60
          Width = 34
          Height = 22
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXS
          TabOrder = 5
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgSm: TDaisyToggle
          Left = 110
          Top = 60
          Width = 42
          Height = 26
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzSM
          TabOrder = 6
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgMd: TDaisyToggle
          Left = 200
          Top = 60
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 7
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgLg: TDaisyToggle
          Left = 300
          Top = 60
          Width = 58
          Height = 34
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzLG
          TabOrder = 8
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgXl: TDaisyToggle
          Left = 410
          Top = 60
          Width = 66
          Height = 38
          Cursor = crHandPoint
          Variant = dvPrimary
          SizeKind = dzXL
          TabOrder = 9
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgNeutral: TDaisyToggle
          Left = 24
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvNeutral
          TabOrder = 10
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgPrimary: TDaisyToggle
          Left = 110
          Top = 104
          Width = 150
          Height = 30
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 11
          TabStop = True
          Action = ed_actPrimaryToggle
          Checked = True
          Caption = 'Primary toggle'
        end
        object ed_tgSecondary: TDaisyToggle
          Left = 286
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvSecondary
          TabOrder = 12
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgAccent: TDaisyToggle
          Left = 372
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvAccent
          TabOrder = 13
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgInfo: TDaisyToggle
          Left = 458
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvInfo
          TabOrder = 14
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgSuccess: TDaisyToggle
          Left = 544
          Top = 104
          Width = 149
          Height = 30
          Cursor = crHandPoint
          Variant = dvSuccess
          TabOrder = 15
          TabStop = True
          Action = ed_actSuccessToggle
          Checked = True
          Caption = 'Success toggle'
        end
        object ed_tgWarning: TDaisyToggle
          Left = 720
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvWarning
          TabOrder = 16
          TabStop = True
          Checked = True
          Caption = ''
        end
        object ed_tgError: TDaisyToggle
          Left = 806
          Top = 104
          Width = 50
          Height = 30
          Cursor = crHandPoint
          Variant = dvError
          TabOrder = 17
          TabStop = True
          Checked = True
          Caption = ''
        end
      end
  end
  object demoActions: TActionList
    Left = 1200
    Top = 16
      object ed_actPrimaryToggle: TAction
        Caption = 'Primary toggle'
        Checked = True
        OnExecute = ed_ToggleActionExecute
      end
      object ed_actSuccessToggle: TAction
        Caption = 'Success toggle'
        Checked = True
        OnExecute = ed_ToggleActionExecute
      end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
