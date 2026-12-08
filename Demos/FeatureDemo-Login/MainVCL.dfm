object UseCaseForm: TUseCaseForm
  Caption = 'FeatureDemo-Login-VCL'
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
      Caption = 'Login / Interactive local sample. Change theme or select another tab.'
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
    object tabSignIn: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 0
      Caption = 'Sign in'
      object pnlBrand: TDaisyPanel
        Left = 16
        Top = 16
        Width = 650
        Height = 714
        TabOrder = 0
        Style = dsSoft
        Variant = dvPrimary
        CornerRadius = 12
        ShadowSize = 0
        object bdgBrand: TDaisyBadge
          Left = 28
          Top = 28
          Width = 230
          Height = 28
          TabOrder = 0
          Caption = 'DAISY WORKSPACE'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblBrandTitle: TDaisyLabel
          Left = 28
          Top = 86
          Width = 590
          Height = 86
          TabOrder = 1
          Caption = 'A calmer place to do great work.'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
          WordWrap = True
        end
        object lblBrandText: TDaisyLabel
          Left = 28
          Top = 174
          Width = 580
          Height = 76
          TabOrder = 2
          Caption = 'Bring your team, projects and conversations together in one thoughtfully designed workspace.'
          AutoFit = False
          SizeKind = dzLG
          Muted = True
          WordWrap = True
        end
        object imgWorkspace: TDaisySVGImage
          Left = 28
          Top = 278
          Width = 594
          Height = 320
          TabOrder = 3
          SVG.Strings = (
            '<svg viewBox="0 0 520 280" xmlns="http://www.w3.org/2000/svg">'
            '<rect x="20" y="20" width="480" height="240" rx="18" fill="#ffffff"/>'
            '<rect x="20" y="20" width="112" height="240" rx="18" fill="#312e81"/>'
            '<circle cx="54" cy="56" r="13" fill="#a5b4fc"/><path d="M80 52h30M80 62h20" stroke="#c7d2fe" stroke-width="5"/>'
            '<path d="M44 108h64M44 138h48M44 168h54M44 198h40" stroke="#818cf8" stroke-width="8" stroke-linecap="round"/>'
            '<rect x="154" y="46" width="142" height="60" rx="10" fill="#e0e7ff"/>'
            '<rect x="314" y="46" width="160" height="60" rx="10" fill="#d1fae5"/>'
            '<rect x="154" y="124" width="320" height="110" rx="10" fill="#eef2ff"/>'
            '<path d="M176 210l50-30 48 10 54-45 54 18 68-28" fill="none" stroke="#6366f1" stroke-width="7"/>'
            '<circle cx="450" cy="135" r="7" fill="#10b981"/></svg>'
          )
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
          SizeKind = dzMD
          Muted = True
        end
      end
      object pnlSignIn: TDaisyPanel
        Left = 704
        Top = 40
        Width = 638
        Height = 666
        TabOrder = 1
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object lblSignTitle: TDaisyLabel
          Left = 40
          Top = 30
          Width = 550
          Height = 38
          TabOrder = 0
          Caption = 'Welcome back'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object lblSignNote: TDaisyLabel
          Left = 40
          Top = 76
          Width = 550
          Height = 28
          TabOrder = 1
          Caption = 'Sign in to your demo workspace'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
        end
        object edtEmailLabel: TDaisyLabel
          Left = 40
          Top = 128
          Width = 558
          Height = 24
          TabOrder = 2
          Caption = 'Email address'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtEmail: TDaisyTextInput
          Left = 40
          Top = 158
          Width = 558
          Height = 46
          TabOrder = 3
          Placeholder = 'Email address'
          Text = 'morgan@example.test'
          AutoFit = False
          TabStop = True
        end
        object edtPasswordLabel: TDaisyLabel
          Left = 40
          Top = 226
          Width = 558
          Height = 24
          TabOrder = 4
          Caption = 'Password'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtPassword: TDaisyTextInput
          Left = 40
          Top = 256
          Width = 558
          Height = 46
          TabOrder = 5
          Placeholder = 'Password'
          Text = ''
          AutoFit = False
          TabStop = True
          PasswordChar = '*'
        end
        object chkRemember: TDaisyCheckBox
          Left = 40
          Top = 326
          Width = 270
          Height = 36
          TabOrder = 6
          Caption = 'Remember this device'
          TabStop = True
        end
        object chkShowPassword: TDaisyCheckBox
          Left = 334
          Top = 326
          Width = 264
          Height = 36
          TabOrder = 7
          Caption = 'Show password'
          OnChange = ShowPasswordChange
          TabStop = True
        end
        object btnSignIn: TDaisyButton
          Left = 40
          Top = 386
          Width = 558
          Height = 40
          TabOrder = 8
          Caption = 'Sign in'
          OnClick = SignInClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
        object btnCreateAccount: TDaisyButton
          Left = 40
          Top = 444
          Width = 270
          Height = 40
          TabOrder = 9
          Caption = 'Create an account'
          OnClick = ShowCreateClick
          Variant = dvPrimary
          Style = dsOutline
          Tag = 0
          TabStop = True
        end
        object btnForgot: TDaisyButton
          Left = 328
          Top = 444
          Width = 270
          Height = 40
          TabOrder = 10
          Caption = 'Forgot password?'
          OnClick = ShowResetClick
          Variant = dvPrimary
          Style = dsGhost
          Tag = 0
          TabStop = True
        end
        object alertSignIn: TDaisyAlert
          Left = 40
          Top = 526
          Width = 558
          Height = 100
          TabOrder = 11
          Caption = 'Demo only. No account data is sent or saved.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
    end
    object tabCreate: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 1
      Caption = 'Create account'
      object pnlCreateInfo: TDaisyPanel
        Left = 16
        Top = 16
        Width = 500
        Height = 714
        TabOrder = 0
        Style = dsSoft
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object lblCreateTitle: TDaisyLabel
          Left = 32
          Top = 32
          Width = 436
          Height = 80
          TabOrder = 0
          Caption = 'Start something together.'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
          WordWrap = True
        end
        object listBenefits: TDaisyList
          Left = 20
          Top = 150
          Width = 460
          Height = 340
          TabOrder = 1
          Header = 'YOUR WORKSPACE INCLUDES'
          AutoHeight = False
          UppercaseSubtitle = False
          Items = <
            item
              Title = 'A home for every project'
              Subtitle = 'Plan with confidence'
              Description = 'Keep tasks and decisions together.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Conversations in context'
              Subtitle = 'Stay connected'
              Description = 'Share updates with your team.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end
            item
              Title = 'Your theme, everywhere'
              Subtitle = 'Make it your own'
              Description = 'Light, Dark and right-to-left layouts.'
              Icon.SVG.Strings = (
                '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7">'
                '<rect x="3" y="3" width="18" height="18" rx="5"/>'
                '<path d="M7 12l3 3 7-7"/></svg>'
              )
            end>
        end
        object alertCreateNote: TDaisyAlert
          Left = 24
          Top = 566
          Width = 452
          Height = 108
          TabOrder = 2
          Caption = 'This is a form-validation example, not an authentication service.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
      object pnlCreate: TDaisyPanel
        Left = 548
        Top = 16
        Width = 794
        Height = 714
        TabOrder = 1
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object lblCreateHeading: TDaisyLabel
          Left = 32
          Top = 18
          Width = 730
          Height = 36
          TabOrder = 0
          Caption = 'Create your account'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object edtNameLabel: TDaisyLabel
          Left = 32
          Top = 76
          Width = 730
          Height = 24
          TabOrder = 1
          Caption = 'Full name'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtName: TDaisyTextInput
          Left = 32
          Top = 106
          Width = 730
          Height = 46
          TabOrder = 2
          Placeholder = 'Full name'
          Text = ''
          AutoFit = False
          TabStop = True
        end
        object edtNewEmailLabel: TDaisyLabel
          Left = 32
          Top = 166
          Width = 730
          Height = 24
          TabOrder = 3
          Caption = 'Email address'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtNewEmail: TDaisyTextInput
          Left = 32
          Top = 196
          Width = 730
          Height = 46
          TabOrder = 4
          Placeholder = 'Email address'
          Text = ''
          AutoFit = False
          TabStop = True
        end
        object edtNewPasswordLabel: TDaisyLabel
          Left = 32
          Top = 256
          Width = 730
          Height = 24
          TabOrder = 5
          Caption = 'Password (at least 8 characters)'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtNewPassword: TDaisyTextInput
          Left = 32
          Top = 286
          Width = 730
          Height = 46
          TabOrder = 6
          Placeholder = 'Password (at least 8 characters)'
          Text = ''
          AutoFit = False
          TabStop = True
          PasswordChar = '*'
        end
        object edtConfirmLabel: TDaisyLabel
          Left = 32
          Top = 346
          Width = 730
          Height = 24
          TabOrder = 7
          Caption = 'Confirm password'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtConfirm: TDaisyTextInput
          Left = 32
          Top = 376
          Width = 730
          Height = 46
          TabOrder = 8
          Placeholder = 'Confirm password'
          Text = ''
          AutoFit = False
          TabStop = True
          PasswordChar = '*'
        end
        object chkTerms: TDaisyCheckBox
          Left = 32
          Top = 442
          Width = 730
          Height = 38
          TabOrder = 9
          Caption = 'I accept the sample workspace terms'
          TabStop = True
        end
        object btnRegister: TDaisyButton
          Left = 32
          Top = 502
          Width = 730
          Height = 40
          TabOrder = 10
          Caption = 'Create demo account'
          OnClick = RegisterClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
        object alertRegister: TDaisyAlert
          Left = 32
          Top = 576
          Width = 730
          Height = 104
          TabOrder = 11
          Caption = 'Complete the fields above. Nothing will be stored.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
    end
    object tabReset: TDaisyTabSheet
      Left = 0
      Top = 0
      Width = 1358
      Height = 752
      TabOrder = 2
      Caption = 'Reset password'
      object pnlReset: TDaisyPanel
        Left = 304
        Top = 90
        Width = 750
        Height = 510
        TabOrder = 0
        Style = dsOutline
        Variant = dvDefault
        CornerRadius = 12
        ShadowSize = 0
        object bdgReset: TDaisyBadge
          Left = 40
          Top = 32
          Width = 230
          Height = 28
          TabOrder = 0
          Caption = 'ACCOUNT RECOVERY'
          Variant = dvPrimary
          Style = dsSoft
          AutoWidth = False
        end
        object lblResetTitle: TDaisyLabel
          Left = 40
          Top = 92
          Width = 670
          Height = 36
          TabOrder = 1
          Caption = 'Forgot your password?'
          AutoFit = False
          SizeKind = dzXL
          Muted = False
          Font.Style = [fsBold]
        end
        object lblResetNote: TDaisyLabel
          Left = 40
          Top = 144
          Width = 670
          Height = 60
          TabOrder = 2
          Caption = 'A clear recovery flow is just as important as a good sign-in screen.'
          AutoFit = False
          SizeKind = dzMD
          Muted = True
          WordWrap = True
        end
        object edtResetEmailLabel: TDaisyLabel
          Left = 40
          Top = 228
          Width = 670
          Height = 24
          TabOrder = 3
          Caption = 'Email address'
          AutoFit = False
          SizeKind = dzMD
          Muted = False
          Font.Style = [fsBold]
        end
        object edtResetEmail: TDaisyTextInput
          Left = 40
          Top = 258
          Width = 670
          Height = 46
          TabOrder = 4
          Placeholder = 'Email address'
          Text = ''
          AutoFit = False
          TabStop = True
        end
        object btnReset: TDaisyButton
          Left = 40
          Top = 330
          Width = 670
          Height = 40
          TabOrder = 5
          Caption = 'Request reset link'
          OnClick = ResetClick
          Variant = dvPrimary
          Style = dsSolid
          Tag = 0
          TabStop = True
        end
        object alertReset: TDaisyAlert
          Left = 40
          Top = 398
          Width = 670
          Height = 76
          TabOrder = 6
          Caption = 'Demo only. This form does not send email.'
          Variant = dvInfo
          Style = dsSoft
        end
      end
    end
  end
  object Styler: TDaisyFormStyler
  end
end
