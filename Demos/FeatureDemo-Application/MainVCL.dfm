object UseCaseForm: TUseCaseForm
  Caption = 'FeatureDemo-Application-VCL'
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
      Caption = 'Application / Interactive local sample. Change theme or select another tab.'
      AutoFit = False
      SizeKind = dzMD
      Muted = True
    end
    object btnNavigation: TDaisyButton
      Left = 1140
      Top = 20
      Width = 196
      Height = 40
      TabOrder = 5
      Caption = 'Toggle sidebar'
      OnClick = ToggleNavigation
      Variant = dvPrimary
      Style = dsOutline
      Tag = 0
      TabStop = True
    end
  end
  object shellHost: TDaisyPanel
    Left = 0
    Top = 108
    Width = 1360
    Height = 792
    TabOrder = 1
    Align = alClient
    Style = dsGhost
    CornerRadius = 0
    ShadowSize = 0
    object pcMain: TDaisyPageControl
      Left = 220
      Top = 0
      Width = 1140
      Height = 792
      TabOrder = 0
      Font.Name = 'Segoe UI'
      Font.Height = -14
      Align = alClient
      ActivePageIndex = 0
      TabStyle = dtsBorder
      OnChange = PageChanged
      object tabWorkspace: TDaisyTabSheet
        Left = 0
        Top = 0
        Width = 1138
        Height = 752
        TabOrder = 0
        Caption = 'Workspace'
        object lblWorkspace: TDaisyLabel
          Left = 20
          Top = 14
          Width = 1000
          Height = 32
          TabOrder = 0
          Caption = 'Workspace / Overview'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object pnlWorkspaceHero: TDaisyPanel
          Left = 16
          Top = 66
          Width = 1106
          Height = 100
          TabOrder = 1
          Style = dsSoft
          Variant = dvPrimary
          CornerRadius = 12
          ShadowSize = 0
          object lblWorkspaceHero: TDaisyLabel
            Left = 24
            Top = 16
            Width = 900
            Height = 32
            TabOrder = 0
            Caption = 'Build better, together.'
            AutoFit = False
            SizeKind = dzXL
            Muted = False
            Font.Style = [fsBold]
          end
          object lblWorkspaceNote: TDaisyLabel
            Left = 24
            Top = 58
            Width = 1050
            Height = 28
            TabOrder = 1
            Caption = 'A native application shell with collapsible navigation, projects and a team inbox.'
            AutoFit = False
            SizeKind = dzMD
            Muted = True
          end
        end
        object statWorkspace: TDaisyStat
          Left = 16
          Top = 182
          Width = 1106
          Height = 112
          TabOrder = 2
          AutoFit = False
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
        end
        object pnlDelivery: TDaisyPanel
          Left = 16
          Top = 310
          Width = 646
          Height = 260
          TabOrder = 3
          Style = dsOutline
          Variant = dvDefault
          CornerRadius = 12
          ShadowSize = 0
          object lblDelivery: TDaisyLabel
            Left = 20
            Top = 14
            Width = 600
            Height = 28
            TabOrder = 0
            Caption = 'Delivery velocity'
            AutoFit = False
            SizeKind = dzLG
            Muted = False
            Font.Style = [fsBold]
          end
          object chartDelivery: TDaisyChart
            Left = 10
            Top = 52
            Width = 626
            Height = 194
            TabOrder = 1
            ChartType = dctColumn
            Labels.Strings = (
              'Week 1'
              'Week 2'
              'Week 3'
              'Week 4'
            )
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
            LegendPosition = dlpBottom
            ShowGrid = True
          end
        end
        object listWorkspace: TDaisyList
          Left = 678
          Top = 310
          Width = 444
          Height = 260
          TabOrder = 4
          Header = 'UP NEXT'
          AutoHeight = False
          UppercaseSubtitle = False
          Items = <
            item
              Title = 'Design review'
              Subtitle = 'Today  /  14:00'
              Description = 'Review the onboarding prototype.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Release readiness'
              Subtitle = 'Tomorrow  /  09:30'
              Description = 'Walk through the launch checklist.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Team retrospective'
              Subtitle = 'Friday  /  15:00'
              Description = 'Celebrate wins and share ideas.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end>
        end
        object alertWorkspace: TDaisyAlert
          Left = 16
          Top = 602
          Width = 1106
          Height = 80
          TabOrder = 5
          Caption = 'Use the sidebar or tabs. Toggle sidebar to switch between full navigation and an icon rail.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
      object tabProjects: TDaisyTabSheet
        Left = 0
        Top = 0
        Width = 1138
        Height = 752
        TabOrder = 1
        Caption = 'Projects'
        object lblProjects: TDaisyLabel
          Left = 20
          Top = 16
          Width = 1000
          Height = 36
          TabOrder = 0
          Caption = 'Projects'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object lblProjectsNote: TDaisyLabel
          Left = 20
          Top = 60
          Width = 1060
          Height = 30
          TabOrder = 1
          Caption = 'A collection-backed table beside a designer-editable create-project form.'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object tblProjects: TDaisyTable
          Left = 16
          Top = 116
          Width = 706
          Height = 406
          TabOrder = 2
          AutoHeight = False
          Zebra = True
          HoverRows = True
          Bordered = True
          Columns = <
            item
              Caption = 'Project'
              Width = 250
              Kind = ckText
            end
            item
              Caption = 'Owner'
              Width = 145
              Kind = ckText
            end
            item
              Caption = 'Progress'
              Width = 110
              Kind = ckText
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
                'In progress'
              )
            end
            item
              Cells.Strings = (
                'Mobile onboarding'
                'Alex'
                '44%'
                'In progress'
              )
            end
            item
              Cells.Strings = (
                'Design system'
                'Jordan'
                '90%'
                'Review'
              )
            end
            item
              Cells.Strings = (
                'API documentation'
                'Sam'
                '100%'
                'Complete'
              )
            end>
        end
        object pnlNewProject: TDaisyPanel
          Left = 742
          Top = 116
          Width = 380
          Height = 406
          TabOrder = 3
          Style = dsSoft
          Variant = dvDefault
          CornerRadius = 12
          ShadowSize = 0
          object lblNewProject: TDaisyLabel
            Left = 24
            Top = 22
            Width = 332
            Height = 32
            TabOrder = 0
            Caption = 'Create a project'
            AutoFit = False
            SizeKind = dzLG
            Muted = False
            Font.Style = [fsBold]
          end
          object edtProjectNameLabel: TDaisyLabel
            Left = 24
            Top = 86
            Width = 332
            Height = 24
            TabOrder = 1
            Caption = 'Project name'
            AutoFit = False
            SizeKind = dzMD
            Muted = False
            Font.Style = [fsBold]
          end
          object edtProjectName: TDaisyTextInput
            Left = 24
            Top = 116
            Width = 332
            Height = 46
            TabOrder = 2
            Placeholder = 'Project name'
            Text = ''
            AutoFit = False
            TabStop = True
          end
          object selPriority: TDaisySelect
            Left = 24
            Top = 200
            Width = 332
            Height = 40
            TabOrder = 3
            LabelMode = slmBefore
            LabelText = 'Priority'
            Items.Strings = (
              'Normal'
              'High'
              'Low'
            )
            ItemIndex = 0
            OnChange = PriorityChange
            AutoFit = False
            TabStop = True
          end
          object btnAddProject: TDaisyButton
            Left = 24
            Top = 284
            Width = 332
            Height = 40
            TabOrder = 4
            Caption = 'Add project'
            OnClick = AddProjectClick
            Variant = dvPrimary
            Style = dsSolid
            Tag = 0
            TabStop = True
          end
        end
        object alertProjects: TDaisyAlert
          Left = 16
          Top = 554
          Width = 1106
          Height = 76
          TabOrder = 4
          Caption = 'New projects are added locally and disappear when the demo closes.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
      object tabInbox: TDaisyTabSheet
        Left = 0
        Top = 0
        Width = 1138
        Height = 752
        TabOrder = 2
        Caption = 'Team inbox'
        object lblInbox: TDaisyLabel
          Left = 20
          Top = 16
          Width = 1000
          Height = 36
          TabOrder = 0
          Caption = 'Team inbox'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object listThreads: TDaisyList
          Left = 16
          Top = 90
          Width = 300
          Height = 444
          TabOrder = 1
          Header = 'CHANNELS'
          AutoHeight = False
          UppercaseSubtitle = False
          Items = <
            item
              Title = 'Design team'
              Subtitle = '3 members online'
              Description = 'Launch assets are ready for review.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Project updates'
              Subtitle = 'Workspace activity'
              Description = 'Share a short progress update.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Help & ideas'
              Subtitle = 'Support channel'
              Description = 'Ask a question or suggest an idea.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end>
          OnItemClick = ThreadClick
        end
        object pnlConversation: TDaisyPanel
          Left = 336
          Top = 90
          Width = 786
          Height = 540
          TabOrder = 2
          Style = dsOutline
          Variant = dvDefault
          CornerRadius = 12
          ShadowSize = 0
          object lblConversation: TDaisyLabel
            Left = 24
            Top = 16
            Width = 738
            Height = 34
            TabOrder = 0
            Caption = 'Design team'
            AutoFit = False
            SizeKind = dzLG
            Muted = False
            Font.Style = [fsBold]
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
            TabOrder = 2
            Caption = 'They look great. I will check the Dark theme next.'
            Header = 'Morgan'
            HeaderTime = '09:44'
            AvatarText = 'MO'
            Placement = cpEnd
            Variant = dvPrimary
            AutoHeight = False
          end
          object chatReply: TDaisyChatBubble
            Left = 20
            Top = 352
            Width = 746
            Height = 118
            TabOrder = 3
            Caption = 'Type a reply below to replace this local preview.'
            Header = 'Your next reply'
            HeaderTime = ''
            AvatarText = 'MO'
            Placement = cpEnd
            Variant = dvSecondary
            AutoHeight = False
          end
        end
        object edtReply: TDaisyTextInput
          Left = 336
          Top = 650
          Width = 610
          Height = 46
          TabOrder = 3
          Placeholder = 'Write a local reply...'
          AutoFit = False
          TabStop = True
        end
        object btnSendReply: TDaisyButton
          Left = 962
          Top = 650
          Width = 160
          Height = 40
          TabOrder = 4
          Caption = 'Send reply'
          OnClick = SendReplyClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
        object lblReplyStatus: TDaisyLabel
          Left = 336
          Top = 706
          Width = 780
          Height = 26
          TabOrder = 5
          Caption = 'Messages are a local preview; nothing is sent.'
          AutoFit = False
          SizeKind = dzMD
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
      SideWidth = 220
      RailWidth = 64
      Mode = ddmInline
      Open = True
      OnChange = NavigationChanged
      object lblNavigationBrand: TDaisyLabel
        Left = 16
        Top = 20
        Width = 190
        Height = 38
        TabOrder = 0
        Caption = 'DAISY / STUDIO'
        AutoFit = False
        SizeKind = dzLG
        Muted = False
        Font.Style = [fsBold]
      end
      object menuNavigation: TDaisyMenu
        Left = 8
        Top = 92
        Width = 204
        Height = 250
        TabOrder = 1
        AutoFit = False
        Bordered = False
        Anchors = [akLeft, akTop, akRight]
        OnItemClick = NavigationClick
        Items = <
          item
            Caption = 'Workspace'
            Tag = 0
            Active = True
            Icon.SVG.Strings = (
              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
              '<path d="M3 11l9-8 9 8v10h-7v-7h-4v7H3z"/>'
              '</svg>'
            )
          end
          item
            Caption = 'Projects'
            Tag = 1
            Active = False
            Icon.SVG.Strings = (
              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
              '<rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/>'
              '</svg>'
            )
          end
          item
            Caption = 'Team inbox'
            Tag = 2
            Active = False
            Icon.SVG.Strings = (
              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
              '<path d="M4 3h16v13H9l-5 5zM8 7h8M8 11h5"/>'
              '</svg>'
            )
          end>
      end
      object lblNavigationFoot: TDaisyLabel
        Left = 16
        Top = 682
        Width = 190
        Height = 70
        TabOrder = 2
        Caption = 'Local workspace. Everything stays here.'
        AutoFit = False
        SizeKind = dzMD
        Muted = True
        WordWrap = True
      end
    end
  end
  object Styler: TDaisyFormStyler
  end
end
