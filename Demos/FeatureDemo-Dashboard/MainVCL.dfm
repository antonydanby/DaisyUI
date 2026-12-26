object UseCaseForm: TUseCaseForm
  Left = 0
  Top = 0
  Caption = 'FeatureDemo-Dashboard-VCL'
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
        'Dashboard / Interactive local sample. Change theme or select ano' +
        'ther tab.'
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
    object tabOverview: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 0
      Caption = 'Overview'
      object pnlWelcome: TDaisyPanel
        Left = 16
        Top = 16
        Width = 1326
        Height = 88
        Variant = dvPrimary
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 0
        Style = dsSoft
        object lblWelcome: TDaisyLabel
          Left = 24
          Top = 12
          Width = 750
          Height = 32
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Good morning, Morgan'
          AutoFit = False
        end
        object lblWelcomeNote: TDaisyLabel
          Left = 24
          Top = 50
          Width = 900
          Height = 26
          TabOrder = 1
          Caption = 
            'Your business at a glance. Explore the sample data, then change ' +
            'the reporting period.'
          AutoFit = False
          Muted = True
        end
        object selPeriod: TDaisySelect
          Left = 1010
          Top = 24
          Width = 292
          Height = 40
          Hint = ''
          TabOrder = 2
          TabStop = True
          Items.Strings = (
            'This week'
            'Last week')
          SVGItems = <>
          ItemIndex = 0
          Placeholder = 'Pick one'
          LabelText = 'Period'
          LabelMode = slmBefore
          AutoFit = False
          OnChange = PeriodChange
        end
      end
      object statOverview: TDaisyStat
        Left = 16
        Top = 120
        Width = 1326
        Height = 112
        TabOrder = 1
        Items = <
          item
            Title = 'Revenue'
            Value = '$48,920'
            Description = '+12.4% on the previous week'
            FigureVariant = dvPrimary
          end
          item
            Title = 'Orders'
            Value = '1,284'
            Description = '84 orders awaiting review'
            FigureVariant = dvSecondary
          end
          item
            Title = 'Conversion'
            Value = '3.8%'
            Description = '+0.6 percentage points'
            FigureVariant = dvSuccess
          end
          item
            Title = 'Customer score'
            Value = '4.9 / 5'
            Description = 'From 246 sample responses'
            FigureVariant = dvAccent
          end>
        AutoFit = False
      end
      object pnlRevenue: TDaisyPanel
        Left = 16
        Top = 248
        Width = 842
        Height = 252
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 2
        Style = dsOutline
        object lblRevenue: TDaisyLabel
          Left = 20
          Top = 12
          Width = 650
          Height = 28
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Revenue performance'
          AutoFit = False
        end
        object chartRevenue: TDaisyChart
          Left = 12
          Top = 48
          Width = 818
          Height = 194
          TabOrder = 1
          ChartType = dctArea
          Series = <
            item
              Name = 'Revenue'
              Data = '4.8,6.2,5.4,8.1,7.3,9.2,7.9'
              Variant = dvPrimary
            end
            item
              Name = 'Previous'
              Data = '4.1,4.9,4.8,6.1,6.8,8.0,8.3'
              Variant = dvSecondary
            end>
          Labels.Strings = (
            'Mon'
            'Tue'
            'Wed'
            'Thu'
            'Fri'
            'Sat'
            'Sun')
          ValuePrefix = '$'
          ValueSuffix = 'k'
        end
      end
      object pnlChannels: TDaisyPanel
        Left = 874
        Top = 248
        Width = 468
        Height = 252
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 3
        Style = dsOutline
        object lblChannels: TDaisyLabel
          Left = 20
          Top = 12
          Width = 420
          Height = 28
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Acquisition channels'
          AutoFit = False
        end
        object chartChannels: TDaisyChart
          Left = 12
          Top = 48
          Width = 444
          Height = 194
          TabOrder = 1
          ChartType = dctDonut
          Series = <
            item
              Name = 'Visitors'
              Data = '52,31,17'
              Variant = dvPrimary
            end>
          Labels.Strings = (
            'Organic'
            'Direct'
            'Referral')
          ShowGrid = False
        end
      end
      object listActivity: TDaisyList
        Left = 16
        Top = 516
        Width = 650
        Height = 214
        TabOrder = 4
        Items = <
          item
            Title = 'New enterprise order'
            Subtitle = '09:42  /  Sales'
            Description = 'Northwind Studio selected the Team plan.'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end
          item
            Title = 'Release 2.4 shipped'
            Subtitle = '09:10  /  Product'
            Description = 'All deployment checks passed.'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end>
        Header = 'RECENT ACTIVITY'
        UppercaseSubtitle = False
        AutoHeight = False
        OnItemClick = ActivityClick
      end
      object listTeam: TDaisyList
        Left = 682
        Top = 516
        Width = 660
        Height = 214
        TabOrder = 5
        Items = <
          item
            Title = 'Alex Rivera'
            Subtitle = 'Customer success'
            Description = '18 of 24 conversations resolved'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end
          item
            Title = 'Jordan Lee'
            Subtitle = 'Sales operations'
            Description = '12 orders reviewed this morning'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end>
        Header = 'TEAM WORKLOAD'
        UppercaseSubtitle = False
        AutoHeight = False
        OnItemClick = ActivityClick
      end
    end
    object tabOrders: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 1
      Caption = 'Orders'
      object lblOrders: TDaisyLabel
        Left = 20
        Top = 16
        Width = 900
        Height = 34
        SizeKind = dzXL
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 0
        Caption = 'Orders & fulfilment'
        AutoFit = False
      end
      object lblOrdersNote: TDaisyLabel
        Left = 20
        Top = 56
        Width = 1250
        Height = 28
        TabOrder = 1
        Caption = 
          'Select an order to inspect it. Approval updates only this in-mem' +
          'ory demo.'
        AutoFit = False
        Muted = True
      end
      object tblOrders: TDaisyTable
        Left = 16
        Top = 104
        Width = 930
        Height = 410
        TabOrder = 2
        Columns = <
          item
            Caption = 'Order'
            Width = 120
          end
          item
            Caption = 'Customer'
            Width = 260
          end
          item
            Caption = 'Plan'
            Width = 150
          end
          item
            Caption = 'Total'
            Width = 150
          end
          item
            Caption = 'Status'
            Width = 170
            Kind = ckBadge
          end>
        Rows = <
          item
            Cells.Strings = (
              'DS-1048'
              'Northwind Studio'
              'Team'
              '$1,240'
              'Review')
          end
          item
            Cells.Strings = (
              'DS-1047'
              'Cedar & Pine'
              'Business'
              '$890'
              'Paid')
          end
          item
            Cells.Strings = (
              'DS-1046'
              'Orbit Works'
              'Team'
              '$1,680'
              'Review')
          end
          item
            Cells.Strings = (
              'DS-1045'
              'Alpine Labs'
              'Starter'
              '$240'
              'Paid')
          end
          item
            Cells.Strings = (
              'DS-1044'
              'Summit Digital'
              'Business'
              '$920'
              'Review')
          end
          item
            Cells.Strings = (
              'DS-1043'
              'Riverbank Design'
              'Starter'
              '$180'
              'Paid')
          end>
        Zebra = True
        HoverRows = True
        AutoHeight = False
        OnRowClick = OrderClick
      end
      object pnlOrderDetail: TDaisyPanel
        Left = 966
        Top = 104
        Width = 376
        Height = 410
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 3
        Style = dsSoft
        object lblDetailTitle: TDaisyLabel
          Left = 24
          Top = 20
          Width = 320
          Height = 32
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Order detail'
          AutoFit = False
        end
        object lblOrderDetail: TDaisyLabel
          Left = 24
          Top = 74
          Width = 320
          Height = 72
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'DS-1048 / Northwind Studio'
          WordWrap = True
          AutoFit = False
        end
        object lblOrderTotal: TDaisyLabel
          Left = 24
          Top = 160
          Width = 320
          Height = 30
          TabOrder = 2
          Caption = 'Team plan - $1,240'
          AutoFit = False
        end
        object bdgOrderStatus: TDaisyBadge
          Left = 24
          Top = 210
          Width = 180
          Height = 24
          Variant = dvWarning
          TabOrder = 3
          Style = dsSoft
          Caption = 'Review'
          AutoWidth = False
        end
        object btnApprove: TDaisyButton
          Left = 24
          Top = 280
          Width = 320
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 4
          TabStop = True
          OnClick = ApproveClick
          Caption = 'Approve order'
        end
      end
      object alertOrders: TDaisyAlert
        Left = 16
        Top = 542
        Width = 1326
        Height = 52
        Variant = dvInfo
        TabOrder = 4
        Style = dsSoft
        Caption = 'Sample orders only. Nothing is charged or saved.'
      end
    end
    object tabService: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 2
      Caption = 'Service desk'
      object lblService: TDaisyLabel
        Left = 20
        Top = 16
        Width = 900
        Height = 34
        SizeKind = dzXL
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 0
        Caption = 'Customer service'
        AutoFit = False
      end
      object statService: TDaisyStat
        Left = 16
        Top = 72
        Width = 1326
        Height = 112
        TabOrder = 1
        Items = <
          item
            Title = 'Open tickets'
            Value = '24'
            Description = '6 need a first response'
            FigureVariant = dvPrimary
          end
          item
            Title = 'Resolved today'
            Value = '86'
            Description = '+18 from yesterday'
            FigureVariant = dvSuccess
          end
          item
            Title = 'First reply'
            Value = '8 min'
            Description = 'Target: under 15 minutes'
            FigureVariant = dvAccent
          end>
        AutoFit = False
      end
      object pnlTicketsChart: TDaisyPanel
        Left = 16
        Top = 204
        Width = 640
        Height = 300
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 2
        Style = dsOutline
        object lblTicketsChart: TDaisyLabel
          Left = 20
          Top = 14
          Width = 550
          Height = 28
          SizeKind = dzLG
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Tickets by topic'
          AutoFit = False
        end
        object chartTickets: TDaisyChart
          Left = 12
          Top = 52
          Width = 616
          Height = 234
          TabOrder = 1
          ChartType = dctBar
          Series = <
            item
              Name = 'Tickets'
              Data = '38,24,52,16'
              Variant = dvPrimary
            end>
          Labels.Strings = (
            'Account'
            'Billing'
            'Product'
            'Other')
        end
      end
      object listTickets: TDaisyList
        Left = 680
        Top = 204
        Width = 662
        Height = 300
        TabOrder = 3
        Items = <
          item
            Title = 'Reset workspace access'
            Subtitle = 'Open  /  Normal'
            Description = 'Taylor Kim needs an invitation link.'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end
          item
            Title = 'Update billing details'
            Subtitle = 'Open  /  High'
            Description = 'Cedar & Pine changed their billing address.'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end
          item
            Title = 'Question about exports'
            Subtitle = 'Open  /  Normal'
            Description = 'Alpine Labs is preparing a monthly report.'
            Icon.SVG.Strings = (
              
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                'e-width="1.7">'
              '<rect x="3" y="3" width="18" height="18" rx="5"/>'
              '<path d="M7 12l3 3 7-7"/></svg>')
          end>
        Header = 'INBOX / CLICK TO SELECT'
        UppercaseSubtitle = False
        AutoHeight = False
        OnItemClick = TicketClick
      end
      object lblTicket: TDaisyLabel
        Left = 24
        Top = 532
        Width = 900
        Height = 42
        SizeKind = dzLG
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        TabOrder = 4
        Caption = 'Selected: Reset workspace access'
        AutoFit = False
      end
      object btnResolve: TDaisyButton
        Left = 1082
        Top = 532
        Width = 260
        Height = 40
        Cursor = crHandPoint
        Variant = dvSuccess
        TabOrder = 5
        TabStop = True
        OnClick = ResolveClick
        Caption = 'Mark resolved'
      end
      object alertService: TDaisyAlert
        Left = 16
        Top = 604
        Width = 1326
        Height = 52
        Variant = dvInfo
        TabOrder = 6
        Style = dsSoft
        Caption = 'Choose a ticket above, then mark it resolved.'
      end
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1272
    Top = 24
  end
end
