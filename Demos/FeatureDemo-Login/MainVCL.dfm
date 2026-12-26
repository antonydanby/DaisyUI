object UseCaseForm: TUseCaseForm
  Left = 0
  Top = 0
  Caption = 'FeatureDemo-Login-VCL'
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
        'Login / Interactive local sample. Change theme or select another' +
        ' tab.'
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
    object tabSignIn: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 0
      Caption = 'Sign in'
      object pnlBrand: TDaisyPanel
        Left = 16
        Top = 16
        Width = 650
        Height = 714
        Variant = dvPrimary
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 0
        Style = dsSoft
        object bdgBrand: TDaisyBadge
          Left = 28
          Top = 28
          Width = 230
          Height = 24
          Variant = dvPrimary
          TabOrder = 0
          Style = dsSoft
          Caption = 'DAISY WORKSPACE'
          AutoWidth = False
        end
        object lblBrandTitle: TDaisyLabel
          Left = 28
          Top = 86
          Width = 590
          Height = 86
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'A calmer place to do great work.'
          WordWrap = True
          AutoFit = False
        end
        object lblBrandText: TDaisyLabel
          Left = 28
          Top = 174
          Width = 580
          Height = 76
          SizeKind = dzLG
          TabOrder = 2
          Caption = 
            'Bring your team, projects and conversations together in one thou' +
            'ghtfully designed workspace.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object imgWorkspace: TDaisySVGImage
          Left = 28
          Top = 278
          Width = 594
          Height = 320
          TabOrder = 3
          SVG.Strings = (
            '<svg viewBox="0 0 520 280" xmlns="http://www.w3.org/2000/svg">'
            
              '<rect x="20" y="20" width="480" height="240" rx="18" fill="#ffff' +
              'ff"/>'
            
              '<rect x="20" y="20" width="112" height="240" rx="18" fill="#312e' +
              '81"/>'
            
              '<circle cx="54" cy="56" r="13" fill="#a5b4fc"/><path d="M80 52h3' +
              '0M80 62h20" stroke="#c7d2fe" stroke-width="5"/>'
            
              '<path d="M44 108h64M44 138h48M44 168h54M44 198h40" stroke="#818c' +
              'f8" stroke-width="8" stroke-linecap="round"/>'
            
              '<rect x="154" y="46" width="142" height="60" rx="10" fill="#e0e7' +
              'ff"/>'
            
              '<rect x="314" y="46" width="160" height="60" rx="10" fill="#d1fa' +
              'e5"/>'
            
              '<rect x="154" y="124" width="320" height="110" rx="10" fill="#ee' +
              'f2ff"/>'
            
              '<path d="M176 210l50-30 48 10 54-45 54 18 68-28" fill="none" str' +
              'oke="#6366f1" stroke-width="7"/>'
            '<circle cx="450" cy="135" r="7" fill="#10b981"/></svg>')
          Colored = True
        end
        object lblBrandFoot: TDaisyLabel
          Left = 28
          Top = 644
          Width = 590
          Height = 40
          TabOrder = 4
          Caption = 'Original sample artwork. Native controls. One shared theme.'
          AutoFit = False
          Muted = True
        end
      end
      object pnlSignIn: TDaisyPanel
        Left = 704
        Top = 40
        Width = 638
        Height = 666
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 1
        Style = dsOutline
        object lblSignTitle: TDaisyLabel
          Left = 40
          Top = 30
          Width = 550
          Height = 38
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Welcome back'
          AutoFit = False
        end
        object lblSignNote: TDaisyLabel
          Left = 40
          Top = 76
          Width = 550
          Height = 28
          TabOrder = 1
          Caption = 'Sign in to your demo workspace'
          AutoFit = False
          Muted = True
        end
        object edtEmailLabel: TDaisyLabel
          Left = 40
          Top = 128
          Width = 558
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 2
          Caption = 'Email address'
          AutoFit = False
        end
        object edtEmail: TDaisyTextInput
          Left = 40
          Top = 158
          Width = 558
          Height = 46
          Cursor = crIBeam
          TabOrder = 3
          TabStop = True
          Text = 'morgan@example.test'
          Placeholder = 'Email address'
          AutoFit = False
        end
        object edtPasswordLabel: TDaisyLabel
          Left = 40
          Top = 226
          Width = 558
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 4
          Caption = 'Password'
          AutoFit = False
        end
        object edtPassword: TDaisyTextInput
          Left = 40
          Top = 256
          Width = 558
          Height = 46
          Cursor = crIBeam
          TabOrder = 5
          TabStop = True
          Text = ''
          Placeholder = 'Password'
          PasswordChar = '*'
          AutoFit = False
        end
        object chkRemember: TDaisyCheckBox
          Left = 40
          Top = 326
          Width = 174
          Height = 30
          Cursor = crHandPoint
          TabOrder = 6
          TabStop = True
          Caption = 'Remember this device'
        end
        object chkShowPassword: TDaisyCheckBox
          Left = 334
          Top = 326
          Width = 135
          Height = 30
          Cursor = crHandPoint
          TabOrder = 7
          TabStop = True
          Caption = 'Show password'
          OnChange = ShowPasswordChange
        end
        object btnSignIn: TDaisyButton
          Left = 40
          Top = 386
          Width = 558
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 8
          TabStop = True
          OnClick = SignInClick
          Caption = 'Sign in'
        end
        object btnCreateAccount: TDaisyButton
          Left = 40
          Top = 444
          Width = 270
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 9
          TabStop = True
          OnClick = ShowCreateClick
          Style = dsOutline
          Caption = 'Create an account'
        end
        object btnForgot: TDaisyButton
          Left = 328
          Top = 444
          Width = 270
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 10
          TabStop = True
          OnClick = ShowResetClick
          Style = dsGhost
          Caption = 'Forgot password?'
        end
        object alertSignIn: TDaisyAlert
          Left = 40
          Top = 526
          Width = 558
          Height = 100
          Variant = dvInfo
          TabOrder = 11
          Style = dsSoft
          Caption = 'Demo only. No account data is sent or saved.'
        end
      end
    end
    object tabCreate: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 1
      Caption = 'Create account'
      object pnlCreateInfo: TDaisyPanel
        Left = 16
        Top = 16
        Width = 500
        Height = 714
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 0
        Style = dsSoft
        object lblCreateTitle: TDaisyLabel
          Left = 32
          Top = 32
          Width = 436
          Height = 80
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Start something together.'
          WordWrap = True
          AutoFit = False
        end
        object listBenefits: TDaisyList
          Left = 20
          Top = 150
          Width = 460
          Height = 340
          TabOrder = 1
          Items = <
            item
              Title = 'A home for every project'
              Subtitle = 'Plan with confidence'
              Description = 'Keep tasks and decisions together.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Conversations in context'
              Subtitle = 'Stay connected'
              Description = 'Share updates with your team.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end
            item
              Title = 'Your theme, everywhere'
              Subtitle = 'Make it your own'
              Description = 'Light, Dark and right-to-left layouts.'
              Icon.SVG.Strings = (
                
                  '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strok' +
                  'e-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>')
            end>
          Header = 'YOUR WORKSPACE INCLUDES'
          UppercaseSubtitle = False
          AutoHeight = False
        end
        object alertCreateNote: TDaisyAlert
          Left = 24
          Top = 566
          Width = 452
          Height = 108
          Variant = dvInfo
          TabOrder = 2
          Style = dsSoft
          Caption = 
            'This is a form-validation example, not an authentication service' +
            '.'
        end
      end
      object pnlCreate: TDaisyPanel
        Left = 548
        Top = 16
        Width = 794
        Height = 714
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 1
        Style = dsOutline
        object lblCreateHeading: TDaisyLabel
          Left = 32
          Top = 18
          Width = 730
          Height = 36
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 0
          Caption = 'Create your account'
          AutoFit = False
        end
        object edtNameLabel: TDaisyLabel
          Left = 32
          Top = 76
          Width = 730
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Full name'
          AutoFit = False
        end
        object edtName: TDaisyTextInput
          Left = 32
          Top = 106
          Width = 730
          Height = 46
          Cursor = crIBeam
          TabOrder = 2
          TabStop = True
          Text = ''
          Placeholder = 'Full name'
          AutoFit = False
        end
        object edtNewEmailLabel: TDaisyLabel
          Left = 32
          Top = 166
          Width = 730
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 3
          Caption = 'Email address'
          AutoFit = False
        end
        object edtNewEmail: TDaisyTextInput
          Left = 32
          Top = 196
          Width = 730
          Height = 46
          Cursor = crIBeam
          TabOrder = 4
          TabStop = True
          Text = ''
          Placeholder = 'Email address'
          AutoFit = False
        end
        object edtNewPasswordLabel: TDaisyLabel
          Left = 32
          Top = 256
          Width = 730
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 5
          Caption = 'Password (at least 8 characters)'
          AutoFit = False
        end
        object edtNewPassword: TDaisyTextInput
          Left = 32
          Top = 286
          Width = 730
          Height = 46
          Cursor = crIBeam
          TabOrder = 6
          TabStop = True
          Text = ''
          Placeholder = 'Password (at least 8 characters)'
          PasswordChar = '*'
          AutoFit = False
        end
        object edtConfirmLabel: TDaisyLabel
          Left = 32
          Top = 346
          Width = 730
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 7
          Caption = 'Confirm password'
          AutoFit = False
        end
        object edtConfirm: TDaisyTextInput
          Left = 32
          Top = 376
          Width = 730
          Height = 46
          Cursor = crIBeam
          TabOrder = 8
          TabStop = True
          Text = ''
          Placeholder = 'Confirm password'
          PasswordChar = '*'
          AutoFit = False
        end
        object chkTerms: TDaisyCheckBox
          Left = 32
          Top = 442
          Width = 265
          Height = 30
          Cursor = crHandPoint
          TabOrder = 9
          TabStop = True
          Caption = 'I accept the sample workspace terms'
        end
        object btnRegister: TDaisyButton
          Left = 32
          Top = 502
          Width = 730
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 10
          TabStop = True
          OnClick = RegisterClick
          Caption = 'Create demo account'
        end
        object alertRegister: TDaisyAlert
          Left = 32
          Top = 576
          Width = 730
          Height = 104
          Variant = dvInfo
          TabOrder = 11
          Style = dsSoft
          Caption = 'Complete the fields above. Nothing will be stored.'
        end
      end
    end
    object tabReset: TDaisyTabSheet
      Left = 1
      Top = 41
      Width = 1358
      Height = 750
      TabOrder = 2
      Caption = 'Reset password'
      object pnlReset: TDaisyPanel
        Left = 304
        Top = 90
        Width = 750
        Height = 510
        CornerRadius = 12
        ShadowSize = 0
        TabOrder = 0
        Style = dsOutline
        object bdgReset: TDaisyBadge
          Left = 40
          Top = 32
          Width = 230
          Height = 24
          Variant = dvPrimary
          TabOrder = 0
          Style = dsSoft
          Caption = 'ACCOUNT RECOVERY'
          AutoWidth = False
        end
        object lblResetTitle: TDaisyLabel
          Left = 40
          Top = 92
          Width = 670
          Height = 36
          SizeKind = dzXL
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 1
          Caption = 'Forgot your password?'
          AutoFit = False
        end
        object lblResetNote: TDaisyLabel
          Left = 40
          Top = 144
          Width = 670
          Height = 60
          TabOrder = 2
          Caption = 
            'A clear recovery flow is just as important as a good sign-in scr' +
            'een.'
          WordWrap = True
          AutoFit = False
          Muted = True
        end
        object edtResetEmailLabel: TDaisyLabel
          Left = 40
          Top = 228
          Width = 670
          Height = 24
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -14
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          TabOrder = 3
          Caption = 'Email address'
          AutoFit = False
        end
        object edtResetEmail: TDaisyTextInput
          Left = 40
          Top = 258
          Width = 670
          Height = 46
          Cursor = crIBeam
          TabOrder = 4
          TabStop = True
          Text = ''
          Placeholder = 'Email address'
          AutoFit = False
        end
        object btnReset: TDaisyButton
          Left = 40
          Top = 330
          Width = 670
          Height = 40
          Cursor = crHandPoint
          Variant = dvPrimary
          TabOrder = 5
          TabStop = True
          OnClick = ResetClick
          Caption = 'Request reset link'
        end
        object alertReset: TDaisyAlert
          Left = 40
          Top = 398
          Width = 670
          Height = 76
          Variant = dvInfo
          TabOrder = 6
          Style = dsSoft
          Caption = 'Demo only. This form does not send email.'
        end
      end
    end
  end
  object Styler: TDaisyFormStyler
    Left = 1240
    Top = 24
  end
end
