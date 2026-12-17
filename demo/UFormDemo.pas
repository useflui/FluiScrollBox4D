unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiScrollBox4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlVerticalCard: TPanel;
    lbVertTitle: TLabel;
    lbScrollStatus: TLabel;
    lbVertHint: TLabel;
    pnlHorzCard: TPanel;
    lbHorzTitle: TLabel;
    lbHorzHint: TLabel;
    pnlDarkCard: TPanel;
    lbDarkTitle: TLabel;
    lbDarkHint: TLabel;
    ScrollBox1: TScrollBox;
    gbScrollBar: TGroupBox;
    lbScrollBars: TLabel;
    lbStyle: TLabel;
    lbBarWidth: TLabel;
    lbBarRounding: TLabel;
    lbRounding: TLabel;
    lbBorderWidth: TLabel;
    cbbScrollBars: TComboBox;
    cbbScrollBarStyle: TComboBox;
    tbarBarWidth: TTrackBar;
    tbarBarRounding: TTrackBar;
    tbarRounding: TTrackBar;
    tbarBorderWidth: TTrackBar;
    gbColors: TGroupBox;
    lbBgColor: TLabel;
    lbBorderColor: TLabel;
    lbTrackColor: TLabel;
    lbThumbColor: TLabel;
    lbThumbHover: TLabel;
    lbThumbActive: TLabel;
    cbBackgroundColor: TColorBox;
    cbBorderColor: TColorBox;
    cbTrackColor: TColorBox;
    cbThumbColor: TColorBox;
    cbThumbHoverColor: TColorBox;
    cbThumbActiveColor: TColorBox;
    gbBehavior: TGroupBox;
    chkTrackVisible: TCheckBox;
    chkAutoHide: TCheckBox;
    chkAlwaysVisible: TCheckBox;
    chkSmoothScroll: TCheckBox;
    chkScrollShadows: TCheckBox;
    btnScrollTop: TButton;
    btnScrollBottom: TButton;
    btnScrollItem15: TButton;
    btnResetTheme: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnScrollTopClick(Sender: TObject);
    procedure btnScrollBottomClick(Sender: TObject);
    procedure btnScrollItem15Click(Sender: TObject);
    procedure btnResetThemeClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FVertScrollBox: TFluiScrollBox;
    FHorzScrollBox: TFluiScrollBox;
    FDarkScrollBox: TFluiScrollBox;
    FItem15Control: TControl;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure BuildVerticalPreview;
    procedure BuildHorizontalShowcase;
    procedure BuildDarkDualShowcase;
    procedure SyncControlsFromPreview;
    procedure HandleVerticalScroll(Sender: TObject);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;
  ACCENT_VIOLET   = $00ED3A7C; // #7C3AED
  ACCENT_AMBER    = $000677D9; // #D97706
  ACCENT_ROSE     = $00481DE1; // #E11D48
  ACCENT_CYAN     = $00B29108; // #0891B2
  ACCENT_INDIGO   = $00E5464F; // #4F46E5
  ACCENT_TEAL     = $0088940D; // #0D9488
  ACCENT_ORANGE   = $000C58EA; // #EA580C
  DARK_CARD_BG    = $002A2727; // #27272A
  DARK_BORDER     = $00463F3F; // #3F3F46
  DARK_TEXT_MUTED = $00AA9E9E; // #9E9EAA

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FUpdatingUI := True;
  try
    BuildVerticalPreview;
    BuildHorizontalShowcase;
    BuildDarkDualShowcase;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.BuildVerticalPreview;
var
  I: Integer;
  LItem: TPanel;
  LBar: TShape;
  LTitle, LSub, LTag: TLabel;
  LColors: array[0..5] of TColor;
  LTitles: array[0..6] of string;
  LSubs: array[0..6] of string;
  LAccent: TColor;
