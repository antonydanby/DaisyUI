object PaletteDemoForm: TPaletteDemoForm
  Left = 0
  Top = 0
  Caption = 'Demo-Navigation-VCL'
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
        'Navigation examples - select a component tab; scroll the tab str' +
        'ip if needed.'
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
    object tabBreadcrumbs: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 0
      Caption = 'Breadcrumbs'
      object b1_lblNavCrumbs: TLabel
        Left = 24
        Top = 16
        Width = 100
        Height = 21
        Caption = 'Breadcrumbs'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lblCrumbsScroll: TLabel
        Left = 280
        Top = 136
        Width = 201
        Height = 15
        Caption = 'Too wide: scroll with the mouse wheel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_crumbsIcons: TDaisyBreadcrumbs
        Left = 24
        Top = 48
        Width = 440
        Height = 32
        TabOrder = 0
        Items = <
          item
            Caption = 'Home'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
          end
          item
            Caption = 'Documents'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              
                '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/></svg>')
          end
          item
            Caption = 'Add Document'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              
                '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/></svg>')
          end>
        OnItemClick = b1_CrumbClick
      end
      object b1_crumbsSlash: TDaisyBreadcrumbs
        Left = 24
        Top = 88
        Width = 440
        Height = 32
        TabOrder = 1
        Items = <
          item
            Caption = 'Home'
          end
          item
            Caption = 'Library'
          end
          item
            Caption = 'Data'
          end>
        Separator = dbsSlash
        OnItemClick = b1_CrumbClick
      end
      object b1_crumbsScroll: TDaisyBreadcrumbs
        Left = 24
        Top = 128
        Width = 240
        Height = 32
        Variant = dvPrimary
        TabOrder = 2
        Items = <
          item
            Caption = 'Home'
          end
          item
            Caption = 'Products'
          end
          item
            Caption = 'Electronics'
          end
          item
            Caption = 'Phones'
          end
          item
            Caption = 'Details'
          end>
        OnItemClick = b1_CrumbClick
      end
    end
    object tabDock: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 1
      Caption = 'Dock'
      object tabDockPages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        object tabDockMain: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Main'
          object b1_lblDock: TLabel
            Left = 16
            Top = 8
            Width = 39
            Height = 21
            Caption = 'Dock'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object b1_lblDockEven: TLabel
            Left = 16
            Top = 40
            Width = 120
            Height = 15
            Caption = 'Bottom, evenly spaced'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockNormal: TLabel
            Left = 16
            Top = 144
            Width = 219
            Height = 15
            Caption = 'Bottom, normal spacing (IconSpacing 16)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockSmall: TLabel
            Left = 16
            Top = 248
            Width = 156
            Height = 15
            Caption = 'Small (SM) with labels hidden'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockLarge: TLabel
            Left = 16
            Top = 340
            Width = 119
            Height = 15
            Caption = 'Large (LG), right to left'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockLeft: TLabel
            Left = 520
            Top = 40
            Width = 56
            Height = 15
            Caption = 'Left (even)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockLeftNormal: TLabel
            Left = 620
            Top = 40
            Width = 85
            Height = 15
            Caption = 'Left, bottom-up'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockRight: TLabel
            Left = 720
            Top = 40
            Width = 64
            Height = 15
            Caption = 'Right (even)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockRightNormal: TLabel
            Left = 820
            Top = 40
            Width = 68
            Height = 15
            Caption = 'Right (gap 6)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_lblDockResult: TLabel
            Left = 16
            Top = 444
            Width = 91
            Height = 15
            Caption = 'Click a dock item'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object b1_dockBottomEven: TDaisyDock
            Left = 16
            Top = 64
            Width = 440
            Height = 64
            TabOrder = 0
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/></svg>')
                Items = <>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<path d="M4 8h4m4 0h8"/><circle cx="10" cy="8" r="2"/><path d="M' +
                    '4 16h10m4 0h2"/><circle cx="16" cy="16" r="2"/></svg>')
                Items = <>
              end>
            OnChange = b1_DockChange
          end
          object b1_dockBottomNormal: TDaisyDock
            Left = 16
            Top = 168
            Width = 440
            Height = 64
            TabOrder = 1
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/></svg>')
                Items = <>
              end>
            Spacing = dspNormal
            IconSpacing = 16
            OnChange = b1_DockChange
          end
          object b1_dockSmall: TDaisyDock
            Left = 16
            Top = 272
            Width = 300
            Height = 52
            SizeKind = dzSM
            TabOrder = 2
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/></svg>')
                Items = <>
              end>
            ShowLabels = False
            OnChange = b1_DockChange
          end
          object b1_dockLarge: TDaisyDock
            Left = 16
            Top = 364
            Width = 440
            Height = 72
            SizeKind = dzLG
            TabOrder = 3
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/></svg>')
                Items = <>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<path d="M4 8h4m4 0h8"/><circle cx="10" cy="8" r="2"/><path d="M' +
                    '4 16h10m4 0h2"/><circle cx="16" cy="16" r="2"/></svg>')
                Items = <>
              end>
            DirectionFlow = difRightToLeft
            OnChange = b1_DockChange
          end
          object b1_dockLeft: TDaisyDock
            Left = 520
            Top = 64
            Width = 64
            Height = 300
            TabOrder = 4
            TabStop = True
            Background = dbBase300
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/></svg>')
                Items = <>
              end>
            Placement = ddpLeft
            DirectionFlow = difTopToBottom
            Bordered = False
            OnChange = b1_DockChange
          end
          object b1_dockLeftNormal: TDaisyDock
            Left = 620
            Top = 64
            Width = 64
            Height = 300
            TabOrder = 5
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/></svg>')
                Items = <>
              end>
            Placement = ddpLeft
            Spacing = dspNormal
            DirectionFlow = difBottomToTop
            OnChange = b1_DockChange
          end
          object b1_dockRight: TDaisyDock
            Left = 720
            Top = 64
            Width = 64
            Height = 300
            TabOrder = 6
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/></svg>')
                Items = <>
              end>
            Placement = ddpRight
            DirectionFlow = difTopToBottom
            OnChange = b1_DockChange
          end
          object b1_dockRightNormal: TDaisyDock
            Left = 820
            Top = 64
            Width = 64
            Height = 300
            TabOrder = 7
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                Items = <>
              end
              item
                Caption = 'Search'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
                Items = <>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/></svg>')
                Items = <>
              end>
            Placement = ddpRight
            Spacing = dspNormal
            IconSpacing = 6
            DirectionFlow = difTopToBottom
            OnChange = b1_DockChange
          end
        end
        object tabDockSubMenus: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Sub-menus'
          object sm_lblTitle: TLabel
            Left = 16
            Top = 8
            Width = 127
            Height = 21
            Caption = 'Dock sub-menus'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -16
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object sm_lblHint: TLabel
            Left = 16
            Top = 36
            Width = 655
            Height = 15
            Caption = 
              'An item showing a chevron opens a flyout. An expanded dock shows' +
              ' icons and captions; a collapsed dock shows icons only.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblTop: TLabel
            Left = 16
            Top = 72
            Width = 215
            Height = 15
            Caption = 'Top, normal spacing: flyout opens below'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblTopRtl: TLabel
            Left = 16
            Top = 184
            Width = 267
            Height = 15
            Caption = 'Top, even spacing, right to left: flyout opens below'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblBottom: TLabel
            Left = 16
            Top = 490
            Width = 222
            Height = 15
            Caption = 'Bottom, even spacing: flyout opens above'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblResult: TLabel
            Left = 16
            Top = 320
            Width = 134
            Height = 15
            Caption = 'Choose a sub-menu item'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblCollapse: TLabel
            Left = 16
            Top = 344
            Width = 383
            Height = 15
            Caption = 
              'Use the < > button on a left or right dock to collapse it: its f' +
              'lyout follows.'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblLeftExp: TLabel
            Left = 520
            Top = 72
            Width = 101
            Height = 15
            Caption = 'Left, top to bottom'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblLeftCol: TLabel
            Left = 660
            Top = 72
            Width = 157
            Height = 15
            Caption = 'Left, collapsed, bottom to top'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblRightExp: TLabel
            Left = 828
            Top = 72
            Width = 103
            Height = 15
            Caption = 'Right, even spacing'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_lblRightCol: TLabel
            Left = 968
            Top = 72
            Width = 165
            Height = 15
            Caption = 'Right, collapsed, bottom to top'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 1775640
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
          end
          object sm_dockTop: TDaisyDock
            Left = 16
            Top = 96
            Width = 440
            Height = 64
            TabOrder = 2
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Overview'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Reports'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Starred'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                        '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Files'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                    ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'New file'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M12 5v14"/><path d="M5 12h14"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Open folder'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <
                      item
                        Caption = 'Recent'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/>'
                          '</svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Pinned'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          
                            '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                            '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                          '</svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Delete'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M4 7l16 0"/><path d="M10 11l0 6"/><path d="M14 11l0 6"/' +
                        '><path d="M5 7l1 12a2 2 0 0 0 2 2h8a2 2 0 0 0 2 -2l1 -12"/><path' +
                        ' d="M9 7v-3a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v3"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpTop
            Spacing = dspNormal
            IconSpacing = 16
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockTopRtl: TDaisyDock
            Left = 16
            Top = 208
            Width = 440
            Height = 64
            TabOrder = 5
            TabStop = True
            Items = <
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Unread'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                        ' 6l9 -6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Sent'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Archive'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M4 8h4m4 0h8"/><circle cx="10" cy="8" r="2"/><path d="M' +
                    '4 16h10m4 0h2"/><circle cx="16" cy="16" r="2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Profile'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                        '8 6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Alerts'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M10 5a2 2 0 1 1 4 0a7 7 0 0 1 4 6v3a4 4 0 0 0 2 3h-16a4' +
                        ' 4 0 0 0 2 -3v-3a7 7 0 0 1 4 -6"/><path d="M9 17v1a3 3 0 0 0 6 0' +
                        'v-1"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Security'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11' +
                        'v-4a4 4 0 0 1 8 0v4"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Help'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="12" r="9"/><path d="M12 17v.01"/><path d="M1' +
                    '2 13.5a1.5 1.5 0 0 1 1 -1.5a2.6 2.6 0 1 0 -3 -4"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpTop
            DirectionFlow = difRightToLeft
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockBottom: TDaisyDock
            Left = 16
            Top = 514
            Width = 440
            Height = 64
            TabOrder = 0
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Overview'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Reports'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Starred'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                        '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Files'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                    ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'New file'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M12 5v14"/><path d="M5 12h14"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Open folder'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <
                      item
                        Caption = 'Recent'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/>'
                          '</svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Pinned'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          
                            '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                            '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                          '</svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Delete'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M4 7l16 0"/><path d="M10 11l0 6"/><path d="M14 11l0 6"/' +
                        '><path d="M5 7l1 12a2 2 0 0 0 2 2h8a2 2 0 0 0 2 -2l1 -12"/><path' +
                        ' d="M9 7v-3a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v3"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/>'
                  '</svg>')
                Items = <>
              end>
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockLeftExp: TDaisyDock
            Left = 520
            Top = 96
            Width = 64
            Height = 340
            TabOrder = 1
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Overview'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Reports'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Starred'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                        '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Files'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                    ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'New file'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M12 5v14"/><path d="M5 12h14"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Open folder'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <
                      item
                        Caption = 'Recent'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/>'
                          '</svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Pinned'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          
                            '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                            '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                          '</svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Delete'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M4 7l16 0"/><path d="M10 11l0 6"/><path d="M14 11l0 6"/' +
                        '><path d="M5 7l1 12a2 2 0 0 0 2 2h8a2 2 0 0 0 2 -2l1 -12"/><path' +
                        ' d="M9 7v-3a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v3"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpLeft
            Spacing = dspNormal
            DirectionFlow = difTopToBottom
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockLeftCol: TDaisyDock
            Left = 660
            Top = 96
            Width = 44
            Height = 340
            TabOrder = 3
            TabStop = True
            Items = <
              item
                Caption = 'Home'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Overview'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Reports'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Starred'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                        '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Files'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                    ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'New file'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      '<path d="M12 5v14"/><path d="M5 12h14"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Open folder'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <
                      item
                        Caption = 'Recent'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          '<circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 3"/>'
                          '</svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Pinned'
                        Icon.SVG.Strings = (
                          '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                          
                            ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                            '>'
                          
                            '<path d="M12 17.75l-6.172 3.245l1.179 -6.873l-5 -4.867l6.9 -1l3.' +
                            '086 -6.253l3.086 6.253l6.9 1l-5 4.867l1.179 6.873z"/>'
                          '</svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Delete'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M4 7l16 0"/><path d="M10 11l0 6"/><path d="M14 11l0 6"/' +
                        '><path d="M5 7l1 12a2 2 0 0 0 2 2h8a2 2 0 0 0 2 -2l1 -12"/><path' +
                        ' d="M9 7v-3a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v3"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Profile'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                    '8 6"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpLeft
            Spacing = dspNormal
            DirectionFlow = difBottomToTop
            VisibleState = vsCollapsed
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockRightExp: TDaisyDock
            Left = 828
            Top = 96
            Width = 64
            Height = 340
            TabOrder = 4
            TabStop = True
            Items = <
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Unread'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                        ' 6l9 -6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Sent'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Archive'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M4 8h4m4 0h8"/><circle cx="10" cy="8" r="2"/><path d="M' +
                    '4 16h10m4 0h2"/><circle cx="16" cy="16" r="2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Profile'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                        '8 6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Alerts'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M10 5a2 2 0 1 1 4 0a7 7 0 0 1 4 6v3a4 4 0 0 0 2 3h-16a4' +
                        ' 4 0 0 0 2 -3v-3a7 7 0 0 1 4 -6"/><path d="M9 17v1a3 3 0 0 0 6 0' +
                        'v-1"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Security'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11' +
                        'v-4a4 4 0 0 1 8 0v4"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Help'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="12" r="9"/><path d="M12 17v.01"/><path d="M1' +
                    '2 13.5a1.5 1.5 0 0 1 1 -1.5a2.6 2.6 0 1 0 -3 -4"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpRight
            DirectionFlow = difTopToBottom
            OnSubItemClick = sm_SubItemClick
          end
          object sm_dockRightCol: TDaisyDock
            Left = 968
            Top = 96
            Width = 44
            Height = 340
            TabOrder = 6
            TabStop = True
            Items = <
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                    ' 6l9 -6"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Unread'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                        ' 6l9 -6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Sent'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1' +
                        ' -2 -2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2z"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Archive'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0' +
                        ' 1 -2 -2v-11a2 2 0 0 1 2 -2"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<path d="M4 8h4m4 0h8"/><circle cx="10" cy="8" r="2"/><path d="M' +
                    '4 16h10m4 0h2"/><circle cx="16" cy="16" r="2"/>'
                  '</svg>')
                Items = <
                  item
                    Caption = 'Profile'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                        '8 6"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Alerts'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<path d="M10 5a2 2 0 1 1 4 0a7 7 0 0 1 4 6v3a4 4 0 0 0 2 3h-16a4' +
                        ' 4 0 0 0 2 -3v-3a7 7 0 0 1 4 -6"/><path d="M9 17v1a3 3 0 0 0 6 0' +
                        'v-1"/>'
                      '</svg>')
                    Items = <>
                  end
                  item
                    Caption = 'Security'
                    Icon.SVG.Strings = (
                      '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                      
                        ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                        '>'
                      
                        '<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11' +
                        'v-4a4 4 0 0 1 8 0v4"/>'
                      '</svg>')
                    Items = <>
                  end>
              end
              item
                Caption = 'Help'
                Icon.SVG.Strings = (
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor"'
                  
                    ' stroke-width="2" stroke-linecap="round" stroke-linejoin="round"' +
                    '>'
                  
                    '<circle cx="12" cy="12" r="9"/><path d="M12 17v.01"/><path d="M1' +
                    '2 13.5a1.5 1.5 0 0 1 1 -1.5a2.6 2.6 0 1 0 -3 -4"/>'
                  '</svg>')
                Items = <>
              end>
            Placement = ddpRight
            Spacing = dspNormal
            IconSpacing = 8
            DirectionFlow = difBottomToTop
            VisibleState = vsCollapsed
            OnSubItemClick = sm_SubItemClick
          end
        end
      end
    end
    object tabDrawer: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 2
      Caption = 'Drawer'
      DesignSize = (
        1358
        690)
      object b4_pnlDrawerOverlay: TDaisyPanel
        Left = 16
        Top = 8
        Width = 590
        Height = 220
        CornerRadius = 0
        ShadowSize = 0
        TabOrder = 0
        Style = dsOutline
        DesignSize = (
          590
          220)
        object b4_btnDrawerStart: TDaisyButton
          Left = 16
          Top = 16
          Width = 110
          Height = 40
          Cursor = crHandPoint
          TabOrder = 0
          TabStop = True
          OnClick = b4_DrawerStartClick
          Caption = 'Menu'
          SVG.Strings = (
            
              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
              'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
              ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
        end
        object b4_btnDrawerEnd: TDaisyButton
          Left = 464
          Top = 16
          Width = 110
          Height = 40
          Cursor = crHandPoint
          Anchors = [akTop, akRight]
          TabOrder = 1
          TabStop = True
          OnClick = b4_DrawerEndClick
          Style = dsOutline
          Caption = 'Details'
        end
        object b4_lblDrawerOverlay: TDaisyLabel
          Left = 16
          Top = 76
          Width = 129
          Height = 25
          SizeKind = dzLG
          TabOrder = 2
          Caption = 'Overlay drawers'
        end
        object b4_lblDrawerOverlayText: TDaisyLabel
          Left = 16
          Top = 108
          Width = 314
          Height = 19
          TabOrder = 3
          Caption = 'Menu slides in from the start, Details from the end.'
          Muted = True
        end
        object b4_togDrawerPage: TDaisyToggle
          Left = 16
          Top = 150
          Width = 174
          Height = 30
          Cursor = crHandPoint
          TabOrder = 4
          TabStop = True
          Checked = True
          Caption = 'A live page control'
        end
        object b4_prgDrawerPage: TDaisyProgress
          Left = 216
          Top = 160
          Width = 340
          Height = 8
          Variant = dvPrimary
          TabOrder = 7
          Max = 100.000000000000000000
          Value = 60.000000000000000000
        end
        object b4_drwStart: TDaisyDrawer
          Left = 0
          Top = 0
          Width = 240
          Height = 220
          TabOrder = 5
          SideWidth = 240
          OnChange = b4_DrawerChange
          object b4_mnDrawerStart: TDaisyMenu
            Left = 0
            Top = 0
            Width = 240
            Height = 220
            Align = alClient
            TabOrder = 0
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
                Badge = '3'
                Items = <>
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                    'le cx="12" cy="12" r="3"/><path d="M12 3v3M12 18v3M3 12h3M18 12h' +
                    '3M5.6 5.6l2.1 2.1M16.3 16.3l2.1 2.1M5.6 18.4l2.1 -2.1M16.3 7.7l2' +
                    '.1 -2.1"/></svg>')
                Items = <>
              end>
            OnItemClick = b4_DrawerMenuItemClick
          end
        end
        object b4_drwEnd: TDaisyDrawer
          Left = 350
          Top = 0
          Width = 240
          Height = 220
          Anchors = [akTop, akRight, akBottom]
          TabOrder = 6
          Placement = ddpEnd
          SideWidth = 240
          OnChange = b4_DrawerChange
          object b4_lblDrawerDetails: TDaisyLabel
            Left = 16
            Top = 16
            Width = 55
            Height = 25
            SizeKind = dzLG
            TabOrder = 0
            Caption = 'Details'
          end
          object b4_togDrawerNotify: TDaisyToggle
            Left = 16
            Top = 60
            Width = 136
            Height = 30
            Cursor = crHandPoint
            TabOrder = 1
            TabStop = True
            Checked = True
            Caption = 'Notifications'
          end
          object b4_togDrawerSync: TDaisyToggle
            Left = 16
            Top = 100
            Width = 140
            Height = 30
            Cursor = crHandPoint
            TabOrder = 2
            TabStop = True
            Caption = 'Sync on start'
          end
          object b4_btnDrawerEndClose: TDaisyButton
            Left = 16
            Top = 152
            Width = 110
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 3
            TabStop = True
            OnClick = b4_DrawerEndCloseClick
            Caption = 'Close'
          end
        end
      end
      object b4_pnlDrawerRail: TDaisyPanel
        Left = 622
        Top = 8
        Width = 590
        Height = 220
        CornerRadius = 0
        ShadowSize = 0
        TabOrder = 1
        Style = dsOutline
        object b4_pnlRailPage: TDaisyPanel
          Left = 0
          Top = 0
          Width = 590
          Height = 220
          CornerRadius = 0
          ShadowSize = 0
          Align = alClient
          TabOrder = 0
          Style = dsGhost
          object b4_btnRailToggle: TDaisyButton
            Left = 16
            Top = 16
            Width = 110
            Height = 40
            Cursor = crHandPoint
            TabOrder = 0
            TabStop = True
            OnClick = b4_RailToggleClick
            Caption = 'Expand'
            SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
          end
          object b4_lblRailTitle: TDaisyLabel
            Left = 16
            Top = 76
            Width = 64
            Height = 25
            SizeKind = dzLG
            TabOrder = 1
            Caption = 'Icon rail'
          end
          object b4_lblRailText: TDaisyLabel
            Left = 16
            Top = 108
            Width = 295
            Height = 19
            TabOrder = 2
            Caption = 'The drawer stays beside the page and pushes it.'
            Muted = True
          end
        end
        object b4_drwRail: TDaisyDrawer
          Left = 0
          Top = 0
          Width = 200
          Height = 220
          TabOrder = 1
          SideWidth = 200
          RailWidth = 56
          OnChange = b4_RailChange
          object b4_mnDrawerRail: TDaisyMenu
            Left = 0
            Top = 0
            Width = 200
            Height = 220
            Align = alClient
            TabOrder = 0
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
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                    'le cx="12" cy="12" r="3"/><path d="M12 3v3M12 18v3M3 12h3M18 12h' +
                    '3M5.6 5.6l2.1 2.1M16.3 16.3l2.1 2.1M5.6 18.4l2.1 -2.1M16.3 7.7l2' +
                    '.1 -2.1"/></svg>')
                Items = <>
              end>
            IconsOnly = True
            OnItemClick = b4_DrawerMenuItemClick
          end
        end
      end
      object b4_pnlDrawerPinned: TDaisyPanel
        Left = 16
        Top = 240
        Width = 1326
        Height = 220
        CornerRadius = 0
        ShadowSize = 0
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 2
        Style = dsOutline
        object b4_pnlPinnedPage: TDaisyPanel
          Left = 0
          Top = 0
          Width = 1326
          Height = 220
          CornerRadius = 0
          ShadowSize = 0
          Align = alClient
          TabOrder = 0
          Style = dsGhost
          object b4_btnPinnedToggle: TDaisyButton
            Left = 16
            Top = 16
            Width = 110
            Height = 40
            Cursor = crHandPoint
            TabOrder = 0
            TabStop = True
            OnClick = b4_PinnedToggleClick
            Caption = 'Menu'
            SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
          end
          object b4_lblPinnedTitle: TDaisyLabel
            Left = 16
            Top = 76
            Width = 115
            Height = 25
            SizeKind = dzLG
            TabOrder = 1
            Caption = 'Pinned drawer'
          end
          object b4_lblPinnedText: TDaisyLabel
            Left = 16
            Top = 108
            Width = 352
            Height = 19
            TabOrder = 2
            Caption = 'Always shown while this panel is 900 pixels wide or more.'
            Muted = True
          end
          object b4_lblPinnedText2: TDaisyLabel
            Left = 16
            Top = 132
            Width = 389
            Height = 19
            TabOrder = 3
            Caption = 'Make the window narrower and it turns into an overlay drawer.'
            Muted = True
          end
        end
        object b4_drwPinned: TDaisyDrawer
          Left = 0
          Top = 0
          Width = 256
          Height = 220
          TabOrder = 1
          SideWidth = 256
          PinWidth = 900
          OnChange = b4_DrawerChange
          object b4_mnDrawerPinned: TDaisyMenu
            Left = 0
            Top = 0
            Width = 256
            Height = 220
            Align = alClient
            TabOrder = 0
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
              end
              item
                Caption = 'Settings'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                    'le cx="12" cy="12" r="3"/><path d="M12 3v3M12 18v3M3 12h3M18 12h' +
                    '3M5.6 5.6l2.1 2.1M16.3 16.3l2.1 2.1M5.6 18.4l2.1 -2.1M16.3 7.7l2' +
                    '.1 -2.1"/></svg>')
                Items = <>
              end>
            OnItemClick = b4_DrawerMenuItemClick
          end
        end
      end
    end
    object tabLink: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 3
      Caption = 'Link'
      object b1_lblNavLink: TLabel
        Left = 24
        Top = 16
        Width = 32
        Height = 21
        Caption = 'Link'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lnkDefault: TDaisyLink
        Left = 24
        Top = 48
        Width = 73
        Height = 23
        Cursor = crHandPoint
        TabOrder = 0
        TabStop = True
        Caption = 'Default link'
      end
      object b1_lnkPrimary: TDaisyLink
        Left = 138
        Top = 48
        Width = 76
        Height = 23
        Cursor = crHandPoint
        Variant = dvPrimary
        TabOrder = 1
        TabStop = True
        Caption = 'Primary link'
      end
      object b1_lnkHover: TDaisyLink
        Left = 268
        Top = 48
        Width = 122
        Height = 23
        Cursor = crHandPoint
        Variant = dvSecondary
        TabOrder = 2
        TabStop = True
        Caption = 'Underline on hover'
        Underline = dluHover
      end
      object b1_lnkAccent: TDaisyLink
        Left = 408
        Top = 48
        Width = 70
        Height = 23
        Cursor = crHandPoint
        Variant = dvAccent
        TabOrder = 3
        TabStop = True
        Caption = 'Accent link'
      end
      object b1_lnkSuccess: TDaisyLink
        Left = 24
        Top = 80
        Width = 75
        Height = 23
        Cursor = crHandPoint
        Variant = dvSuccess
        TabOrder = 4
        TabStop = True
        Caption = 'Success link'
      end
      object b1_lnkWarning: TDaisyLink
        Left = 138
        Top = 80
        Width = 81
        Height = 23
        Cursor = crHandPoint
        Variant = dvWarning
        TabOrder = 5
        TabStop = True
        Caption = 'Warning link'
      end
      object b1_lnkError: TDaisyLink
        Left = 268
        Top = 80
        Width = 59
        Height = 23
        Cursor = crHandPoint
        Variant = dvError
        TabOrder = 6
        TabStop = True
        Caption = 'Error link'
      end
      object b1_lnkUrl: TDaisyLink
        Left = 408
        Top = 80
        Width = 113
        Height = 23
        Cursor = crHandPoint
        Variant = dvInfo
        TabOrder = 7
        TabStop = True
        Caption = 'Open daisyui.com'
        URL = 'https://daisyui.com'
      end
    end
    object tabMainmenu: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 4
      Caption = 'Main menu'
      object ed_mmMain: TDaisyMainMenu
        Left = 0
        Top = 0
        Width = 1358
        Height = 38
        SizeKind = dzSM
        Align = alTop
        TabOrder = 3
        Items = <
          item
            Caption = 'File'
            Items = <
              item
                Action = ed_actNew
                Caption = 'New'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M14 3v4a1 1 0 0 0 1 1h4"/><path d="M17 21h-10a2 2 0 0 1 -2 -' +
                    '2v-14a2 2 0 0 1 2 -2h7l5 5v11a2 2 0 0 1 -2 2"/></svg>')
                ShortCut = 'Ctrl+N'
                Items = <>
              end
              item
                Caption = 'Open'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0 1 -2' +
                    ' -2v-11a2 2 0 0 1 2 -2"/></svg>')
                ShortCut = 'Ctrl+O'
                Items = <>
              end
              item
                Caption = 'Save'
                Icon.Emoji = #55357#56510
                ShortCut = 'Ctrl+S'
                Items = <>
              end
              item
                Caption = '-'
                Items = <>
              end
              item
                Caption = 'Exit'
                ShortCut = 'Alt+F4'
                Items = <>
              end>
          end
          item
            Caption = 'Edit'
            Items = <
              item
                Caption = 'Cut'
                ShortCut = 'Ctrl+X'
                Items = <>
              end
              item
                Caption = 'Copy'
                ShortCut = 'Ctrl+C'
                Items = <>
              end
              item
                Caption = 'Paste'
                ShortCut = 'Ctrl+V'
                Items = <>
              end
              item
                Action = ed_actAutoSave
                Caption = 'Auto save'
                Checked = True
                Items = <>
              end>
          end
          item
            Caption = 'View'
            Items = <
              item
                Caption = 'Zoom in'
                Items = <>
              end
              item
                Caption = 'Zoom out'
                Items = <>
              end
              item
                Caption = 'Disabled option'
                Enabled = False
                Items = <>
              end
              item
                Caption = '-'
                Items = <>
              end
              item
                Caption = 'Compact'
                RadioItem = True
                Checked = True
                AutoCheck = True
                Items = <>
              end
              item
                Caption = 'Comfortable'
                RadioItem = True
                AutoCheck = True
                Items = <>
              end
              item
                Caption = 'Spacious'
                RadioItem = True
                AutoCheck = True
                Items = <>
              end>
          end
          item
            Caption = 'Help'
            Items = <
              item
                Caption = 'About'
                Icon.Emoji = #8505
                Items = <>
              end>
          end>
        OnItemClick = ed_MenuItemClick
      end
      object lblMainMenuHelp: TDaisyLabel
        Left = 24
        Top = 80
        Width = 1100
        Height = 36
        TabOrder = 0
        Caption = 
          'Open File, Edit, View or Help above. Actions and nested items re' +
          'port to the status line.'
        AutoFit = False
      end
      object selMenuBackground: TDaisySelect
        Left = 24
        Top = 136
        Width = 300
        Height = 40
        Hint = ''
        TabOrder = 1
        TabStop = True
        Items.Strings = (
          'Base-100'
          'Base-200'
          'Base-300')
        SVGItems = <>
        ItemIndex = 1
        Placeholder = 'Pick one'
        OnChange = MenuAppearanceChange
      end
      object chkMenuBorder: TDaisyCheckBox
        Left = 356
        Top = 140
        Width = 141
        Height = 30
        Cursor = crHandPoint
        TabOrder = 2
        TabStop = True
        Checked = True
        Caption = 'Top-level border'
        OnChange = MenuAppearanceChange
      end
      object pnlMenuParent: TDaisyPanel
        Left = 24
        Top = 216
        Width = 900
        Height = 140
        CornerRadius = 0
        ShadowSize = 0
        TabOrder = 4
        Background = dbBase300
        Bordered = False
        object menuParentExample: TDaisyMainMenu
          Left = 0
          Top = 0
          Width = 900
          Height = 44
          ThemeKind = dtLight
          Align = alTop
          TabOrder = 0
          Background = dbBase100
          Border = False
          Items = <
            item
              Caption = 'Base-100 background'
              Items = <
                item
                  Caption = 'Popup borders remain'
                  Items = <>
                end
                item
                  Caption = 'Nested menu'
                  Items = <
                    item
                      Caption = 'Nested borders remain too'
                      Items = <>
                    end>
                end>
            end>
          OnItemClick = ed_MenuItemClick
        end
        object lblMenuParentHelp: TDaisyLabel
          Left = 16
          Top = 70
          Width = 860
          Height = 48
          ThemeKind = dtLight
          TabOrder = 1
          Caption = 
            'The menu uses Base-100 over the green panel. Open the menu to se' +
            'e the popup border.'
          WordWrap = True
          AutoFit = False
        end
      end
    end
    object tabMenu: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 5
      Caption = 'Menu'
      object tabMenuPages: TDaisyPageControl
        Left = 0
        Top = 0
        Width = 1358
        Height = 690
        Align = alClient
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        object tabMenuExample1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 0
          Caption = 'Menu'
          object ed_mnVertical: TDaisyMenu
            Left = 24
            Top = 12
            Width = 152
            Height = 280
            TabOrder = 0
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
                Badge = 'new'
                Items = <>
              end
              item
                Caption = 'Account'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                    'le cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 8 6"/' +
                    '></svg>')
                Items = <
                  item
                    Caption = 'Profile'
                    Items = <>
                  end
                  item
                    Caption = 'Security'
                    Items = <>
                  end
                  item
                    Caption = 'Notifications'
                    Items = <>
                  end>
              end
              item
                Caption = 'Disabled'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                    ' x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6l9 ' +
                    '-6"/></svg>')
                Enabled = False
                Items = <>
              end>
            OnItemClick = ed_MenuItemClick
          end
          object ed_mnIconsOnly: TDaisyMenu
            Left = 284
            Top = 12
            Width = 60
            Height = 128
            TabOrder = 1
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
            OnItemClick = ed_MenuItemClick
          end
          object ed_mnHorizontal: TDaisyMenu
            Left = 364
            Top = 12
            Width = 282
            Height = 52
            TabOrder = 2
            Items = <
              item
                Caption = 'Home'
                Active = True
                Items = <>
              end
              item
                Caption = 'Products'
                Items = <>
              end
              item
                Caption = 'Pricing'
                Badge = '3'
                Items = <>
              end
              item
                Caption = 'Contact'
                Items = <>
              end>
            Orientation = moHorizontal
            OnItemClick = ed_MenuItemClick
          end
          object ed_mnSm: TDaisyMenu
            Left = 364
            Top = 82
            Width = 95
            Height = 110
            SizeKind = dzSM
            TabOrder = 3
            Items = <
              item
                Caption = 'Small one'
                Active = True
                Items = <>
              end
              item
                Caption = 'Small two'
                Items = <>
              end
              item
                Caption = 'Small three'
                Items = <>
              end>
            OnItemClick = ed_MenuItemClick
          end
          object ed_mnLg: TDaisyMenu
            Left = 584
            Top = 82
            Width = 124
            Height = 152
            SizeKind = dzLG
            TabOrder = 4
            Items = <
              item
                Caption = 'Large one'
                Active = True
                Items = <>
              end
              item
                Caption = 'Large two'
                Items = <>
              end
              item
                Caption = 'Large three'
                Items = <>
              end>
            OnItemClick = ed_MenuItemClick
          end
        end
        object tabMenuExample2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 1
          Caption = 'Menu badges'
          object ed_mnBadge: TDaisyMenu
            Left = 24
            Top = 12
            Width = 159
            Height = 128
            TabOrder = 0
            Items = <
              item
                Caption = 'Inbox'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                    ' x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6l9 ' +
                    '-6"/></svg>')
                Badge = '99+'
                Items = <>
              end
              item
                Caption = 'Updates'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M10 5a2 2 0 1 1 4 0a7 7 0 0 1 4 6v3a4 4 0 0 0 2 3h-16a4 4 0 ' +
                    '0 0 2 -3v-3a7 7 0 0 1 4 -6"/><path d="M9 17v1a3 3 0 0 0 6 0v-1"/' +
                    '></svg>')
                Badge = 'NEW'
                Items = <>
              end
              item
                Caption = 'Stats'
                Icon.SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M3 12h4l3 8l4 -16l3 8h4"/></svg>')
                Badge = 'new'
                Items = <>
              end>
            OnItemClick = ed_MenuItemClick
          end
          object ed_mnCollapsible: TDaisyMenu
            Left = 284
            Top = 12
            Width = 128
            Height = 318
            TabOrder = 1
            Items = <
              item
                Caption = 'Item 1'
                Items = <>
              end
              item
                Caption = 'Parent'
                Items = <
                  item
                    Caption = 'Submenu 1'
                    Items = <>
                  end
                  item
                    Caption = 'Submenu 2'
                    Items = <>
                  end
                  item
                    Caption = 'Parent 2'
                    Items = <
                      item
                        Caption = 'Deep 1'
                        Items = <>
                      end
                      item
                        Caption = 'Deep 2'
                        Items = <>
                      end>
                  end>
              end
              item
                Caption = 'Item 3'
                Items = <>
              end>
            OnItemClick = ed_MenuItemClick
          end
        end
        object tabMenuExample3: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 2
          Caption = 'Sidebar icons'
          object sb_pnlSidebar: TDaisyPanel
            Left = 24
            Top = 12
            Width = 700
            Height = 460
            CornerRadius = 0
            ShadowSize = 0
            TabOrder = 0
            Style = dsOutline
            object sb_pnlPage: TDaisyPanel
              Left = 0
              Top = 0
              Width = 700
              Height = 460
              CornerRadius = 0
              ShadowSize = 0
              Align = alClient
              TabOrder = 0
              Style = dsGhost
              object sb_btnToggle: TDaisyButton
                Left = 16
                Top = 16
                Width = 130
                Height = 40
                Cursor = crHandPoint
                TabOrder = 0
                TabStop = True
                OnClick = sb_ToggleClick
                Caption = 'Icons only'
                SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
              end
              object sb_lblTitle: TDaisyLabel
                Left = 16
                Top = 76
                Width = 108
                Height = 25
                SizeKind = dzLG
                TabOrder = 1
                Caption = 'Sidebar icons'
              end
              object sb_lblText: TDaisyLabel
                Left = 16
                Top = 108
                Width = 415
                Height = 19
                TabOrder = 2
                Caption = 
                  'Projects and Team are expanded. Collapse the sidebar to icons on' +
                  'ly.'
                Muted = True
              end
              object sb_lblText2: TDaisyLabel
                Left = 16
                Top = 132
                Width = 457
                Height = 19
                TabOrder = 3
                Caption = 
                  'Their sub-menus then open as a flyout, and are expanded again on' +
                  ' return.'
                Muted = True
              end
            end
            object sb_drwSidebar: TDaisyDrawer
              Left = 0
              Top = 0
              Width = 220
              Height = 460
              TabOrder = 1
              Mode = ddmInline
              Open = True
              SideWidth = 220
              RailWidth = 64
              OnChange = sb_Change
              object sb_mnSidebar: TDaisyMenu
                Left = 0
                Top = 0
                Width = 220
                Height = 460
                Align = alClient
                TabOrder = 0
                Items = <
                  item
                    Caption = 'Dashboard'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                        ' d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                    Active = True
                    Items = <>
                  end
                  item
                    Caption = 'Projects'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                        ' d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0 1 -2' +
                        ' -2v-11a2 2 0 0 1 2 -2"/></svg>')
                    Items = <
                      item
                        Caption = 'Active'
                        Items = <>
                      end
                      item
                        Caption = 'Archived'
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Team'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                        'le cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 8 6"/' +
                        '></svg>')
                    Items = <
                      item
                        Caption = 'Members'
                        Items = <>
                      end
                      item
                        Caption = 'Roles'
                        Items = <>
                      end
                      item
                        Caption = 'Invites'
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Messages'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                        ' x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6l9 ' +
                        '-6"/></svg>')
                    Badge = '3'
                    Items = <>
                  end
                  item
                    Caption = 'Settings'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                        'le cx="12" cy="12" r="3"/><path d="M12 3v3M12 18v3M3 12h3M18 12h' +
                        '3M5.6 5.6l2.1 2.1M16.3 16.3l2.1 2.1M5.6 18.4l2.1 -2.1M16.3 7.7l2' +
                        '.1 -2.1"/></svg>')
                    Items = <>
                  end>
                OnItemClick = ed_MenuItemClick
              end
            end
          end
        end
        object tabMenuExample4: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 1356
          Height = 648
          TabOrder = 3
          Caption = 'Drawer icons'
          object di_pnlSidebar: TDaisyPanel
            Left = 24
            Top = 12
            Width = 700
            Height = 460
            CornerRadius = 0
            ShadowSize = 0
            TabOrder = 0
            Style = dsOutline
            object di_pnlPage: TDaisyPanel
              Left = 0
              Top = 0
              Width = 700
              Height = 460
              CornerRadius = 0
              ShadowSize = 0
              Align = alClient
              TabOrder = 0
              Style = dsGhost
              object di_btnToggle: TDaisyButton
                Left = 16
                Top = 16
                Width = 130
                Height = 40
                Cursor = crHandPoint
                TabOrder = 0
                TabStop = True
                OnClick = di_ToggleClick
                Caption = 'Icons only'
                SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
              end
              object di_btnFlyout: TDaisyButton
                Left = 160
                Top = 16
                Width = 170
                Height = 40
                Cursor = crHandPoint
                TabOrder = 4
                TabStop = True
                OnClick = di_FlyoutClick
                Caption = 'Flyout: text'
                SVG.Strings = (
                  
                    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                    'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                    ' d="M4 6h16M4 12h16M4 18h16"/></svg>')
              end
              object di_lblTitle: TDaisyLabel
                Left = 16
                Top = 76
                Width = 104
                Height = 25
                SizeKind = dzLG
                TabOrder = 1
                Caption = 'Drawer icons'
              end
              object di_lblText: TDaisyLabel
                Left = 16
                Top = 108
                Width = 388
                Height = 19
                TabOrder = 3
                Caption = 'Collapse the drawer to icons only, then hover Projects or Team.'
                Muted = True
              end
              object di_lblText2: TDaisyLabel
                Left = 16
                Top = 132
                Width = 484
                Height = 19
                TabOrder = 2
                Caption = 
                  'The second button makes the flyout icons only too; the captions ' +
                  'become hints.'
                Muted = True
              end
            end
            object di_drwSidebar: TDaisyDrawer
              Left = 0
              Top = 0
              Width = 220
              Height = 460
              TabOrder = 1
              Mode = ddmInline
              Open = True
              SideWidth = 220
              RailWidth = 64
              OnChange = di_Change
              object di_mnSidebar: TDaisyMenu
                Left = 0
                Top = 0
                Width = 220
                Height = 460
                Align = alClient
                TabOrder = 0
                Items = <
                  item
                    Caption = 'Dashboard'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                        ' d="M3 12l9 -9l9 9"/><path d="M5 10v10h14v-10"/></svg>')
                    Active = True
                    Items = <>
                  end
                  item
                    Caption = 'Projects'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                        ' d="M5 4h4l3 3h7a2 2 0 0 1 2 2v8a2 2 0 0 1 -2 2h-14a2 2 0 0 1 -2' +
                        ' -2v-11a2 2 0 0 1 2 -2"/></svg>')
                    Items = <
                      item
                        Caption = 'Active'
                        Icon.SVG.Strings = (
                          
                            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                            'le cx="12" cy="12" r="9"/><path d="M9 12l2 2l4 -4"/></svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Archived'
                        Icon.SVG.Strings = (
                          
                            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                            ' x="3" y="4" width="18" height="4" rx="1"/><path d="M5 8v11h14v-' +
                            '11"/><path d="M10 12h4"/></svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Team'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                        'le cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 8 6"/' +
                        '></svg>')
                    Items = <
                      item
                        Caption = 'Members'
                        Icon.SVG.Strings = (
                          
                            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                            'le cx="9" cy="8" r="3"/><path d="M3 20c0 -3.5 3 -5 6 -5s6 1.5 6 ' +
                            '5"/><path d="M16 5a3 3 0 0 1 0 6"/><path d="M18 15c2 .5 3 2 3 5"' +
                            '/></svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Roles'
                        Icon.SVG.Strings = (
                          
                            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><path' +
                            ' d="M12 3l8 3v6c0 5 -3.5 8 -8 9c-4.5 -1 -8 -4 -8 -9v-6z"/></svg>')
                        Items = <>
                      end
                      item
                        Caption = 'Invites'
                        Icon.SVG.Strings = (
                          
                            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                            'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                            'le cx="9" cy="8" r="4"/><path d="M3 21c0 -4 3 -6 6 -6"/><path d=' +
                            '"M17 14v6M14 17h6"/></svg>')
                        Items = <>
                      end>
                  end
                  item
                    Caption = 'Messages'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><rect' +
                        ' x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9 6l9 ' +
                        '-6"/></svg>')
                    Badge = '3'
                    Items = <>
                  end
                  item
                    Caption = 'Settings'
                    Icon.SVG.Strings = (
                      
                        '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                        'e-width="2" stroke-linecap="round" stroke-linejoin="round"><circ' +
                        'le cx="12" cy="12" r="3"/><path d="M12 3v3M12 18v3M3 12h3M18 12h' +
                        '3M5.6 5.6l2.1 2.1M16.3 16.3l2.1 2.1M5.6 18.4l2.1 -2.1M16.3 7.7l2' +
                        '.1 -2.1"/></svg>')
                    Items = <>
                  end>
                OnItemClick = ed_MenuItemClick
              end
            end
          end
        end
      end
    end
    object tabPagecontrol: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 6
      Caption = 'Page control'
      object pageStyle0: TDaisyPageControl
        Left = 24
        Top = 24
        Width = 620
        Height = 250
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        TabStyle = dtsNone
        object pageStyle0Sheet0: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 0
          Caption = 'Overview'
          object pageStyle0Help0: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'None tabs - Overview. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle0Sheet1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 1
          Caption = 'Details'
          object pageStyle0Help1: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'None tabs - Details. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle0Sheet2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 2
          Caption = 'Settings'
          object pageStyle0Help2: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'None tabs - Settings. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
      end
      object pageStyle1: TDaisyPageControl
        Left = 674
        Top = 24
        Width = 620
        Height = 250
        TabOrder = 1
        TabStop = True
        ActivePageIndex = 0
        TabStyle = dtsBox
        object pageStyle1Sheet0: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 618
          Height = 202
          TabOrder = 0
          Caption = 'Overview'
          Bordered = False
          object pageStyle1Help0: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Box tabs - Overview. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle1Sheet1: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 618
          Height = 202
          TabOrder = 1
          Caption = 'Details'
          Bordered = False
          object pageStyle1Help1: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Box tabs - Details. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle1Sheet2: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 618
          Height = 202
          TabOrder = 2
          Caption = 'Settings'
          Bordered = False
          object pageStyle1Help2: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Box tabs - Settings. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
      end
      object pageStyle2: TDaisyPageControl
        Left = 24
        Top = 304
        Width = 620
        Height = 250
        TabOrder = 2
        TabStop = True
        ActivePageIndex = 0
        object pageStyle2Sheet0: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 0
          Caption = 'Overview'
          object pageStyle2Help0: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 
              'Border tabs - Overview. These are persisted, editable tab sheets' +
              '.'
            AutoFit = False
          end
        end
        object pageStyle2Sheet1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 1
          Caption = 'Details'
          object pageStyle2Help1: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Border tabs - Details. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle2Sheet2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 2
          Caption = 'Settings'
          object pageStyle2Help2: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 
              'Border tabs - Settings. These are persisted, editable tab sheets' +
              '.'
            AutoFit = False
          end
        end
      end
      object pageStyle3: TDaisyPageControl
        Left = 674
        Top = 304
        Width = 620
        Height = 250
        TabOrder = 3
        TabStop = True
        ActivePageIndex = 0
        TabStyle = dtsLift
        object pageStyle3Sheet0: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 0
          Caption = 'Overview'
          object pageStyle3Help0: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Lift tabs - Overview. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle3Sheet1: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 1
          Caption = 'Details'
          object pageStyle3Help1: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Lift tabs - Details. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
        object pageStyle3Sheet2: TDaisyTabSheet
          Left = 1
          Top = 41
          Width = 618
          Height = 208
          TabOrder = 2
          Caption = 'Settings'
          object pageStyle3Help2: TDaisyLabel
            Left = 24
            Top = 24
            Width = 560
            Height = 36
            TabOrder = 0
            Caption = 'Lift tabs - Settings. These are persisted, editable tab sheets.'
            AutoFit = False
          end
        end
      end
    end
    object tabPagination: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 7
      Caption = 'Pagination'
      object b1_lblNavPagination: TLabel
        Left = 24
        Top = 16
        Width = 84
        Height = 21
        Caption = 'Pagination'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_pagBasic: TDaisyPagination
        Left = 24
        Top = 48
        Width = 470
        Height = 40
        TabOrder = 0
        TabStop = True
        CurrentPage = 4
        PrevCaption = #171
        NextCaption = #187
        OnChange = b1_PageChange
      end
      object b1_pagSmall: TDaisyPagination
        Left = 24
        Top = 96
        Width = 470
        Height = 32
        Variant = dvPrimary
        SizeKind = dzSM
        TabOrder = 1
        TabStop = True
        PageCount = 20
        CurrentPage = 10
        PrevCaption = #171
        NextCaption = #187
        OnChange = b1_PageChange
      end
      object b1_pagPrevNext: TDaisyPagination
        Left = 24
        Top = 136
        Width = 300
        Height = 40
        TabOrder = 2
        TabStop = True
        PageCount = 5
        ShowPageNumbers = False
        PrevCaption = 'Previous'
        NextCaption = 'Next'
        OnChange = b1_PageChange
      end
      object b1_pagSeparate: TDaisyPagination
        Left = 24
        Top = 184
        Width = 470
        Height = 40
        Variant = dvSecondary
        TabOrder = 3
        TabStop = True
        Background = dbBase200
        Bordered = False
        PageCount = 7
        CurrentPage = 2
        PrevCaption = #171
        NextCaption = #187
        Joined = False
        OnChange = b1_PageChange
      end
    end
    object tabPopupmenu: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 8
      Caption = 'Popup menu'
      object ed_pnlRightClick: TDaisyPanel
        Left = 24
        Top = 16
        Width = 300
        Height = 140
        TabOrder = 0
        Bordered = False
        object ed_lblRightClick: TDaisyLabel
          Left = 16
          Top = 16
          Width = 256
          Height = 19
          TabOrder = 0
          Caption = 'Right-click this panel for the popup menu'
        end
      end
      object ed_ppMenu: TDaisyPopupMenu
        Left = 1240
        Top = 60
        Width = 36
        Height = 36
        TabOrder = 1
        Items = <
          item
            Caption = 'Cut'
            Icon.Emoji = #9986
            ShortCut = 'Ctrl+X'
            Items = <>
          end
          item
            Caption = 'Copy'
            Icon.Emoji = #55357#56523
            ShortCut = 'Ctrl+C'
            Items = <>
          end
          item
            Caption = 'Paste'
            Icon.Emoji = #55357#56523
            ShortCut = 'Ctrl+V'
            Items = <>
          end
          item
            Caption = '-'
            Items = <>
          end
          item
            Caption = 'Delete'
            Icon.Emoji = #55357#56785
            Items = <>
          end>
        Target = ed_pnlRightClick
        OnItemClick = ed_MenuItemClick
      end
    end
    object tabSteps: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 9
      Caption = 'Steps'
      object b1_lblNavSteps: TLabel
        Left = 24
        Top = 56
        Width = 41
        Height = 21
        Caption = 'Steps'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object b1_lblStepsResponsive: TLabel
        Left = 738
        Top = 16
        Width = 203
        Height = 15
        Caption = 'Vertical because it is narrower than 300'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
      end
      object b1_stepsIcons: TDaisySteps
        Left = 24
        Top = 88
        Width = 440
        Height = 64
        TabOrder = 0
        Items = <
          item
            Caption = 'Register'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              
                '<circle cx="12" cy="8" r="4"/><path d="M4 21c0 -4 4 -6 8 -6s8 2 ' +
                '8 6"/></svg>')
          end
          item
            Caption = 'Choose plan'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              '<circle cx="11" cy="11" r="7"/><path d="M21 21l-5 -5"/></svg>')
          end
          item
            Caption = 'Purchase'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="2" stroke-linecap="round" stroke-linejoin="round">'
              
                '<rect x="3" y="5" width="18" height="14" rx="2"/><path d="M3 7l9' +
                ' 6l9 -6"/></svg>')
          end>
        ActiveStep = 2
      end
      object b1_stepsColors: TDaisySteps
        Left = 24
        Top = 168
        Width = 440
        Height = 64
        TabOrder = 1
        Items = <
          item
            Caption = 'Step 1'
            Content = '$'
          end
          item
            Caption = 'Step 2'
            Content = '?'
          end
          item
            Caption = 'Step 3'
            Content = '*'
          end
          item
            Caption = 'Failed'
            Content = '!'
            Variant = dvError
          end>
        ActiveStep = 3
        ActiveVariant = dvSecondary
      end
      object b1_stepsVertical: TDaisySteps
        Left = 488
        Top = 40
        Width = 220
        Height = 192
        TabOrder = 2
        Items = <
          item
            Caption = 'Register'
          end
          item
            Caption = 'Choose plan'
          end
          item
            Caption = 'Purchase'
          end>
        Orientation = dsoVertical
        ActiveStep = 2
        ActiveVariant = dvAccent
      end
      object b1_stepsResponsive: TDaisySteps
        Left = 738
        Top = 40
        Width = 220
        Height = 192
        TabOrder = 3
        Items = <
          item
            Caption = 'Cart'
          end
          item
            Caption = 'Address'
          end
          item
            Caption = 'Payment'
          end>
        ActiveStep = 2
        ActiveVariant = dvSuccess
        BreakWidth = 300
      end
    end
    object tabTabsheet: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 690
      TabOrder = 10
      Caption = 'Tab sheet'
      Bordered = False
      object sheetExamples: TDaisyPageControl
        Left = 24
        Top = 24
        Width = 1000
        Height = 360
        TabOrder = 0
        TabStop = True
        ActivePageIndex = 0
        TabStyle = dtsBox
        object sheetExample0: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 998
          Height = 312
          TabOrder = 0
          Caption = 'Plain'
          object sheetHelp0: TDaisyLabel
            Left = 24
            Top = 24
            Width = 920
            Height = 36
            TabOrder = 0
            Caption = 'A standard tab sheet: select another tab to switch pages.'
            AutoFit = False
          end
        end
        object sheetExample1: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 998
          Height = 312
          TabOrder = 1
          Caption = 'Custom color'
          TabColor = 8438015
          object sheetHelp1: TDaisyLabel
            Left = 24
            Top = 24
            Width = 920
            Height = 36
            TabOrder = 0
            Caption = 'This tab sheet sets its own TabColor.'
            AutoFit = False
          end
        end
        object sheetExample2: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 998
          Height = 312
          Enabled = False
          TabOrder = 2
          Caption = 'Disabled content'
          object sheetHelp2: TDaisyLabel
            Left = 24
            Top = 24
            Width = 920
            Height = 36
            TabOrder = 0
            Caption = 'This tab sheet has Enabled = False.'
            AutoFit = False
          end
        end
        object sheetExample3: TDaisyTabSheet
          Left = 1
          Top = 47
          Width = 998
          Height = 312
          TabOrder = 3
          Caption = 'Hidden'
          TabVisible = False
          object sheetHelp3: TDaisyLabel
            Left = 24
            Top = 24
            Width = 920
            Height = 36
            TabOrder = 0
            Caption = 
              'This tab sheet has TabVisible = False. Reveal it in the Object I' +
              'nspector.'
            AutoFit = False
          end
        end
      end
    end
  end
  object demoActions: TActionList
    Left = 1200
    Top = 16
    object ed_actNew: TAction
      Caption = 'New'
      ShortCut = 16462
      OnExecute = ed_MenuActionExecute
    end
    object ed_actAutoSave: TAction
      AutoCheck = True
      Caption = 'Auto save'
      Checked = True
      OnExecute = ed_MenuActionExecute
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1280
    Top = 16
  end
end
