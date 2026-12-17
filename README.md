<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI ScrollBox 4D Logo" width="280">
</p>

<h1 align="center">FluiScrollBox4D</h1>

<p align="center">
  <strong>Componente moderno de área rolável (Scroll Area) para Delphi VCL inspirado no Shadcnblocks Scroll Area, com renderização GDI+ anti-aliased, barras de rolagem totalmente personalizáveis, rolagem suave em 60fps, sombras indicativas de conteúdo e suporte completo a controles filhos.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 📸 Demonstração

Veja o **FluiScrollBox4D** em ação no projeto de demonstração interativo com pré-visualização vertical ao vivo, galeria horizontal em estilo pílula (`sbsPill`) e contêiner escuro com rolagem nos dois eixos:

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiScrollBox4D" width="840">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **Personalização Completa do Contêiner (GDI+ Anti-Aliased):** Controle total de `BackgroundColor`, `BorderColor`, `BorderWidth` e `Rounding` (inclusive `0` para cantos retos), com preenchimento automático da cor do componente pai fora dos cantos arredondados (**zero artefatos cinzas nos cantos**).
- 🧭 **4 Estilos de Barra de Rolagem (`TFluiScrollBarStyle`):** `sbsOverlay` (flutuante estilo Shadcn), `sbsClassic` (faixa dedicada com separador sutil), `sbsMinimal` (indicador ultrafino que se expande ao passar o mouse) e `sbsPill` (trilho e thumb em formato pílula).
- 🖌️ **Cores e Geometria Customizadas das Barras:** Personalize `ScrollBarWidth`, `ScrollBarPadding`, `ScrollBarRounding`, `ScrollBarTrackColor`, `ScrollBarTrackVisible`, `ScrollBarThumbColor`, `ScrollBarThumbHoverColor` e `ScrollBarThumbActiveColor`.
- 🎬 **Rolagem Suave 60fps e Auto-Ocultação (`SmoothScroll` / `ScrollBarAutoHide`):** Interpolação fluida via `TTimer` (protegido em design-time) para roda do mouse, cliques no trilho e navegação por código, além de fade-in/fade-out automático das barras quando inativas.
- 🖱️ **Interação Completa em Controles Filhos:** Arquitetura interna de viewport com recorte limpo (`csAcceptsControls`) que suporta controles VCL soltos diretamente no componente em design-time e runtime, captura `WM_MOUSEWHEEL`, `Shift + Wheel` (horizontal) e `WM_MOUSEHWHEEL` mesmo com o cursor sobre controles filhos, além de arraste 1:1 do thumb e clique no trilho.
- 🌫️ **Sombras Indicativas de Rolagem (`ShowScrollShadows`):** Gradientes suaves nas bordas (topo, base, esquerda e direita) adaptados automaticamente a temas claros e escuros para sinalizar conteúdo adicional.

---

## 📦 Instalação

1. Abra o Delphi IDE (Delphi XE até Delphi 12 Athens).
2. Abra o pacote `FluiScrollBox4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiScrollBox4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiScrollBox`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiScrollBox4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### 🖼️ Contêiner e Sombras

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `BackgroundColor` | `TColor` | `clWhite` | Cor de fundo interna do contêiner e área de conteúdo (sincronizada com `Color`). |
| `BorderColor` | `TColor` | `$00E7E4E4` | Cor da borda GDI+ (Zinc-200 `#E4E4E7`). |
| `BorderWidth` | `Single` | `1.0` | Espessura da borda em pixels (`0,0` a `6,0 px`). |
| `Rounding` | `Integer` | `10` | Raio de arredondamento dos cantos do contêiner (`0` = cantos retos). |
| `ShowScrollShadows` | `Boolean` | `True` | Exibe gradientes sutis nas bordas quando há mais conteúdo rolável. |

---

### 🧭 Barras de Rolagem e Comportamento

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `ScrollBars` | `TFluiScrollBarsMode` | `fsbVertical` | Eixos habilitados (`fsbVertical`, `fsbHorizontal`, `fsbBoth`, `fsbNone`). |
| `ScrollBarStyle` | `TFluiScrollBarStyle` | `sbsOverlay` | Estilo visual da barra (`sbsOverlay`, `sbsClassic`, `sbsMinimal`, `sbsPill`). |
| `ScrollBarWidth` | `Integer` | `10` | Espessura da barra de rolagem em pixels (`4` a `24 px`). |
| `ScrollBarPadding` | `Integer` | `3` | Margem interna em torno do trilho/thumb (`0` a `12 px`). |
| `ScrollBarRounding` | `Integer` | `5` | Raio de arredondamento do trilho e thumb. |
| `ScrollBarTrackColor` | `TColor` | `$00F5F4F4` | Cor de fundo do trilho (Zinc-100 `#F4F4F5`). |
| `ScrollBarTrackVisible` | `Boolean` | `True` | Controla a visibilidade do trilho atrás do thumb. |
| `ScrollBarThumbColor` | `TColor` | `$00D4D4D8` | Cor padrão do thumb em repouso. |
| `ScrollBarThumbHoverColor` | `TColor` | `$00A1A1AA` | Cor do thumb ao passar o mouse sobre a barra. |
| `ScrollBarThumbActiveColor` | `TColor` | `$00EB6325` | Cor de destaque do thumb durante o arraste (Blue-600 `#2563EB`). |
| `ScrollBarAutoHide` | `Boolean` | `False` | Oculta suavemente as barras quando inativas e reexibe ao passar o mouse ou rolar. |
| `ScrollBarAlwaysVisible` | `Boolean` | `False` | Mantém as barras visíveis mesmo quando o conteúdo cabe sem rolagem. |
| `ScrollStep` | `Integer` | `40` | Quantidade de pixels percorridos por passo de roda do mouse ou setas. |
| `SmoothScroll` | `Boolean` | `True` | Ativa a animação suave de 60fps durante a rolagem. |