begin
  FVertScrollBox := TFluiScrollBox.Create(Self);
  FVertScrollBox.Parent := pnlVerticalCard;
  FVertScrollBox.SetBounds(18, 52, 524, 200);
  FVertScrollBox.BackgroundColor := FLUI_ZINC_50;
  FVertScrollBox.BorderColor := FLUI_ZINC_200;
  FVertScrollBox.BorderWidth := 1.0;
  FVertScrollBox.Rounding := 10;
  FVertScrollBox.ScrollBars := fsbVertical;
  FVertScrollBox.ScrollBarStyle := sbsOverlay;
  FVertScrollBox.ScrollBarWidth := 10;
  FVertScrollBox.ScrollBarRounding := 5;
  FVertScrollBox.ScrollBarTrackColor := FLUI_ZINC_100;
  FVertScrollBox.ScrollBarThumbColor := FLUI_ZINC_300;
  FVertScrollBox.ScrollBarThumbHoverColor := FLUI_ZINC_400;
  FVertScrollBox.ScrollBarThumbActiveColor := FLUI_BLUE_600;
  FVertScrollBox.ShowScrollShadows := True;
  FVertScrollBox.SmoothScroll := True;
  FVertScrollBox.OnScroll := HandleVerticalScroll;

  LColors[0] := FLUI_BLUE_600;
  LColors[1] := FLUI_EMERALD;
  LColors[2] := ACCENT_VIOLET;
  LColors[3] := ACCENT_AMBER;
  LColors[4] := ACCENT_ROSE;
  LColors[5] := ACCENT_CYAN;

  LTitles[0] := 'Atualização do Motor GDI+ Anti-Aliasing';
  LTitles[1] := 'Novo Componente FLUI Registrado na Paleta';
  LTitles[2] := 'Sincronização em Nuvem Concluída';
  LTitles[3] := 'Relatório de Desempenho Trimestral';
  LTitles[4] := 'Auditoria de Acessibilidade e Foco';
  LTitles[5] := 'Otimização de Rolagem Suave 60fps';
  LTitles[6] := 'Publicação da Versão Estável v1.0';

  LSubs[0] := 'Renderização vetorial limpa com bordas suaves e zero vazamentos.';
  LSubs[1] := 'Compatível com Delphi XE até Delphi 12 Athens em Win32 e Win64.';
  LSubs[2] := 'Todas as configurações e preferências foram salvas com segurança.';
  LSubs[3] := 'Tempo médio de pintura abaixo de 1 ms por quadro de animação.';
  LSubs[4] := 'Navegação completa por teclado, roda do mouse e arraste do thumb.';
  LSubs[5] := 'Interpolação fluida com resposta imediata ao arrastar a barra.';
  LSubs[6] := 'Pacote validado no Delphi 10.3 Rio sem warnings nem hints.';

  FItem15Control := nil;

  for I := 1 to 28 do
  begin
    LAccent := LColors[(I - 1) mod 6];

    LItem := TPanel.Create(Self);
    LItem.Parent := FVertScrollBox;
    LItem.SetBounds(12, 10 + (I - 1) * 56, 482, 48);
    LItem.BevelOuter := bvNone;
    LItem.BevelKind := bkFlat;
    LItem.Color := clWhite;
    LItem.ParentBackground := False;
    LItem.DoubleBuffered := True;

    if I = 15 then
      FItem15Control := LItem;

    LBar := TShape.Create(Self);
    LBar.Parent := LItem;
    LBar.SetBounds(0, 0, 4, 46);
    LBar.Brush.Color := LAccent;
    LBar.Pen.Color := LAccent;

    LTitle := TLabel.Create(Self);
    LTitle.Parent := LItem;
    LTitle.Left := 14;
    LTitle.Top := 6;
    LTitle.Caption := Format('#%2.2d  %s', [I, LTitles[(I - 1) mod 7]]);
    LTitle.Font.Name := 'Google Sans';
    LTitle.Font.Size := 9;
    LTitle.Font.Style := [fsBold];
    LTitle.Font.Color := FLUI_ZINC_900;

    LSub := TLabel.Create(Self);
    LSub.Parent := LItem;
    LSub.Left := 14;
    LSub.Top := 25;
    LSub.Caption := LSubs[(I - 1) mod 7];
    LSub.Font.Name := 'Google Sans';
    LSub.Font.Size := 8;
    LSub.Font.Color := FLUI_ZINC_500;

    LTag := TLabel.Create(Self);
    LTag.Parent := LItem;
    LTag.Left := 418;
    LTag.Top := 15;
    LTag.Width := 54;
    LTag.Alignment := taRightJustify;
    LTag.AutoSize := False;
    LTag.Caption := Format('v1.%d', [I]);
    LTag.Font.Name := 'Google Sans';
    LTag.Font.Size := 8;
    LTag.Font.Style := [fsBold];
    LTag.Font.Color := LAccent;
  end;

  FVertScrollBox.UpdateScrollBounds;
