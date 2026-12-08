object UseCaseForm: TUseCaseForm
  Caption = 'FeatureDemo-Schedule-VCL'
  ClientHeight = 900
  ClientWidth = 1360
  Font.Name = 'Segoe UI'
  Font.Height = -12
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  object header: TDaisyPanel
    Left = 0
    Top = 0
    Width = 1360
    Height = 108
    TabOrder = 0
    Align = alTop
    CornerRadius = 0
    ShadowSize = 0
    Style = dsGhost
    object selTheme: TDaisySelect
      Left = 24
      Top = 18
      Width = 300
      Height = 40
      TabOrder = 0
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
      AutoFit = False
      TabStop = True
    end
    object chkTitleBar: TDaisyCheckBox
      Left = 360
      Top = 20
      Width = 220
      Height = 40
      TabOrder = 1
      Caption = 'Themed title bar'
      Checked = True
      OnChange = TitleBarChange
      TabStop = True
    end
    object themeCtl: TDaisyThemeController
      Left = 620
      Top = 20
      Width = 210
      Height = 40
      TabOrder = 2
      Caption = 'Light / Dark'
      UncheckedTheme = dtLight
      CheckedTheme = dtDark
      OnChange = ThemeControllerChange
      TabStop = True
    end
    object chkRTL: TDaisyCheckBox
      Left = 900
      Top = 20
      Width = 190
      Height = 40
      TabOrder = 3
      Caption = 'Right to Left'
      OnChange = RTLChange
      TabStop = True
    end
    object lblStatusLine: TDaisyLabel
      Left = 24
      Top = 68
      Width = 1280
      Height = 32
      TabOrder = 4
      Caption = 'Schedule / Interactive local sample. Change theme or select another tab.'
      AutoFit = False
      SizeKind = dzMD
      Muted = True
    end
  end
  object pcMain: TDaisyPageControl
    Left = 0
    Top = 108
    Width = 1360
    Height = 792
    TabOrder = 1
    Font.Name = 'Segoe UI'
    Font.Height = -14
    Align = alClient
    ActivePageIndex = 0
    TabStyle = dtsBorder
    object tabAgenda: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 0
      Caption = 'Conference agenda'
      object pnlEvent: TDaisyPanel
        Left = 16
        Top = 16
        Width = 1326
        Height = 94
        TabOrder = 0
        Style = dsSoft
        Variant = dvPrimary
        CornerRadius = 12
        ShadowSize = 0
        object lblEventTitle: TDaisyLabel
          Left = 24
          Top = 12
          Width = 900
          Height = 34
          TabOrder = 0
          Caption = 'Daisy Developer Days'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object lblEventNote: TDaisyLabel
          Left = 24
          Top = 54
          Width = 1000
          Height = 28
          TabOrder = 1
          Caption = '1-3 December 2026  /  A sample hybrid conference for desktop developers'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object bdgEvent: TDaisyBadge
          Left = 1100
          Top = 32
          Width = 198
          Height = 28
          TabOrder = 2
          Caption = 'HYBRID EVENT'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
      end
      object calAgenda: TDaisyCalendar
        Left = 16
        Top = 132
        Width = 300
        Height = 326
        TabOrder = 1
        SelectedDate = 46357
        OnChange = CalendarChange
      end
      object btnDay1: TDaisyButton
        Left = 16
        Top = 480
        Width = 92
        Height = 40
        TabOrder = 2
        Caption = 'Day 1'
        OnClick = DayClick
        Variant = dvPrimary
        Style = dsOutline
        Tag = 1
        TabStop = True
      end
      object btnDay2: TDaisyButton
        Left = 120
        Top = 480
        Width = 92
        Height = 40
        TabOrder = 3
        Caption = 'Day 2'
        OnClick = DayClick
        Variant = dvPrimary
        Style = dsOutline
        Tag = 2
        TabStop = True
      end
      object btnDay3: TDaisyButton
        Left = 224
        Top = 480
        Width = 92
        Height = 40
        TabOrder = 4
        Caption = 'Day 3'
        OnClick = DayClick
        Variant = dvPrimary
        Style = dsOutline
        Tag = 3
        TabStop = True
      end
      object alertAgenda: TDaisyAlert
        Left = 16
        Top = 550
        Width = 300
        Height = 142
        TabOrder = 5
        Caption = 'Select 1, 2 or 3 December. Add sessions to your personal schedule.'
        Variant = dvInfo
        Style = dsSoft
      end
      object lblAgendaDay: TDaisyLabel
        Left = 340
        Top = 128
        Width = 990
        Height = 34
        TabOrder = 6
        Caption = 'Tuesday, 1 December'
        AutoFit = False
        SizeKind = dzXL
        Muted = False
        Font.Style = [fsBold]
      end
      object pnlSession0: TDaisyPanel
        Left = 336
        Top = 180
        Width = 1006
        Height = 156
        TabOrder = 7
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object bdgSessionTime0: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 28
          TabOrder = 0
          Caption = '09:00 - 09:45'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblSessionTitle0: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          TabOrder = 1
          Caption = 'Designing native experiences'
          AutoFit = False
          SizeKind = dzLG
          Muted = False
          Font.Style = [fsBold]
        end
        object lblSessionSpeaker0: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Alex Rivera / Main stage'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object lblSessionDesc0: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 'Practical patterns for accessible, theme-aware desktop applications.'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
          WordWrap = True
        end
        object btnSave0: TDaisyButton
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          TabOrder = 4
          Caption = 'Add to schedule'
          OnClick = SaveSessionClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
      end
      object pnlSession1: TDaisyPanel
        Left = 336
        Top = 356
        Width = 1006
        Height = 156
        TabOrder = 8
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object bdgSessionTime1: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 28
          TabOrder = 0
          Caption = '10:15 - 11:00'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblSessionTitle1: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          TabOrder = 1
          Caption = 'Data stories that make sense'
          AutoFit = False
          SizeKind = dzLG
          Muted = False
          Font.Style = [fsBold]
        end
        object lblSessionSpeaker1: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Jordan Lee / Studio A'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object lblSessionDesc1: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 'Turn charts, lists and tables into a clear product narrative.'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
          WordWrap = True
        end
        object btnSave1: TDaisyButton
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          TabOrder = 4
          Caption = 'Add to schedule'
          OnClick = SaveSessionClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 1
          TabStop = True
        end
      end
      object pnlSession2: TDaisyPanel
        Left = 336
        Top = 532
        Width = 1006
        Height = 156
        TabOrder = 9
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object bdgSessionTime2: TDaisyBadge
          Left = 20
          Top = 20
          Width = 166
          Height = 28
          TabOrder = 0
          Caption = '11:30 - 12:15'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblSessionTitle2: TDaisyLabel
          Left = 208
          Top = 12
          Width = 600
          Height = 36
          TabOrder = 1
          Caption = 'From prototype to production'
          AutoFit = False
          SizeKind = dzLG
          Muted = False
          Font.Style = [fsBold]
        end
        object lblSessionSpeaker2: TDaisyLabel
          Left = 208
          Top = 52
          Width = 760
          Height = 28
          TabOrder = 2
          Caption = 'Sam Patel / Main stage'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object lblSessionDesc2: TDaisyLabel
          Left = 208
          Top = 92
          Width = 760
          Height = 52
          TabOrder = 3
          Caption = 'Keep your forms editable while building a polished workflow.'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
          WordWrap = True
        end
        object btnSave2: TDaisyButton
          Left = 810
          Top = 16
          Width = 176
          Height = 40
          TabOrder = 4
          Caption = 'Add to schedule'
          OnClick = SaveSessionClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 2
          TabStop = True
        end
      end
    end
    object tabSaved: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 1
      Caption = 'My schedule'
      object lblSavedTitle: TDaisyLabel
        Left = 20
        Top = 16
        Width = 1150
        Height = 36
        TabOrder = 0
        Caption = 'Your conference, your way.'
        AutoFit = False
        SizeKind = dzXL
        Muted = False
        Font.Style = [fsBold]
      end
      object lblSavedNote: TDaisyLabel
        Left = 20
        Top = 62
        Width = 1300
        Height = 30
        TabOrder = 1
        Caption = 'Two sessions are saved initially. Add or remove more from the agenda; changes stay in memory.'
        AutoFit = False
        SizeKind = dzMD
        Muted = True
      end
      object scrollSaved: TScrollBox
        Left = 16
        Top = 124
        Width = 936
        Height = 456
        TabOrder = 2
        BorderStyle = bsNone
        HorzScrollBar.Visible = False
        object listSaved: TDaisyList
          Left = 0
          Top = 0
          Width = 936
          Height = 456
          Align = alTop
          TabOrder = 0
          Header = 'MY SAVED SESSIONS'
          AutoHeight = True
          UppercaseSubtitle = False
          Items = <
            item
              Title = 'Designing native experiences'
              Subtitle = '1 Dec / 09:00 - 09:45'
              Description = 'Alex Rivera / Main stage'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'A better onboarding journey'
              Subtitle = '2 Dec / 09:00 - 09:45'
              Description = 'Jordan Lee / Main stage'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end>
        end
      end
      object pnlScheduleSummary: TDaisyPanel
        Left = 976
        Top = 124
        Width = 366
        Height = 456
        TabOrder = 3
        Style = dsSoft
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object lblScheduleSummary: TDaisyLabel
          Left = 24
          Top = 20
          Width = 320
          Height = 34
          TabOrder = 0
          Caption = 'Your event pass'
          AutoFit = False
          SizeKind = dzLG
          Muted = False
          Font.Style = [fsBold]
        end
        object radSaved: TDaisyRadialProgress
          Left = 92
          Top = 86
          Width = 180
          Height = 180
          TabOrder = 1
          Min = 0
          Max = 9
          Value = 2
          DisplayText = '2 / 9'
          Variant = dvPrimary
        end
        object lblSavedCount: TDaisyLabel
          Left = 24
          Top = 292
          Width = 320
          Height = 34
          TabOrder = 2
          Caption = '2 sessions saved'
          AutoFit = False
          SizeKind = dzLG
          Muted = False
          Font.Style = [fsBold]
        end
        object btnBrowseAgenda: TDaisyButton
          Left = 24
          Top = 364
          Width = 318
          Height = 40
          TabOrder = 3
          Caption = 'Browse agenda'
          OnClick = BrowseAgendaClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
      end
      object lblNoSaved: TDaisyLabel
        Left = 40
        Top = 236
        Width = 850
        Height = 90
        TabOrder = 4
        Caption = 'Your schedule is empty. Choose sessions on the Conference agenda tab.'
        AutoFit = False
        SizeKind = dzLG
        Muted = True
        Visible = False
        WordWrap = True
      end
      object alertSaved: TDaisyAlert
        Left = 16
        Top = 612
        Width = 1326
        Height = 80
        TabOrder = 5
        Caption = 'This planner is a local demo. It does not book tickets or send calendar invitations.'
        Variant = dvInfo
        Style = dsSoft
      end
    end
    object tabSpeakers: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 2
      Caption = 'Speakers'
      object lblSpeakers: TDaisyLabel
        Left = 20
        Top = 16
        Width = 1250
        Height = 36
        TabOrder = 0
        Caption = 'Meet the speakers'
        AutoFit = False
        SizeKind = dzXL
        Muted = False
        Font.Style = [fsBold]
      end
      object pnlSpeaker0: TDaisyPanel
        Left = 16
        Top = 96
        Width = 430
        Height = 514
        TabOrder = 1
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object pnlAvatar0: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          TabOrder = 0
          Style = dsSoft
          Variant = dvPrimary
          CornerRadius = 12
          ShadowSize = 0
          object lblInitials0: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            TabOrder = 0
            Caption = 'AR'
            AutoFit = False
            SizeKind = dzXL
            Muted = False
            Font.Style = [fsBold]
            Alignment = taCenter
          end
        end
        object lblSpeakerName0: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          TabOrder = 1
          Caption = 'Alex Rivera'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object bdgSpeakerRole0: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 28
          TabOrder = 2
          Caption = 'Product design'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblSpeakerBio0: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          TabOrder = 3
          Caption = 'Designing thoughtful tools for people, with accessibility and clarity at their heart.'
          AutoFit = False
          SizeKind = dzLG
          Muted = True
          WordWrap = True
        end
        object btnSpeaker0: TDaisyButton
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          TabOrder = 4
          Caption = 'View a session'
          OnClick = SpeakerClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
      end
      object pnlSpeaker1: TDaisyPanel
        Left = 464
        Top = 96
        Width = 430
        Height = 514
        TabOrder = 2
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object pnlAvatar1: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          TabOrder = 0
          Style = dsSoft
          Variant = dvSecondary
          CornerRadius = 12
          ShadowSize = 0
          object lblInitials1: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            TabOrder = 0
            Caption = 'JL'
            AutoFit = False
            SizeKind = dzXL
            Muted = False
            Font.Style = [fsBold]
            Alignment = taCenter
          end
        end
        object lblSpeakerName1: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          TabOrder = 1
          Caption = 'Jordan Lee'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object bdgSpeakerRole1: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 28
          TabOrder = 2
          Caption = 'Data & storytelling'
          Variant = dvSecondary
          Style = dsSoft
          AutoWidth = False
        end
        object lblSpeakerBio1: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          TabOrder = 3
          Caption = 'Turning complex information into visual stories that help teams make better decisions.'
          AutoFit = False
          SizeKind = dzLG
          Muted = True
          WordWrap = True
        end
        object btnSpeaker1: TDaisyButton
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          TabOrder = 4
          Caption = 'View a session'
          OnClick = SpeakerClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 1
          TabStop = True
        end
      end
      object pnlSpeaker2: TDaisyPanel
        Left = 912
        Top = 96
        Width = 430
        Height = 514
        TabOrder = 3
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object pnlAvatar2: TDaisyPanel
          Left = 144
          Top = 28
          Width = 142
          Height = 128
          TabOrder = 0
          Style = dsSoft
          Variant = dvAccent
          CornerRadius = 12
          ShadowSize = 0
          object lblInitials2: TDaisyLabel
            Left = 10
            Top = 40
            Width = 122
            Height = 48
            TabOrder = 0
            Caption = 'SP'
            AutoFit = False
            SizeKind = dzXL
            Muted = False
            Font.Style = [fsBold]
            Alignment = taCenter
          end
        end
        object lblSpeakerName2: TDaisyLabel
          Left = 24
          Top = 186
          Width = 382
          Height = 34
          TabOrder = 1
          Caption = 'Sam Patel'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object bdgSpeakerRole2: TDaisyBadge
          Left = 24
          Top = 236
          Width = 300
          Height = 28
          TabOrder = 2
          Caption = 'Desktop engineering'
          Variant = dvAccent
          Style = dsSoft
          AutoWidth = False
        end
        object lblSpeakerBio2: TDaisyLabel
          Left = 24
          Top = 292
          Width = 382
          Height = 110
          TabOrder = 3
          Caption = 'Building reliable native applications and practical, reusable component libraries.'
          AutoFit = False
          SizeKind = dzLG
          Muted = True
          WordWrap = True
        end
        object btnSpeaker2: TDaisyButton
          Left = 24
          Top = 436
          Width = 382
          Height = 40
          TabOrder = 4
          Caption = 'View a session'
          OnClick = SpeakerClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 2
          TabStop = True
        end
      end
      object alertSpeakers: TDaisyAlert
        Left = 16
        Top = 646
        Width = 1326
        Height = 76
        TabOrder = 4
        Caption = 'Sample people and sessions. Use the calendar, day buttons and session bookmarks to explore.'
        Variant = dvInfo
        Style = dsSoft
      end
    end
  end
  object Styler: TDaisyFormStyler
  end
end
