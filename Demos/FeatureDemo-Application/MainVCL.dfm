object UseCaseForm: TUseCaseForm
  Left = 0
  Top = 0
  Caption = 'FeatureDemo-Application-VCL'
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
      TabOrder = 6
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
        'Application / Interactive local sample. Change theme or select a' +
        'nother tab.'
      AutoFit = False
      Muted = True
    end
    object btnNavigation: TDaisyButton
      Left = 1140
      Top = 20
      Width = 196
      Height = 40
      Cursor = crHandPoint
      Variant = dvPrimary
      TabOrder = 5
      TabStop = True
      OnClick = ToggleNavigation
      Style = dsOutline
      Caption = 'Toggle sidebar'
    end
  end
  object shellHost: TDaisyPanel
    Left = 0
    Top = 108
    Width = 1360
    Height = 792
    CornerRadius = 0
    ShadowSize = 0
    Align = alClient
    TabOrder = 1
    Style = dsGhost
    object pcMain: TDaisyPageControl
      Left = 0
      Top = 0
      Width = 1360
      Height = 792
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = []
      TabOrder = 0
      TabStop = True
      ActivePageIndex = 0
      OnChange = PageChanged
      object tabWorkspace: TDaisyTabSheet
        Left = 1
        Top = 41
        Width = 1358
        Height = 750
        TabOrder = 0
        Caption = 'Workspace'
        object lblWorkspace: TDaisyLabel
          Left = 20
          Top = 14
          Width = 1000
          Height = 32
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Workspace / Overview'
          AutoFit = False
        end
        object pnlWorkspaceHero: TDaisyPanel
          Left = 16
          Top = 66
          Width = 1106
          Height = 100
          Variant = dvPrimary
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 1
          Style = dsSoft
          object lblWorkspaceHero: TDaisyLabel
            Left = 24
            Top = 16
            Width = 900
            Height = 32
            SizeKind = dzXL
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'Build better, together.'
            AutoFit = False
          end
          object lblWorkspaceNote: TDaisyLabel
            Left = 24
            Top = 58
            Width = 1050
            Height = 28
            TabOrder = 1
            Caption = 
              'A native application shell with collapsible navigation, projects' +
              ' and a team inbox.'
            AutoFit = False
            Muted = True
          end
        end
        object statWorkspace: TDaisyStat
          Left = 16
          Top = 182
          Width = 1106
          Height = 112
          TabOrder = 2
          Items = <
            item
              Title = 'Active projects'
              Value = '4'
              Description = 'Across your workspace'
              FigureVariant = dvPrimary
            end
            item
              Title = 'Tasks completed'
              Value = '128'
              Description = 'This month'
              FigureVariant = dvSuccess
            end
            item
              Title = 'Team members'
              Value = '12'
              Description = '3 online now'
              FigureVariant = dvSecondary
            end>
          AutoFit = False
        end
        object pnlDelivery: TDaisyPanel
          Left = 16
          Top = 310
          Width = 646
          Height = 260
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 3
          Style = dsOutline
          object lblDelivery: TDaisyLabel
            Left = 20
            Top = 14
            Width = 600
            Height = 28
            SizeKind = dzLG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'Delivery velocity'
            AutoFit = False
          end
          object chartDelivery: TDaisyChart
            Left = 10
            Top = 52
            Width = 626
            Height = 194
            TabOrder = 1
            ChartType = dctColumn
            Series = <
              item
                Name = 'Completed'
                Data = '18,24,32,28'
                Variant = dvPrimary
              end
              item
                Name = 'Planned'
                Data = '22,26,30,30'
                Variant = dvSecondary
              end>
            Labels.Strings = (
              'Week 1'
              'Week 2'
              'Week 3'
              'Week 4')
          end
        end
        object listWorkspace: TDaisyList
          Left = 678
          Top = 310
          Width = 444
          Height = 260
          TabOrder = 4
          Items = <
            item
              Title = 'Design review'
              Subtitle = 'Today  /  14:00'
              Description = 'Review the onboarding prototype.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Release readiness'
              Subtitle = 'Tomorrow  /  09:30'
              Description = 'Walk through the launch checklist.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Team retrospective'
              Subtitle = 'Friday  /  15:00'
              Description = 'Celebrate wins and share ideas.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end>
          Header = 'UP NEXT'
          UppercaseSubtitle = False
          AutoHeight = False
        end
        object alertWorkspace: TDaisyAlert
          Left = 16
          Top = 602
          Width = 1106
          Height = 80
          Variant = dvInfo
          TabOrder = 5
          Style = dsSoft
          Caption = 
            'Use the sidebar or tabs. Toggle sidebar to switch between full n' +
            'avigation and an icon rail.'
        end
      end
      object tabProjects: TDaisyTabSheet
        Left = 1
        Top = 41
        Width = 1358
        Height = 750
        TabOrder = 1
        Caption = 'Projects'
        object lblProjects: TDaisyLabel
          Left = 20
          Top = 16
          Width = 1000
          Height = 36
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Projects'
          AutoFit = False
        end
        object lblProjectsNote: TDaisyLabel
          Left = 20
          Top = 60
          Width = 1060
          Height = 30
          TabOrder = 1
          Caption = 
            'A collection-backed table beside a designer-editable create-proj' +
            'ect form.'
          AutoFit = False
          Muted = True
        end
        object tblProjects: TDaisyTable
          Left = 16
          Top = 116
          Width = 706
          Height = 406
          TabOrder = 2
          Columns = <
            item
              Caption = 'Project'
              Width = 250
            end
            item
              Caption = 'Owner'
              Width = 145
            end
            item
              Caption = 'Progress'
              Width = 110
            end
            item
              Caption = 'Status'
              Width = 150
              Kind = ckBadge
            end>
          Rows = <
            item
              Cells.Strings = (
                'Website refresh'
                'Morgan'
                '72%'
                'In progress')
            end
            item
              Cells.Strings = (
                'Mobile onboarding'
                'Alex'
                '44%'
                'In progress')
            end
            item
              Cells.Strings = (
                'Design system'
                'Jordan'
                '90%'
                'Review')
            end
            item
              Cells.Strings = (
                'API documentation'
                'Sam'
                '100%'
                'Complete')
            end>
          Zebra = True
          HoverRows = True
          AutoHeight = False
        end
        object pnlNewProject: TDaisyPanel
          Left = 742
          Top = 116
          Width = 380
          Height = 406
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 3
          Style = dsSoft
          object lblNewProject: TDaisyLabel
            Left = 24
            Top = 22
            Width = 332
            Height = 32
            SizeKind = dzLG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'Create a project'
            AutoFit = False
          end
          object edtProjectNameLabel: TDaisyLabel
            Left = 24
            Top = 86
            Width = 332
            Height = 24
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 1
            Caption = 'Project name'
            AutoFit = False
          end
          object edtProjectName: TDaisyTextInput
            Left = 24
            Top = 116
            Width = 332
            Height = 46
            Cursor = crIBeam
            TabOrder = 2
            TabStop = True
            Text = ''
            Placeholder = 'Project name'
            AutoFit = False
          end
          object selPriority: TDaisySelect
            Left = 24
            Top = 200
            Width = 332
            Height = 40
            Hint = ''
            TabOrder = 3
            TabStop = True
            Items.Strings = (
              'Normal'
              'High'
              'Low')
            SVGItems = <>
            ItemIndex = 0
            Placeholder = 'Pick one'
            LabelText = 'Priority'
            LabelMode = slmBefore
            AutoFit = False
            OnChange = PriorityChange
          end
          object btnAddProject: TDaisyButton
            Left = 24
            Top = 284
            Width = 332
            Height = 40
            Cursor = crHandPoint
            Variant = dvPrimary
            TabOrder = 4
            TabStop = True
            OnClick = AddProjectClick
            Caption = 'Add project'
          end
        end
        object alertProjects: TDaisyAlert
          Left = 16
          Top = 554
          Width = 1106
          Height = 76
          Variant = dvInfo
          TabOrder = 4
          Style = dsSoft
          Caption = 
            'New projects are added locally and disappear when the demo close' +
            's.'
        end
      end
      object tabInbox: TDaisyTabSheet
        Left = 1
        Top = 41
        Width = 1358
        Height = 750
        TabOrder = 2
        Caption = 'Team inbox'
        object lblInbox: TDaisyLabel
          Left = 20
          Top = 16
          Width = 1000
          Height = 36
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Team inbox'
          AutoFit = False
        end
        object listThreads: TDaisyList
          Left = 16
          Top = 90
          Width = 300
          Height = 444
          TabOrder = 1
          Items = <
            item
              Title = 'Design team'
              Subtitle = '3 members online'
              Description = 'Launch assets are ready for review.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Project updates'
              Subtitle = 'Workspace activity'
              Description = 'Share a short progress update.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Help & ideas'
              Subtitle = 'Support channel'
              Description = 'Ask a question or suggest an idea.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end>
          Header = 'CHANNELS'
          UppercaseSubtitle = False
          AutoHeight = False
          OnItemClick = ThreadClick
        end
        object pnlConversation: TDaisyPanel
          Left = 336
          Top = 90
          Width = 786
          Height = 540
          CornerRadius = 12
          ShadowSize = 0
          TabOrder = 2
          Style = dsOutline
          object lblConversation: TDaisyLabel
            Left = 24
            Top = 16
            Width = 738
            Height = 34
            SizeKind = dzLG
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -14
            Font.Name = 'Segoe UI'
            Font.Style = [fsBold]
            TabOrder = 0
            Caption = 'Design team'
            AutoFit = False
          end
          object chatIncoming: TDaisyChatBubble
            Left = 20
            Top = 70
            Width = 746
            Height = 140
            TabOrder = 1
            Caption = 'The launch assets are ready. Can you review the final colours?'
            Header = 'Alex Rivera'
            HeaderTime = '09:42'
            AvatarText = 'AR'
            AutoHeight = False
          end
          object chatPrevious: TDaisyChatBubble
            Left = 20
            Top = 222
            Width = 746
            Height = 118
            Variant = dvPrimary
            TabOrder = 2
            Caption = 'They look great. I will check the Dark theme next.'
            Placement = cpEnd
            Header = 'Morgan'
            HeaderTime = '09:44'
            AvatarText = 'MO'
            AutoHeight = False
          end
          object chatReply: TDaisyChatBubble
            Left = 20
            Top = 352
            Width = 746
            Height = 118
            Variant = dvSecondary
            TabOrder = 3
            Caption = 'Type a reply below to replace this local preview.'
            Placement = cpEnd
            Header = 'Your next reply'
            AvatarText = 'MO'
            AutoHeight = False
          end
        end
        object edtReply: TDaisyTextInput
          Left = 336
          Top = 650
          Width = 610
          Height = 46
          Cursor = crIBeam
          TabOrder = 3
          TabStop = True
          Text = ''
          Placeholder = 'Write a local reply...'
          AutoFit = False
        end
        object btnSendReply: TDaisyButton
          Left = 962
          Top = 650
          Width = 160
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = SendReplyClick
          Caption = 'Send reply'
        end
        object lblReplyStatus: TDaisyLabel
          Left = 336
          Top = 706
          Width = 780
          Height = 26
          TabOrder = 5
          Caption = 'Messages are a local preview; nothing is sent.'
          AutoFit = False
          Muted = True
        end
      end
    end
    object drawerNavigation: TDaisyDrawer
      Left = 0
      Top = 0
      Width = 220
      Height = 792
      TabOrder = 1
      Mode = ddmInline
      Open = True
      SideWidth = 220
      RailWidth = 64
      OnChange = NavigationChanged
      DesignSize = (
        220
        792)
      object lblNavigationBrand: TDaisyLabel
        Left = 16
        Top = 20
        Width = 190
        Height = 38
        SizeKind = dzLG
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 0
        Caption = 'DAISY / STUDIO'
        AutoFit = False
      end
      object menuNavigation: TDaisyMenu
        Left = 8
        Top = 92
        Width = 204
        Height = 250
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
        Background = dbBase200
        Items = <
          item
            Caption = 'Workspace'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<path d="M3 11l9-8 9 8v10h-7v-7h-4v7H3z"/>'
              '</svg>')
            Active = True
            Items = <>
          end
          item
            Caption = 'Projects'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              
                '<rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3' +
                '" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" heig' +
                'ht="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/>'
              '</svg>')
            Tag = 1
            Items = <>
          end
          item
            Caption = 'Team inbox'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<path d="M4 3h16v13H9l-5 5zM8 7h8M8 11h5"/>'
              '</svg>')
            Tag = 2
            Items = <>
          end>
        Bordered = False
        AutoFit = False
        OnItemClick = NavigationClick
      end
      object lblNavigationFoot: TDaisyLabel
        Left = 16
        Top = 682
        Width = 190
        Height = 70
        TabOrder = 2
        Caption = 'Local workspace. Everything stays here.'
        WordWrap = True
        AutoFit = False
        Muted = True
      end
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1064
    Top = 24
  end
end