---

### ⚡ API Pública e Eventos

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `ScrollToTop` | `procedure ScrollToTop;` | Rola suavemente até o topo (`Y = 0`). |
| `ScrollToBottom` | `procedure ScrollToBottom;` | Rola suavemente até o final do conteúdo vertical. |
| `ScrollTo` | `procedure ScrollTo(AX, AY: Integer);` | Rola suavemente para uma coordenada `(X, Y)` específica. |
| `ScrollToControl` | `procedure ScrollToControl(AControl: TControl);` | Garante que o controle filho especificado fique visível na viewport. |
| `UpdateScrollBounds` | `procedure UpdateScrollBounds;` | Recalcula `ContentWidth`, `ContentHeight` e o layout das barras. |
| `ScrollPosX` / `ScrollPosY` | `Integer` | Posição atual de rolagem horizontal e vertical (leitura e escrita). |
| `ContentWidth` / `ContentHeight` | `Integer` | Dimensões calculadas do conteúdo interno em pixels. |
| `OnScroll` | `TNotifyEvent` | Disparado sempre que a posição de rolagem é alterada. |

---

## 🧩 Tipos e Enumeradores

```pascal
type
  TFluiScrollBarsMode = (
    fsbVertical,    // Somente barra vertical
    fsbHorizontal,  // Somente barra horizontal
    fsbBoth,        // Ambas as barras (vertical e horizontal)
    fsbNone         // Sem barras visíveis
  );

  TFluiScrollBarStyle = (
    sbsOverlay,     // Barra flutuante estilo Shadcn
    sbsClassic,     // Faixa dedicada com separador interno
    sbsMinimal,     // Barra ultrafina que expande no hover
    sbsPill         // Trilho e thumb totalmente arredondados em pílula
  );
```

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiScrollBox4D, Vcl.Graphics, Vcl.ExtCtrls;

procedure TFormPrincipal.MontarAreaRolavel;
var
  Area: TFluiScrollBox;
  Card: TPanel;
  I: Integer;
begin
  Area := TFluiScrollBox.Create(Self);
  Area.Parent := Self;
  Area.SetBounds(24, 24, 460, 280);

  // Aparência moderna do contêiner e barra personalizada
  Area.BackgroundColor := FLUI_ZINC_50;
  Area.BorderColor := FLUI_ZINC_200;
  Area.Rounding := 12;
  Area.ScrollBars := fsbVertical;
  Area.ScrollBarStyle := sbsPill;
  Area.ScrollBarThumbColor := FLUI_BLUE_600;
  Area.ScrollBarThumbActiveColor := FLUI_ZINC_900;
  Area.SmoothScroll := True;
  Area.ShowScrollShadows := True;

  for I := 0 to 19 do
  begin
    Card := TPanel.Create(Self);
    Card.Parent := Area;
    Card.SetBounds(12, 12 + I * 56, 412, 48);
    Card.Caption := Format('Cartão #%d', [I + 1]);
  end;

  Area.UpdateScrollBounds;
end;
```

---

## 🖥️ Projeto Demo

O repositório inclui um projeto de demonstração interativo no padrão visual oficial **FLUI** dentro da pasta [`demo/`](demo/):

- **Barra lateral rolável (`Configurações | Props`):** Controles em tempo real para modo de barras, estilo visual, largura e arredondamento da barra, raio e borda do contêiner, todas as 6 cores personalizadas, visibilidade do trilho, auto-ocultar, rolagem suave, sombras e navegação rápida (`Ir ao Topo`, `Ir ao Fim`, `Ir ao Item #15`).
- **Painel de Pré-visualização (`#F8F8F8`):**
  1. **Scroll Vertical ao Vivo (28 Itens):** Lista de notificações controlada dinamicamente pela barra lateral com indicador de posição `OnScroll`.
  2. **Scroll Horizontal (`sbsPill`):** Galeria de 10 cartões coloridos com barra horizontal em pílula.
  3. **Tema Escuro Dual-Axis (`fsbBoth`):** Grade ampla e alta sobre fundo Zinc-900 (`#18181B`) com barras personalizadas nos dois eixos.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiScrollBox4D.rc
dcc32 -B -Q -H+ -W+ -N0build -LEbuild -LNbuild FluiScrollBox4D.dpk
brcc32 demo\DemoScrollBox.rc
dcc32 -B -Q -H+ -W+ -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoScrollBox.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32 -H+ -W+` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
