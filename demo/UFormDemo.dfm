object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiScrollBox4D - Demonstra'#231#227'o Interativa'
  ClientHeight = 760
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 1775640
  Font.Height = -12
  Font.Name = 'Google Sans'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 20
    Top = 10
    Width = 174
    Height = 76
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 204
    Top = 30
    Width = 220
    Height = 30
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -21
    Font.Name = 'Google Sans'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlPreviewContainer: TPanel
    Left = 440
    Top = 0
    Width = 600
    Height = 760
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    ParentBackground = False
    TabOrder = 0
    object pnlVerticalCard: TPanel
      Left = 20
      Top = 18
      Width = 560
      Height = 266
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 0
      object lbVertTitle: TLabel
        Left = 18
        Top = 12
        Width = 370
        Height = 20
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo '#8226' Scroll Vertical (28 Itens)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbScrollStatus: TLabel
        Left = 398
        Top = 14
        Width = 144
        Height = 16
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Pos: X=0, Y=0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbVertHint: TLabel
        Left = 18
        Top = 33
        Width = 524
        Height = 14
        Caption = 'Role com a roda do mouse sobre qualquer item, arraste o thumb ou clique no trilho.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlHorzCard: TPanel
      Left = 20
      Top = 298
      Width = 560
      Height = 202
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 1
      object lbHorzTitle: TLabel
        Left = 18
        Top = 12
        Width = 420
        Height = 20
        Caption = 'Scroll Area Horizontal '#8226' Galeria de Cart'#245'es (sbsPill)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbHorzHint: TLabel
        Left = 18
        Top = 33
        Width = 524
        Height = 14
        Caption = 'Use a roda do mouse (ou Shift + Roda) sobre os cart'#245'es para rolar horizontalmente.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
    object pnlDarkCard: TPanel
      Left = 20
      Top = 514
      Width = 560
      Height = 228
      BevelKind = bkFlat
      BevelOuter = bvNone
      Color = clWhite
      ParentBackground = False
      TabOrder = 2
      object lbDarkTitle: TLabel
        Left = 18
        Top = 12
        Width = 440
        Height = 20
        Caption = 'Tema Escuro '#8226' Rolagem Dupla (Horizontal + Vertical)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Google Sans'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbDarkHint: TLabel
        Left = 18
        Top = 33
        Width = 524
        Height = 14
        Caption = 'Fundo Zinc-900 (#18181B), barras personalizadas nos dois eixos e sombras adaptativas.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -11
        Font.Name = 'Google Sans'
        Font.Style = []
        ParentFont = False
      end
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 92
    Width = 438
    Height = 668
    Anchors = [akLeft, akTop, akBottom]
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clWhite
    ParentColor = False
    TabOrder = 1
    object gbScrollBar: TGroupBox
      Left = 14
      Top = 6
      Width = 398
      Height = 216
      Caption = ' Barra de Rolagem e Geometria '
      TabOrder = 0
      object lbScrollBars: TLabel
        Left = 14
        Top = 24
        Width = 104
        Height = 15
        Caption = 'Modo (ScrollBars):'
      end
      object lbStyle: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Estilo (BarStyle):'
      end
      object lbBarWidth: TLabel
        Left = 14
        Top = 76
        Width = 136
        Height = 15
        Caption = 'Largura Barra: 10 px'
      end
      object lbBarRounding: TLabel
        Left = 208
        Top = 76
        Width = 134
        Height = 15
        Caption = 'Raio da Barra: 5 px'
      end
      object lbRounding: TLabel
        Left = 14
        Top = 142
        Width = 144
        Height = 15
        Caption = 'Raio Cont'#234'iner: 10 px'
      end
      object lbBorderWidth: TLabel
        Left = 208
        Top = 142
        Width = 138
        Height = 15
        Caption = 'Borda: 1,0 px'
      end
      object cbbScrollBars: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'fsbVertical'
          'fsbHorizontal'
          'fsbBoth'
          'fsbNone')
      end
      object cbbScrollBarStyle: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = LiveConfigChange
        Items.Strings = (
          'sbsOverlay (Shadcn)'
          'sbsClassic (Cl'#225'ssico)'
          'sbsMinimal (Minimalista)'
          'sbsPill (P'#237'lula)')
      end
      object tbarBarWidth: TTrackBar
        Left = 10
        Top = 94
        Width = 186
        Height = 30
        Max = 20
        Min = 4
        Position = 10
        TabOrder = 2
        OnChange = LiveConfigChange
      end
      object tbarBarRounding: TTrackBar
        Left = 204
        Top = 94
        Width = 182
        Height = 30
        Max = 12
        Min = 0
        Position = 5
        TabOrder = 3
        OnChange = LiveConfigChange
      end
      object tbarRounding: TTrackBar
        Left = 10
        Top = 160
        Width = 186
        Height = 30
        Max = 24
        Min = 0
        Position = 10
        TabOrder = 4
        OnChange = LiveConfigChange
      end
      object tbarBorderWidth: TTrackBar
        Left = 204
        Top = 160
        Width = 182
        Height = 30
        Max = 8
        Min = 0
        Position = 2
        TabOrder = 5
        OnChange = LiveConfigChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 230
      Width = 398
      Height = 204
      Caption = ' Cores do Cont'#234'iner e Scrollbar '
      TabOrder = 1
      object lbBgColor: TLabel
        Left = 14
        Top = 24
        Width = 126
        Height = 15
        Caption = 'Fundo (Background):'
      end
      object lbBorderColor: TLabel
        Left = 208
        Top = 24
        Width = 114
        Height = 15
        Caption = 'Borda (BorderColor):'
      end
      object lbTrackColor: TLabel
        Left = 14
        Top = 76
        Width = 120
        Height = 15
        Caption = 'Trilho (TrackColor):'
      end
      object lbThumbColor: TLabel
        Left = 208
        Top = 76
        Width = 126
        Height = 15
        Caption = 'Thumb (ThumbColor):'
      end
      object lbThumbHover: TLabel
        Left = 14
        Top = 128
        Width = 110
        Height = 15
        Caption = 'Thumb Hover:'
      end
      object lbThumbActive: TLabel
        Left = 208
        Top = 128
        Width = 126
        Height = 15
        Caption = 'Thumb Ativo (Drag):'
      end
      object cbBackgroundColor: TColorBox
        Left = 14
        Top = 42
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 0
        OnChange = ColorConfigChange
      end
      object cbBorderColor: TColorBox
        Left = 208
        Top = 42
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 1
        OnChange = ColorConfigChange
      end
      object cbTrackColor: TColorBox
        Left = 14
        Top = 94
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 2
        OnChange = ColorConfigChange
      end
      object cbThumbColor: TColorBox
        Left = 208
        Top = 94
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 3
        OnChange = ColorConfigChange
      end
      object cbThumbHoverColor: TColorBox
        Left = 14
        Top = 146
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 4
        OnChange = ColorConfigChange
      end
      object cbThumbActiveColor: TColorBox
        Left = 208
        Top = 146
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbCustomColor]
        TabOrder = 5
        OnChange = ColorConfigChange
      end
    end
    object gbBehavior: TGroupBox
      Left = 14
      Top = 442
      Width = 398
      Height = 212
      Caption = ' Comportamento, Sombras e Navega'#231#227'o '
      TabOrder = 2
      object chkTrackVisible: TCheckBox
        Left = 14
        Top = 26
        Width = 180
        Height = 17
        Caption = 'Exibir Trilho (TrackVisible)'
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = LiveConfigChange
      end
      object chkAutoHide: TCheckBox
        Left = 208
        Top = 26
        Width = 176
        Height = 17
        Caption = 'Auto-Ocultar (AutoHide)'
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object chkAlwaysVisible: TCheckBox
        Left = 14
        Top = 52
        Width = 184
        Height = 17
        Caption = 'Sempre Vis'#237'vel (Always)'
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object chkSmoothScroll: TCheckBox
        Left = 208
        Top = 52
        Width = 176
        Height = 17
        Caption = 'Rolagem Suave (60fps)'
        Checked = True
        State = cbChecked
        TabOrder = 3
        OnClick = LiveConfigChange
      end
      object chkScrollShadows: TCheckBox
        Left = 14
        Top = 78
        Width = 340
        Height = 17
        Caption = 'Sombras de Rolagem (ShowScrollShadows)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = LiveConfigChange
      end
      object btnScrollTop: TButton
        Left = 14
        Top = 112
        Width = 178
        Height = 28
        Caption = 'Ir ao Topo (ScrollToTop)'
        TabOrder = 5
        OnClick = btnScrollTopClick
      end
      object btnScrollBottom: TButton
        Left = 204
        Top = 112
        Width = 178
        Height = 28
        Caption = 'Ir ao Fim (ScrollToBottom)'
        TabOrder = 6
        OnClick = btnScrollBottomClick
      end
      object btnScrollItem15: TButton
        Left = 14
        Top = 148
        Width = 178
        Height = 28
        Caption = 'Ir ao Item #15'
        TabOrder = 7
        OnClick = btnScrollItem15Click
      end
      object btnResetTheme: TButton
        Left = 204
        Top = 148
        Width = 178
        Height = 28
        Caption = 'Restaurar Padr'#227'o FLUI'
        TabOrder = 8
        OnClick = btnResetThemeClick
      end
    end
  end
end