end;

procedure TFormDemo.BuildHorizontalShowcase;
var
  I: Integer;
  LCard: TPanel;
  LHeader: TPanel;
  LCat, LName, LMetric: TLabel;
  LPalette: array[0..9] of TColor;
  LCats: array[0..9] of string;
  LNames: array[0..9] of string;
  LMetrics: array[0..9] of string;
begin
  FHorzScrollBox := TFluiScrollBox.Create(Self);
  FHorzScrollBox.Parent := pnlHorzCard;
  FHorzScrollBox.SetBounds(18, 52, 524, 136);
  FHorzScrollBox.BackgroundColor := FLUI_ZINC_50;
  FHorzScrollBox.BorderColor := FLUI_ZINC_200;
  FHorzScrollBox.Rounding := 10;
  FHorzScrollBox.ScrollBars := fsbHorizontal;
  FHorzScrollBox.ScrollBarStyle := sbsPill;
  FHorzScrollBox.ScrollBarWidth := 10;
  FHorzScrollBox.ScrollBarPadding := 3;
  FHorzScrollBox.ScrollBarTrackColor := FLUI_ZINC_200;
  FHorzScrollBox.ScrollBarThumbColor := FLUI_BLUE_600;
  FHorzScrollBox.ScrollBarThumbHoverColor := ACCENT_INDIGO;
  FHorzScrollBox.ScrollBarThumbActiveColor := FLUI_ZINC_900;
  FHorzScrollBox.ShowScrollShadows := True;
  FHorzScrollBox.SmoothScroll := True;

  LPalette[0] := FLUI_BLUE_600;
  LPalette[1] := ACCENT_VIOLET;
  LPalette[2] := FLUI_EMERALD;
  LPalette[3] := ACCENT_AMBER;
  LPalette[4] := ACCENT_ROSE;
  LPalette[5] := ACCENT_CYAN;
  LPalette[6] := ACCENT_INDIGO;
  LPalette[7] := ACCENT_TEAL;
  LPalette[8] := ACCENT_ORANGE;
  LPalette[9] := FLUI_ZINC_900;

  LCats[0] := 'UI CORE';      LNames[0] := 'FluiButton4D';    LMetrics[0] := '8 variantes';
  LCats[1] := 'CONTROLE';     LNames[1] := 'FluiSwitch4D';    LMetrics[1] := '60fps suave';
  LCats[2] := 'ENTRADA';      LNames[2] := 'FluiEdit4D';      LMetrics[2] := '10 máscaras';
  LCats[3] := 'SELEÇÃO';      LNames[3] := 'FluiComboBox4D';  LMetrics[3] := 'Busca rápida';
  LCats[4] := 'FEEDBACK';     LNames[4] := 'FluiToast4D';     LMetrics[4] := 'Alertas VCL';
  LCats[5] := 'LAYOUT';       LNames[5] := 'FluiPanel4D';     LMetrics[5] := 'Cards GDI+';
  LCats[6] := 'OPÇÕES';       LNames[6] := 'FluiCheckBox4D';  LMetrics[6] := 'Tri-estado';
  LCats[7] := 'ROLAGEM';      LNames[7] := 'FluiScrollBox4D'; LMetrics[7] := '4 estilos';
  LCats[8] := 'DATAS';        LNames[8] := 'FluiCalendar4D';  LMetrics[8] := 'Seleção data';
  LCats[9] := 'PROGRESSO';    LNames[9] := 'FluiProgress4D';  LMetrics[9] := 'Animação';

  for I := 0 to 9 do
  begin
    LCard := TPanel.Create(Self);
    LCard.Parent := FHorzScrollBox;
    LCard.SetBounds(12 + I * 158, 12, 146, 94);
    LCard.BevelOuter := bvNone;
    LCard.BevelKind := bkFlat;
    LCard.Color := clWhite;
    LCard.ParentBackground := False;
    LCard.DoubleBuffered := True;

    LHeader := TPanel.Create(Self);
    LHeader.Parent := LCard;
    LHeader.SetBounds(0, 0, 144, 28);
    LHeader.BevelOuter := bvNone;
    LHeader.Color := LPalette[I];
    LHeader.ParentBackground := False;

    LCat := TLabel.Create(Self);
    LCat.Parent := LHeader;
    LCat.Left := 10;
    LCat.Top := 6;
    LCat.Caption := LCats[I];
    LCat.Font.Name := 'Google Sans';
    LCat.Font.Size := 8;
    LCat.Font.Style := [fsBold];
    LCat.Font.Color := clWhite;

    LName := TLabel.Create(Self);
    LName.Parent := LCard;
    LName.Left := 10;
    LName.Top := 38;
    LName.Caption := LNames[I];
    LName.Font.Name := 'Google Sans';
    LName.Font.Size := 9;
    LName.Font.Style := [fsBold];
    LName.Font.Color := FLUI_ZINC_900;

    LMetric := TLabel.Create(Self);
    LMetric.Parent := LCard;
    LMetric.Left := 10;
    LMetric.Top := 62;
    LMetric.Caption := LMetrics[I];
    LMetric.Font.Name := 'Google Sans';
    LMetric.Font.Size := 8;
    LMetric.Font.Color := FLUI_ZINC_500;
  end;

  FHorzScrollBox.UpdateScrollBounds;
