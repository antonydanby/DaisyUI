object PaletteDemoForm: TPaletteDemoForm
  Caption = 'Demo-Layout-VCL'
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
      Caption = 'Layout examples - select a component tab; scroll the tab strip if needed.'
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
      object tabFormstyler: TDaisyTabSheet
        TabOrder = 0
        Caption = 'Form styler'
        object lblStylerHelp: TDaisyLabel
          Left = 24
          Top = 16
          Width = 1100
          Height = 36
          Caption = 'The form-owned Styler applies every selected theme and the themed title bar to this whole demo.'
          AutoFit = False
        end
        object stylerPreviewPanel: TDaisyPanel
          Left = 24
          Top = 80
          Width = 600
          Height = 160
        end
        object lblStylerThemeHelp: TDaisyLabel
          Left = 24
          Top = 264
          Width = 1100
          Height = 36
          Caption = 'Use the Theme selector, Light / Dark switch and Themed title bar checkbox above.'
          AutoFit = False
        end
      end
      object tabIndicator: TDaisyTabSheet
        TabOrder = 1
        Caption = 'Indicator'
        object b1_lblIndicator: TLabel
          Left = 16
          Top = 8
          Width = 69
          Height = 21
          Caption = 'Indicator'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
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
        end
        object b1_lblIndicatorResult: TLabel
          Left = 16
          Top = 280
          Width = 245
          Height = 15
          Caption = 'Click the Inbox button item to update this text.'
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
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
            Variant = dvNeutral
            Style = dsSoft
            ShadowSize = 0
            TabOrder = 0
          end
        end
      end
      object tabPanel: TDaisyTabSheet
        TabOrder = 2
        Caption = 'Panel'
        object b5_pnlPlain: TDaisyPanel
          Left = 24
          Top = 16
          Width = 280
          Height = 120
          TabOrder = 0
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
        TabOrder = 3
        Caption = 'Stack'
        object b1_lblStack: TLabel
          Left = 16
          Top = 8
          Width = 41
          Height = 21
          Caption = 'Stack'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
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
        end
        object b1_lblStackBottom: TLabel
          Left = 16
          Top = 44
          Width = 40
          Height = 15
          Caption = 'Bottom'
        end
        object b1_lblStackTop: TLabel
          Left = 256
          Top = 44
          Width = 20
          Height = 15
          Caption = 'Top'
        end
        object b1_lblStackStart: TLabel
          Left = 496
          Top = 44
          Width = 24
          Height = 15
          Caption = 'Start'
        end
        object b1_lblStackEnd: TLabel
          Left = 736
          Top = 44
          Width = 20
          Height = 15
          Caption = 'End'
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
        TabOrder = 4
        Caption = 'Title bar panel'
              object b1_tbpMain: TDaisyTitleBarPanel
                AutoAttach = False
                Left = 0
                Top = 64
                Width = 1000
                Height = 30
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
          Caption = 'Design-time title bar content preview (automatic native-title attachment is disabled here).'
          AutoFit = False
        end
      end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
