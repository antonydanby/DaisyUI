object UseCaseForm: TUseCaseForm
  Left = 0
  Top = 0
  Caption = 'FeatureDemo-Schedule-VCL'
  ClientHeight = 900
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
      Top = 18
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
      AutoFit = False
      OnChange = ThemeSelectChange
    end
    object BaseColourSelect: TDaisySelect
      Left = 270
      Top = 18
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
      Height = 32
      TabOrder = 4
      Caption = 
        'Schedule / Interactive local sample. Change theme or select anot' +
        'her tab.'
      AutoFit = False
      Muted = True
    end
  end
  object pcMain: TDaisyPageControl
    Left = 0
    Top = 108
    Width = 1360
    Height = 792
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -14
    Font.Name = 'Segoe UI'
    Font.Style = []
    TabOrder = 1
    TabStop = True
    ActivePageIndex = 0
    object tabAgenda: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 0
      Caption = 'Conference agenda'
      object pnlEvent: TDaisyPanel
        Left = 16
        Top = 16
        Width = 1326
        Height = 94
        Variant = dvPrimary
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 0
        Style = dsSoft
        object lblEventTitle: TDaisyLabel
          Left = 24
          Top = 12
          Width = 900
          Height = 34
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Daisy Developer Days'
          AutoFit = False
        end
        object lblEventNote: TDaisyLabel
          Left = 24
          Top = 54
          Width = 1000
          Height = 28
          TabOrder = 1
          Caption = 
            '1-3 December 2026  /  A sample hybrid conference for desktop dev' +
            'elopers'
          AutoFit = False
          Muted = True
        end
        object bdgEvent: TDaisyBadge
          Left = 1100
          Top = 32
          Width = 198
          Height = 24
          Variant = dvPrimary
          TabOrder = 2
          Style = dsSoft
          Caption = 'HYBRID EVENT'
          AutoWidth = False
        end
      end
      object calAgenda: TDaisyCalendar
        Left = 16
        Top = 132
        Width = 300
        Height = 326
        TabOrder = 1
        TabStop = True
        SelectedDate = 46357.000000000000000000
        OnChange = CalendarChange
      end
      object btnDay1: TDaisyButton
        Tag = 1
        Left = 16
        Top = 480
        Width = 92
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 2
        TabStop = True
        OnClick = DayClick
        Style = dsOutline
        Caption = 'Day 1'
      end
      object btnDay2: TDaisyButton
        Tag = 2
        Left = 120
        Top = 480
        Width = 92
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 3
        TabStop = True
        OnClick = DayClick
        Style = dsOutline
        Caption = 'Day 2'
      end
      object btnDay3: TDaisyButton
        Tag = 3
        Left = 224
        Top = 480
        Width = 92
        Height = 40
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 4
        TabStop = True
        OnClick = DayClick
        Style = dsOutline
        Caption = 'Day 3'
      end
      object alertAgenda: TDaisyAlert
        Left = 16
        Top = 550
        Width = 300
        Height = 142
        Variant = dvInfo
        TabOrder = 5
        Style = dsSoft
        Caption = 
          'Select 1, 2 or 3 December. Add sessions to your personal schedul' +
          'e.'
      end
      object lblAgendaDay: TDaisyLabel
        Left = 340
        Top = 128
        Width = 990
        Height = 34
        SizeKind = dzXL
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 6
        Caption = 'Tuesday, 1 December'
        AutoFit = False
      end
      object pnlSession0: TDaisyPanel
        Left = 336
        Top = 180
        Width = 1006
        Height = 156
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 7
        Style = dsOutline
        object bdgSessionTime0: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 24
          Variant = dvPrimary
          TabOrder = 0
          Style = dsSoft
          Caption = '09:00 - 09:45'
          AutoWidth = False
        end
        object lblSessionTitle0: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Designing native experiences'
          AutoFit = False
        end
        object lblSessionSpeaker0: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Alex Rivera / Main stage'
          AutoFit = False
          Muted = True
        end
        object lblSessionDesc0: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 
            'Practical patterns for accessible, theme-aware desktop applicati' +
            'ons.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSave0: TDaisyButton
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SaveSessionClick
          Caption = 'Add to schedule'
        end
      end
      object pnlSession1: TDaisyPanel
        Left = 336
        Top = 356
        Width = 1006
        Height = 156
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 8
        Style = dsOutline
        object bdgSessionTime1: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 24
          Variant = dvPrimary
          TabOrder = 0
          Style = dsSoft
          Caption = '10:15 - 11:00'
          AutoWidth = False
        end
        object lblSessionTitle1: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Data stories that make sense'
          AutoFit = False
        end
        object lblSessionSpeaker1: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Jordan Lee / Studio A'
          AutoFit = False
          Muted = True
        end
        object lblSessionDesc1: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 'Turn charts, lists and tables into a clear product narrative.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSave1: TDaisyButton
          Tag = 1
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SaveSessionClick
          Caption = 'Add to schedule'
        end
      end
      object pnlSession2: TDaisyPanel
        Left = 336
        Top = 532
        Width = 1006
        Height = 156
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 9
        Style = dsOutline
        object bdgSessionTime2: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 24
          Variant = dvPrimary
          TabOrder = 0
          Style = dsSoft
          Caption = '11:30 - 12:15'
          AutoWidth = False
        end
        object lblSessionTitle2: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'From prototype to production'
          AutoFit = False
        end
        object lblSessionSpeaker2: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Sam Patel / Main stage'
          AutoFit = False
          Muted = True
        end
        object lblSessionDesc2: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 'Keep your forms editable while building a polished workflow.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSave2: TDaisyButton
          Tag = 2
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SaveSessionClick
          Caption = 'Add to schedule'
        end
      end
    end
    object tabSaved: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 1
      Caption = 'My schedule'
      object lblSavedTitle: TDaisyLabel
        Left = 20
        Top = 16
        Width = 1150
        Height = 36
        SizeKind = dzXL
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 0
        Caption = 'Your conference, your way.'
        AutoFit = False
      end
      object lblSavedNote: TDaisyLabel
        Left = 20
        Top = 62
        Width = 1300
        Height = 30
        TabOrder = 1
        Caption = 
          'Two sessions are saved initially. Add or remove more from the ag' +
          'enda; changes stay in memory.'
        AutoFit = False
        Muted = True
      end
      object scrollSaved: TDaisyScrollBox
        Left = 16
        Top = 124
        Width = 936
        Height = 456
        TabOrder = 2
        TabStop = True
        Bordered = False
        object listSaved: TDaisyList
          Left = 0
          Top = 0
          Width = 934
          Height = 184
          Align = alTop
          TabOrder = 0
          Items = <
            item
              Title = 'Designing native experiences'
              Subtitle = '1 Dec / 09:00 - 09:45'
              Description = 'Alex Rivera / Main stage'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'A better onboarding journey'
              Subtitle = '2 Dec / 09:00 - 09:45'
              Description = 'Jordan Lee / Main stage'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end>
          Header = 'MY SAVED SESSIONS'
          UppercaseSubtitle = False
        end
      end
      object pnlScheduleSummary: TDaisyPanel
        Left = 976
        Top = 124
        Width = 366
        Height = 456
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 3
        Style = dsSoft
        object lblScheduleSummary: TDaisyLabel
          Left = 24
          Top = 20
          Width = 320
          Height = 34
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Your event pass'
          AutoFit = False
        end
        object radSaved: TDaisyRadialProgress
          Left = 92
          Top = 86
          Width = 180
          Height = 180
          Variant = dvPrimary
          TabOrder = 1
          Max = 9.000000000000000000
          Value = 2.000000000000000000
          DisplayText = '2 / 9'
        end
        object lblSavedCount: TDaisyLabel
          Left = 24
          Top = 292
          Width = 320
          Height = 34
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 2
          Caption = '2 sessions saved'
          AutoFit = False
        end
        object btnBrowseAgenda: TDaisyButton
          Left = 24
          Top = 364
          Width = 318
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 3
          TabStop = True
          OnClick = BrowseAgendaClick
          Caption = 'Browse agenda'
        end
      end
      object lblNoSaved: TDaisyLabel
        Left = 40
        Top = 236
        Width = 850
        Height = 90
        SizeKind = dzLG
        TabOrder = 4
        Visible = False
        Caption = 
          'Your schedule is empty. Choose sessions on the Conference agenda' +
          ' tab.'
        WordWrap = True
        AutoFit = False
        Muted = True
      end
      object alertSaved: TDaisyAlert
        Left = 16
        Top = 612
        Width = 1326
        Height = 80
        Variant = dvInfo
        TabOrder = 5
        Style = dsSoft
        Caption = 
          'This planner is a local demo. It does not book tickets or send c' +
          'alendar invitations.'
      end
    end
    object tabSpeakers: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 2
      Caption = 'Speakers'
      object lblSpeakers: TDaisyLabel
        Left = 20
        Top = 16
        Width = 1250
        Height = 36
        SizeKind = dzXL
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 0
        Caption = 'Meet the speakers'
        AutoFit = False
      end
      object pnlSpeaker0: TDaisyPanel
        Left = 16
        Top = 96
        Width = 430
        Height = 514
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 1
        Style = dsOutline
        object pnlAvatar0: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          Variant = dvPrimary
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 0
          Style = dsSoft
          object lblInitials0: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            SizeKind = dzXL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'AR'
            Alignment = taCenter
            AutoFit = False
          end
        end
        object lblSpeakerName0: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Alex Rivera'
          AutoFit = False
        end
        object bdgSpeakerRole0: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 24
          Variant = dvPrimary
          TabOrder = 2
          Style = dsSoft
          Caption = 'Product design'
          AutoWidth = False
        end
        object lblSpeakerBio0: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          SizeKind = dzLG
          TabOrder = 3
          Caption = 
            'Designing thoughtful tools for people, with accessibility and cl' +
            'arity at their heart.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSpeaker0: TDaisyButton
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SpeakerClick
          Caption = 'View a session'
        end
      end
      object pnlSpeaker1: TDaisyPanel
        Left = 464
        Top = 96
        Width = 430
        Height = 514
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 2
        Style = dsOutline
        object pnlAvatar1: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          Variant = dvSecondary
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 0
          Style = dsSoft
          object lblInitials1: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            SizeKind = dzXL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'JL'
            Alignment = taCenter
            AutoFit = False
          end
        end
        object lblSpeakerName1: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Jordan Lee'
          AutoFit = False
        end
        object bdgSpeakerRole1: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 24
          Variant = dvSecondary
          TabOrder = 2
          Style = dsSoft
          Caption = 'Data & storytelling'
          AutoWidth = False
        end
        object lblSpeakerBio1: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          SizeKind = dzLG
          TabOrder = 3
          Caption = 
            'Turning complex information into visual stories that help teams ' +
            'make better decisions.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSpeaker1: TDaisyButton
          Tag = 1
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SpeakerClick
          Caption = 'View a session'
        end
      end
      object pnlSpeaker2: TDaisyPanel
        Left = 912
        Top = 96
        Width = 430
        Height = 514
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 3
        Style = dsOutline
        object pnlAvatar2: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          Variant = dvAccent
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 0
          Style = dsSoft
          object lblInitials2: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            SizeKind = dzXL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'SP'
            Alignment = taCenter
            AutoFit = False
          end
        end
        object lblSpeakerName2: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Sam Patel'
          AutoFit = False
        end
        object bdgSpeakerRole2: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 24
          Variant = dvAccent
          TabOrder = 2
          Style = dsSoft
          Caption = 'Desktop engineering'
          AutoWidth = False
        end
        object lblSpeakerBio2: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          SizeKind = dzLG
          TabOrder = 3
          Caption = 
            'Building reliable native applications and practical, reusable co' +
            'mponent libraries.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object btnSpeaker2: TDaisyButton
          Tag = 2
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SpeakerClick
          Caption = 'View a session'
        end
      end
      object alertSpeakers: TDaisyAlert
        Left = 16
        Top = 646
        Width = 1326
        Height = 76
        Variant = dvInfo
        TabOrder = 4
        Style = dsSoft
        Caption = 
          'Sample people and sessions. Use the calendar, day buttons and se' +
          'ssion bookmarks to explore.'
      end
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1168
    Top = 24
  end
end