end;

procedure TFormDemo.BuildDarkDualShowcase;
var
  Row, Col: Integer;
  LCell: TPanel;
  LCode, LVal: TLabel;
  LColors: array[0..5] of TColor;
  LCols: array[0..5] of string;
begin
  FDarkScrollBox := TFluiScrollBox.Create(Self);
  FDarkScrollBox.Parent := pnlDarkCard;
  FDarkScrollBox.SetBounds(18, 52, 524, 162);
  FDarkScrollBox.BackgroundColor := FLUI_ZINC_900;
  FDarkScrollBox.BorderColor := DARK_BORDER;
  FDarkScrollBox.BorderWidth := 1.5;
  FDarkScrollBox.Rounding := 12;
  FDarkScrollBox.ScrollBars := fsbBoth;
  FDarkScrollBox.ScrollBarStyle := sbsOverlay;
  FDarkScrollBox.ScrollBarWidth := 10;
  FDarkScrollBox.ScrollBarRounding := 5;
  FDarkScrollBox.ScrollBarTrackColor := DARK_CARD_BG;
  FDarkScrollBox.ScrollBarThumbColor := $006A6060;
  FDarkScrollBox.ScrollBarThumbHoverColor := FLUI_BLUE_600;
  FDarkScrollBox.ScrollBarThumbActiveColor := FLUI_EMERALD;
  FDarkScrollBox.ShowScrollShadows := True;
  FDarkScrollBox.SmoothScroll := True;

  LColors[0] := FLUI_BLUE_600;
  LColors[1] := FLUI_EMERALD;
  LColors[2] := ACCENT_VIOLET;
  LColors[3] := ACCENT_AMBER;
  LColors[4] := ACCENT_CYAN;
  LColors[5] := ACCENT_ROSE;

  LCols[0] := 'API-BR';
  LCols[1] := 'CACHE-SP';
  LCols[2] := 'DB-PRIM';
  LCols[3] := 'QUEUE-01';
  LCols[4] := 'EDGE-RJ';
  LCols[5] := 'WORKER-4';

  for Row := 0 to 6 do
  begin
    for Col := 0 to 5 do
    begin
      LCell := TPanel.Create(Self);
      LCell.Parent := FDarkScrollBox;
      LCell.SetBounds(12 + Col * 148, 12 + Row * 56, 138, 46);
      LCell.BevelOuter := bvNone;
      LCell.Color := DARK_CARD_BG;
      LCell.ParentBackground := False;
      LCell.DoubleBuffered := True;

      LCode := TLabel.Create(Self);
      LCode.Parent := LCell;
      LCode.Left := 10;
      LCode.Top := 6;
      LCode.Caption := Format('%s • L%d', [LCols[Col], Row + 1]);
      LCode.Font.Name := 'Google Sans';
      LCode.Font.Size := 8;
      LCode.Font.Style := [fsBold];
      LCode.Font.Color := LColors[Col];

      LVal := TLabel.Create(Self);
      LVal.Parent := LCell;
      LVal.Left := 10;
      LVal.Top := 24;
      LVal.Caption := Format('Latência: %d ms • OK', [12 + ((Row * 7 + Col * 11) mod 42)]);
      LVal.Font.Name := 'Google Sans';
      LVal.Font.Size := 8;
      LVal.Font.Color := DARK_TEXT_MUTED;
    end;
  end;

  FDarkScrollBox.UpdateScrollBounds;
end;

procedure TFormDemo.SyncControlsFromPreview;
begin
  if FVertScrollBox = nil then
    Exit;

  cbbScrollBars.ItemIndex := Ord(FVertScrollBox.ScrollBars);
  cbbScrollBarStyle.ItemIndex := Ord(FVertScrollBox.ScrollBarStyle);
  tbarBarWidth.Position := FVertScrollBox.ScrollBarWidth;
  lbBarWidth.Caption := Format('Largura Barra: %d px', [FVertScrollBox.ScrollBarWidth]);
  tbarBarRounding.Position := FVertScrollBox.ScrollBarRounding;
  lbBarRounding.Caption := Format('Raio da Barra: %d px', [FVertScrollBox.ScrollBarRounding]);
  tbarRounding.Position := FVertScrollBox.Rounding;
  lbRounding.Caption := Format('Raio Contêiner: %d px', [FVertScrollBox.Rounding]);
  tbarBorderWidth.Position := Round(FVertScrollBox.BorderWidth * 2.0);
  lbBorderWidth.Caption := Format('Borda: %.1f px', [FVertScrollBox.BorderWidth]);

  cbBackgroundColor.Selected := FVertScrollBox.BackgroundColor;
  cbBorderColor.Selected := FVertScrollBox.BorderColor;
  cbTrackColor.Selected := FVertScrollBox.ScrollBarTrackColor;
  cbThumbColor.Selected := FVertScrollBox.ScrollBarThumbColor;
  cbThumbHoverColor.Selected := FVertScrollBox.ScrollBarThumbHoverColor;
  cbThumbActiveColor.Selected := FVertScrollBox.ScrollBarThumbActiveColor;

  chkTrackVisible.Checked := FVertScrollBox.ScrollBarTrackVisible;
  chkAutoHide.Checked := FVertScrollBox.ScrollBarAutoHide;
  chkAlwaysVisible.Checked := FVertScrollBox.ScrollBarAlwaysVisible;
  chkSmoothScroll.Checked := FVertScrollBox.SmoothScroll;
  chkScrollShadows.Checked := FVertScrollBox.ShowScrollShadows;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FVertScrollBox = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbScrollBars.ItemIndex >= 0 then
      FVertScrollBox.ScrollBars := TFluiScrollBarsMode(cbbScrollBars.ItemIndex);
    if cbbScrollBarStyle.ItemIndex >= 0 then
      FVertScrollBox.ScrollBarStyle := TFluiScrollBarStyle(cbbScrollBarStyle.ItemIndex);

    FVertScrollBox.ScrollBarWidth := tbarBarWidth.Position;
    lbBarWidth.Caption := Format('Largura Barra: %d px', [tbarBarWidth.Position]);

    FVertScrollBox.ScrollBarRounding := tbarBarRounding.Position;
    lbBarRounding.Caption := Format('Raio da Barra: %d px', [tbarBarRounding.Position]);

    FVertScrollBox.Rounding := tbarRounding.Position;
    lbRounding.Caption := Format('Raio Contêiner: %d px', [tbarRounding.Position]);

    FVertScrollBox.BorderWidth := tbarBorderWidth.Position * 0.5;
    lbBorderWidth.Caption := Format('Borda: %.1f px', [FVertScrollBox.BorderWidth]);

    FVertScrollBox.ScrollBarTrackVisible := chkTrackVisible.Checked;
    FVertScrollBox.ScrollBarAutoHide := chkAutoHide.Checked;
    FVertScrollBox.ScrollBarAlwaysVisible := chkAlwaysVisible.Checked;
    FVertScrollBox.SmoothScroll := chkSmoothScroll.Checked;
    FVertScrollBox.ShowScrollShadows := chkScrollShadows.Checked;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FVertScrollBox = nil) then
    Exit;

  FVertScrollBox.BackgroundColor := cbBackgroundColor.Selected;
  FVertScrollBox.BorderColor := cbBorderColor.Selected;
  FVertScrollBox.ScrollBarTrackColor := cbTrackColor.Selected;
  FVertScrollBox.ScrollBarThumbColor := cbThumbColor.Selected;
  FVertScrollBox.ScrollBarThumbHoverColor := cbThumbHoverColor.Selected;
  FVertScrollBox.ScrollBarThumbActiveColor := cbThumbActiveColor.Selected;
end;

procedure TFormDemo.btnScrollTopClick(Sender: TObject);
begin
  if Assigned(FVertScrollBox) then
    FVertScrollBox.ScrollToTop;
end;

procedure TFormDemo.btnScrollBottomClick(Sender: TObject);
begin
  if Assigned(FVertScrollBox) then
    FVertScrollBox.ScrollToBottom;
end;

procedure TFormDemo.btnScrollItem15Click(Sender: TObject);
begin
  if Assigned(FVertScrollBox) and Assigned(FItem15Control) then
    FVertScrollBox.ScrollToControl(FItem15Control);
end;

procedure TFormDemo.btnResetThemeClick(Sender: TObject);
begin
  if FVertScrollBox = nil then
    Exit;

  FUpdatingUI := True;
  try
    FVertScrollBox.BackgroundColor := FLUI_ZINC_50;
    FVertScrollBox.BorderColor := FLUI_ZINC_200;
    FVertScrollBox.BorderWidth := 1.0;
    FVertScrollBox.Rounding := 10;
    FVertScrollBox.ScrollBars := fsbVertical;
    FVertScrollBox.ScrollBarStyle := sbsOverlay;
    FVertScrollBox.ScrollBarWidth := 10;
    FVertScrollBox.ScrollBarPadding := 3;
    FVertScrollBox.ScrollBarRounding := 5;
    FVertScrollBox.ScrollBarTrackColor := FLUI_ZINC_100;
    FVertScrollBox.ScrollBarTrackVisible := True;
    FVertScrollBox.ScrollBarThumbColor := FLUI_ZINC_300;
    FVertScrollBox.ScrollBarThumbHoverColor := FLUI_ZINC_400;
    FVertScrollBox.ScrollBarThumbActiveColor := FLUI_BLUE_600;
    FVertScrollBox.ScrollBarAutoHide := False;
    FVertScrollBox.ScrollBarAlwaysVisible := False;
    FVertScrollBox.SmoothScroll := True;
    FVertScrollBox.ShowScrollShadows := True;
    SyncControlsFromPreview;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.HandleVerticalScroll(Sender: TObject);
begin
  if Assigned(FVertScrollBox) then
  begin
    lbScrollStatus.Caption := Format(
      'Pos: X=%d, Y=%d / %d',
      [FVertScrollBox.ScrollPosX, FVertScrollBox.ScrollPosY, FVertScrollBox.MaxScrollY]
    );
  end;
end;

end.
