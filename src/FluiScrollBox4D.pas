unit FluiScrollBox4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.ExtCtrls,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  FLUI_ZINC_950 = $000B0909; // #09090B
  FLUI_ZINC_900 = $001B1818; // #18181B
  FLUI_ZINC_800 = $002A2727; // #27272A
  FLUI_ZINC_500 = $007A7171; // #71717A
  FLUI_ZINC_400 = $00A1A1AA; // Zinc-400 hover gray
  FLUI_ZINC_300 = $00D4D4D8; // Zinc-300 thumb gray
  FLUI_ZINC_200 = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100 = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50  = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_600 = $00EB6325; // #2563EB
  FLUI_BLUE_50  = $00FFF6EF; // #EFF6FF
  FLUI_EMERALD  = $00699605; // #059669

type
  TFluiScrollBarsMode = (
    fsbVertical,
    fsbHorizontal,
    fsbBoth,
    fsbNone
  );

  TFluiScrollBarStyle = (
    sbsOverlay,
    sbsClassic,
    sbsMinimal,
    sbsPill
  );

  TFluiScrollOrientation = (
    fsoVertical,
    fsoHorizontal
  );

  TFluiScrollBox = class;

  TFluiScrollContent = class(TCustomControl)
  private
    FOwnerBox: TFluiScrollBox;
  protected
    procedure Paint; override;
    procedure AlignControls(AControl: TControl; var Rect: TRect); override;
    procedure CMControlListChange(var Message: TCMControlListChange); message CM_CONTROLLISTCHANGE;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMMouseHWheel(var Message: TMessage); message WM_MOUSEHWHEEL;
    procedure WMNCHitTest(var Message: TWMNCHitTest); message WM_NCHITTEST;
  public
    constructor CreateInternal(AOwnerBox: TFluiScrollBox);
  end;

  TFluiScrollViewport = class(TCustomControl)
  private
    FOwnerBox: TFluiScrollBox;
  protected
    procedure Paint; override;
    procedure CreateWnd; override;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMMouseHWheel(var Message: TMessage); message WM_MOUSEHWHEEL;
    procedure WMNCHitTest(var Message: TWMNCHitTest); message WM_NCHITTEST;
  public
    constructor CreateInternal(AOwnerBox: TFluiScrollBox);
    procedure ApplyRoundClipRegion;
  end;

  TFluiCustomScrollBar = class(TCustomControl)
  private
    FOwnerBox: TFluiScrollBox;
    FOrientation: TFluiScrollOrientation;
    FThumbHovered: Boolean;
    FTrackHovered: Boolean;
    FDragging: Boolean;
    FDragOffset: Integer;
    procedure GetTrackAndThumbRects(out ATrackRect, AThumbRect: TGPRectF;
      out ACanScroll: Boolean);
  protected
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMMouseHWheel(var Message: TMessage); message WM_MOUSEHWHEEL;
    procedure WMNCHitTest(var Message: TWMNCHitTest); message WM_NCHITTEST;
  public
    constructor CreateInternal(AOwnerBox: TFluiScrollBox;
      AOrientation: TFluiScrollOrientation);
    property IsDragging: Boolean read FDragging;
    property TrackHovered: Boolean read FTrackHovered;
  end;

  TFluiScrollBox = class(TCustomControl)
  private
    FViewport: TFluiScrollViewport;
    FContent: TFluiScrollContent;
    FVertBar: TFluiCustomScrollBar;
    FHorzBar: TFluiCustomScrollBar;

    FBackgroundColor: TColor;
    FBorderColor: TColor;
    FBorderWidth: Single;
    FRounding: Integer;
    FShowScrollShadows: Boolean;

    FScrollBars: TFluiScrollBarsMode;
    FScrollBarStyle: TFluiScrollBarStyle;
    FScrollBarWidth: Integer;
    FScrollBarPadding: Integer;
    FScrollBarRounding: Integer;
    FScrollBarTrackColor: TColor;
    FScrollBarTrackVisible: Boolean;
    FScrollBarThumbColor: TColor;
    FScrollBarThumbHoverColor: TColor;
    FScrollBarThumbActiveColor: TColor;
    FScrollBarAutoHide: Boolean;
    FScrollBarAlwaysVisible: Boolean;
    FScrollStep: Integer;
    FSmoothScroll: Boolean;

    FScrollPosX: Integer;
    FScrollPosY: Integer;
    FCurrentX: Single;
    FCurrentY: Single;
    FTargetX: Single;
    FTargetY: Single;
    FContentWidth: Integer;
    FContentHeight: Integer;

    FAnimTimer: TTimer;
    FBarOpacity: Single;
    FTargetBarOpacity: Single;
    FLastActivityTick: Cardinal;
    FBoxHovered: Boolean;

    FInternalUpdate: Boolean;
    FUpdatingLayout: Boolean;
    FSyncingColor: Boolean;

    FOnScroll: TNotifyEvent;

    procedure SetBackgroundColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetBorderWidth(const Value: Single);
    function IsBorderWidthStored: Boolean;
    procedure SetRounding(const Value: Integer);
    procedure SetShowScrollShadows(const Value: Boolean);

    procedure SetScrollBars(const Value: TFluiScrollBarsMode);
    procedure SetScrollBarStyle(const Value: TFluiScrollBarStyle);
    procedure SetScrollBarWidth(const Value: Integer);
    procedure SetScrollBarPadding(const Value: Integer);
    procedure SetScrollBarRounding(const Value: Integer);
    procedure SetScrollBarTrackColor(const Value: TColor);
    procedure SetScrollBarTrackVisible(const Value: Boolean);
    procedure SetScrollBarThumbColor(const Value: TColor);
    procedure SetScrollBarThumbHoverColor(const Value: TColor);
    procedure SetScrollBarThumbActiveColor(const Value: TColor);
    procedure SetScrollBarAutoHide(const Value: Boolean);
    procedure SetScrollBarAlwaysVisible(const Value: Boolean);
    procedure SetScrollStep(const Value: Integer);
    procedure SetSmoothScroll(const Value: Boolean);

    procedure SetScrollPosX(const Value: Integer);
    procedure SetScrollPosY(const Value: Integer);

    function GetMaxScrollX: Integer;
    function GetMaxScrollY: Integer;
    function GetViewportWidth: Integer;
    function GetViewportHeight: Integer;
    function GetParentSurfaceColor: TColor;
    function IsDarkColor(AColor: TColor): Boolean;
    function CreateRoundedRectPath(const ARect: TGPRectF; ARadius: Single): TGPGraphicsPath;
    function ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;

    function GetVertBarThickness: Integer;
    function GetHorzBarThickness: Integer;
    function GetInnerBorderInset: Integer;

    procedure EnsureAnimTimer;
    procedure UpdateTimerState;
    procedure AnimTimerTick(Sender: TObject);
    procedure NotifyActivity;

    procedure LayoutInternalControls;
    procedure ApplyScrollPosition(ANewX, ANewY: Integer; AFireEvent: Boolean);
    procedure ScrollByDelta(ADeltaX, ADeltaY: Integer);
    procedure SetScrollTarget(ATargetX, ATargetY: Integer; AImmediate: Boolean);
    procedure DrawScrollShadowsOn(AGraphics: TGPGraphics; const ARect: TGPRectF);
    procedure MigrateDirectChildrenToContent;
    procedure HandleHorizontalWheel(AWheelDelta: SmallInt);
  protected
    procedure Loaded; override;
    procedure SetParent(AParent: TWinControl); override;
    procedure CreateWnd; override;
    procedure Paint; override;
    procedure Resize; override;
    function DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
      MousePos: TPoint): Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;

    procedure CMControlChange(var Message: TCMControlChange); message CM_CONTROLCHANGE;
    procedure CMColorChanged(var Message: TMessage); message CM_COLORCHANGED;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMMouseHWheel(var Message: TMessage); message WM_MOUSEHWHEEL;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure ScrollToTop;
    procedure ScrollToBottom;
    procedure ScrollTo(AX, AY: Integer);
    procedure ScrollToControl(AControl: TControl);
    procedure UpdateScrollBounds;

    property ScrollPosX: Integer read FScrollPosX write SetScrollPosX;
    property ScrollPosY: Integer read FScrollPosY write SetScrollPosY;
    property ContentWidth: Integer read FContentWidth;
    property ContentHeight: Integer read FContentHeight;
    property MaxScrollX: Integer read GetMaxScrollX;
    property MaxScrollY: Integer read GetMaxScrollY;
  published
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor default clWhite;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_ZINC_200;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth stored IsBorderWidthStored;
    property Rounding: Integer read FRounding write SetRounding default 10;
    property ShowScrollShadows: Boolean read FShowScrollShadows write SetShowScrollShadows default True;

    property ScrollBars: TFluiScrollBarsMode read FScrollBars write SetScrollBars default fsbVertical;
    property ScrollBarStyle: TFluiScrollBarStyle read FScrollBarStyle write SetScrollBarStyle default sbsOverlay;
    property ScrollBarWidth: Integer read FScrollBarWidth write SetScrollBarWidth default 10;
    property ScrollBarPadding: Integer read FScrollBarPadding write SetScrollBarPadding default 3;
    property ScrollBarRounding: Integer read FScrollBarRounding write SetScrollBarRounding default 5;
    property ScrollBarTrackColor: TColor read FScrollBarTrackColor write SetScrollBarTrackColor default FLUI_ZINC_100;
    property ScrollBarTrackVisible: Boolean read FScrollBarTrackVisible write SetScrollBarTrackVisible default True;
    property ScrollBarThumbColor: TColor read FScrollBarThumbColor write SetScrollBarThumbColor default FLUI_ZINC_300;
    property ScrollBarThumbHoverColor: TColor read FScrollBarThumbHoverColor write SetScrollBarThumbHoverColor default FLUI_ZINC_400;
    property ScrollBarThumbActiveColor: TColor read FScrollBarThumbActiveColor write SetScrollBarThumbActiveColor default FLUI_BLUE_600;
    property ScrollBarAutoHide: Boolean read FScrollBarAutoHide write SetScrollBarAutoHide default False;
    property ScrollBarAlwaysVisible: Boolean read FScrollBarAlwaysVisible write SetScrollBarAlwaysVisible default False;
    property ScrollStep: Integer read FScrollStep write SetScrollStep default 40;
    property SmoothScroll: Boolean read FSmoothScroll write SetSmoothScroll default True;

    property Align;
    property Anchors;
    property Color default clWhite;
    property Constraints;
    property Cursor;
    property Enabled;
    property Font;
    property Padding;
    property ParentColor default False;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnResize;
    property OnScroll: TNotifyEvent read FOnScroll write FOnScroll;
  end;

procedure Register;

implementation

type
  TControlAccess = class(TControl);

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

function ClampInt(AValue, AMin, AMax: Integer): Integer;
begin
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

{ TFluiScrollContent }

constructor TFluiScrollContent.CreateInternal(AOwnerBox: TFluiScrollBox);
begin
  inherited Create(nil);
  FOwnerBox := AOwnerBox;
  ControlStyle := [csAcceptsControls, csCaptureMouse, csClickEvents, csDoubleClicks, csReplicatable];
  DoubleBuffered := True;
  ParentBackground := False;
  TabStop := False;
end;

procedure TFluiScrollContent.Paint;
var
  LGraphics: TGPGraphics;
  LVisibleRect: TGPRectF;
begin
  Canvas.Brush.Color := Color;
  Canvas.FillRect(ClientRect);

  if (FOwnerBox <> nil) and FOwnerBox.FShowScrollShadows and (FOwnerBox.FViewport <> nil) then
  begin
    LGraphics := TGPGraphics.Create(Canvas.Handle);
    try
      LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
      LVisibleRect := MakeRect(
        Single(FOwnerBox.FScrollPosX),
        Single(FOwnerBox.FScrollPosY),
        Single(FOwnerBox.GetViewportWidth),
        Single(FOwnerBox.GetViewportHeight)
      );
      FOwnerBox.DrawScrollShadowsOn(LGraphics, LVisibleRect);
    finally
      LGraphics.Free;
    end;
  end;
end;

procedure TFluiScrollContent.AlignControls(AControl: TControl; var Rect: TRect);
begin
  inherited AlignControls(AControl, Rect);
  if (FOwnerBox <> nil) and (not FOwnerBox.FUpdatingLayout) and
     (not (csDestroying in FOwnerBox.ComponentState)) then
    FOwnerBox.UpdateScrollBounds;
end;

procedure TFluiScrollContent.CMControlListChange(var Message: TCMControlListChange);
begin
  inherited;
  if (FOwnerBox <> nil) and (not FOwnerBox.FUpdatingLayout) and
     (not (csDestroying in FOwnerBox.ComponentState)) then
    FOwnerBox.UpdateScrollBounds;
end;

procedure TFluiScrollContent.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  if FOwnerBox <> nil then
    FOwnerBox.NotifyActivity;
end;

procedure TFluiScrollContent.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiScrollContent.WMMouseHWheel(var Message: TMessage);
begin
  if FOwnerBox <> nil then
  begin
    FOwnerBox.HandleHorizontalWheel(SmallInt(HiWord(Message.WParam)));
    Message.Result := 0;
  end
  else
    inherited;
end;

procedure TFluiScrollContent.WMNCHitTest(var Message: TWMNCHitTest);
begin
  if (FOwnerBox <> nil) and (csDesigning in FOwnerBox.ComponentState) then
    Message.Result := HTTRANSPARENT
  else
    inherited;
end;

{ TFluiScrollViewport }

constructor TFluiScrollViewport.CreateInternal(AOwnerBox: TFluiScrollBox);
begin
  inherited Create(nil);
  FOwnerBox := AOwnerBox;
  ControlStyle := [csAcceptsControls, csCaptureMouse, csClickEvents, csDoubleClicks, csReplicatable];
  DoubleBuffered := True;
  ParentBackground := False;
  TabStop := False;
end;

procedure TFluiScrollViewport.CreateWnd;
begin
  inherited CreateWnd;
  ApplyRoundClipRegion;
end;

procedure TFluiScrollViewport.ApplyRoundClipRegion;
var
  LInnerR: Integer;
  LRgn: HRGN;
begin
  if (FOwnerBox = nil) or (not HandleAllocated) then
    Exit;

  LInnerR := Max(0, FOwnerBox.FRounding - FOwnerBox.GetInnerBorderInset);
  if (LInnerR > 2) and (Width > LInnerR * 2) and (Height > LInnerR * 2) then
  begin
    LRgn := CreateRoundRectRgn(0, 0, Width + 1, Height + 1, LInnerR * 2, LInnerR * 2);
    if LRgn <> 0 then
    begin
      if SetWindowRgn(Handle, LRgn, True) = 0 then
        DeleteObject(LRgn);
    end;
  end
  else
  begin
    SetWindowRgn(Handle, 0, True);
  end;
end;

procedure TFluiScrollViewport.Paint;
begin
  Canvas.Brush.Color := Color;
  Canvas.FillRect(ClientRect);
end;

procedure TFluiScrollViewport.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  if FOwnerBox <> nil then
    FOwnerBox.NotifyActivity;
end;

procedure TFluiScrollViewport.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiScrollViewport.WMMouseHWheel(var Message: TMessage);
begin
  if FOwnerBox <> nil then
  begin
    FOwnerBox.HandleHorizontalWheel(SmallInt(HiWord(Message.WParam)));
    Message.Result := 0;
  end
  else
    inherited;
end;

procedure TFluiScrollViewport.WMNCHitTest(var Message: TWMNCHitTest);
begin
  if (FOwnerBox <> nil) and (csDesigning in FOwnerBox.ComponentState) then
    Message.Result := HTTRANSPARENT
  else
    inherited;
end;

{ TFluiCustomScrollBar }

constructor TFluiCustomScrollBar.CreateInternal(AOwnerBox: TFluiScrollBox;
  AOrientation: TFluiScrollOrientation);
begin
  inherited Create(nil);
  FOwnerBox := AOwnerBox;
  FOrientation := AOrientation;
  ControlStyle := [csCaptureMouse, csClickEvents, csReplicatable];
  DoubleBuffered := True;
  ParentBackground := False;
  TabStop := False;
  Cursor := crHandPoint;
end;

procedure TFluiCustomScrollBar.GetTrackAndThumbRects(out ATrackRect,
  AThumbRect: TGPRectF; out ACanScroll: Boolean);
var
  LPad: Single;
  LBarW: Single;
  LMaxScroll: Integer;
  LViewSize: Integer;
  LContentSize: Integer;
  LScrollPos: Integer;
  LTrackLen: Single;
  LThumbLen: Single;
  LThumbPos: Single;
  LTravel: Single;
  LThick: Single;
  LOffset: Single;
begin
  ATrackRect := MakeRect(0.0, 0.0, 0.0, 0.0);
  AThumbRect := MakeRect(0.0, 0.0, 0.0, 0.0);
  ACanScroll := False;

  if FOwnerBox = nil then
    Exit;

  LPad := FOwnerBox.FScrollBarPadding;
  LBarW := FOwnerBox.FScrollBarWidth;

  if FOrientation = fsoVertical then
  begin
    LMaxScroll := FOwnerBox.GetMaxScrollY;
    LViewSize := Max(1, FOwnerBox.GetViewportHeight);
    LContentSize := Max(LViewSize, FOwnerBox.FContentHeight);
    LScrollPos := FOwnerBox.FScrollPosY;

    if FOwnerBox.FScrollBarStyle = sbsClassic then
    begin
      ATrackRect := MakeRect(1.0, 0.0, Max(2.0, Width - 1.0), Height);
      LThick := Max(4.0, Width - LPad * 2.0);
      LOffset := (Width - LThick) * 0.5;
      LTrackLen := Max(1.0, Height - LPad * 2.0);
    end
    else
    begin
      if (FOwnerBox.FScrollBarStyle = sbsMinimal) and (not FTrackHovered) and (not FDragging) then
        LThick := Max(4.0, LBarW * 0.52)
      else if (FOwnerBox.FScrollBarStyle = sbsOverlay) and (not FTrackHovered) and (not FDragging) then
        LThick := Max(4.0, LBarW * 0.82)
      else
        LThick := Max(4.0, LBarW);

      ATrackRect := MakeRect(
        Max(0.5, Width - LPad - LBarW),
        LPad,
        Max(2.0, LBarW),
        Max(2.0, Height - LPad * 2.0)
      );
      LOffset := ATrackRect.X + (ATrackRect.Width - LThick) * 0.5;
      LTrackLen := Max(1.0, Height - LPad * 2.0);
    end;

    ACanScroll := LMaxScroll > 0;
    if ACanScroll then
    begin
      LThumbLen := Max(28.0, Min(LTrackLen, (LViewSize / LContentSize) * LTrackLen));
      LTravel := Max(0.0, LTrackLen - LThumbLen);
      LThumbPos := LPad + (LScrollPos / LMaxScroll) * LTravel;

      if FOwnerBox.FScrollBarStyle = sbsPill then
        AThumbRect := MakeRect(LOffset + 1.0, LThumbPos + 1.0, Max(3.0, LThick - 2.0), Max(12.0, LThumbLen - 2.0))
      else
        AThumbRect := MakeRect(LOffset, LThumbPos, LThick, LThumbLen);
    end;
  end
  else
  begin
    LMaxScroll := FOwnerBox.GetMaxScrollX;
    LViewSize := Max(1, FOwnerBox.GetViewportWidth);
    LContentSize := Max(LViewSize, FOwnerBox.FContentWidth);
    LScrollPos := FOwnerBox.FScrollPosX;

    if FOwnerBox.FScrollBarStyle = sbsClassic then
    begin
      ATrackRect := MakeRect(0.0, 1.0, Width, Max(2.0, Height - 1.0));
      LThick := Max(4.0, Height - LPad * 2.0);
      LOffset := (Height - LThick) * 0.5;
      LTrackLen := Max(1.0, Width - LPad * 2.0);
    end
    else
    begin
      if (FOwnerBox.FScrollBarStyle = sbsMinimal) and (not FTrackHovered) and (not FDragging) then
        LThick := Max(4.0, LBarW * 0.52)
      else if (FOwnerBox.FScrollBarStyle = sbsOverlay) and (not FTrackHovered) and (not FDragging) then
        LThick := Max(4.0, LBarW * 0.82)
      else
        LThick := Max(4.0, LBarW);

      ATrackRect := MakeRect(
        LPad,
        Max(0.5, Height - LPad - LBarW),
        Max(2.0, Width - LPad * 2.0),
        Max(2.0, LBarW)
      );
      LOffset := ATrackRect.Y + (ATrackRect.Height - LThick) * 0.5;
      LTrackLen := Max(1.0, Width - LPad * 2.0);
    end;

    ACanScroll := LMaxScroll > 0;
    if ACanScroll then
    begin
      LThumbLen := Max(28.0, Min(LTrackLen, (LViewSize / LContentSize) * LTrackLen));
      LTravel := Max(0.0, LTrackLen - LThumbLen);
      LThumbPos := LPad + (LScrollPos / LMaxScroll) * LTravel;

      if FOwnerBox.FScrollBarStyle = sbsPill then
        AThumbRect := MakeRect(LThumbPos + 1.0, LOffset + 1.0, Max(12.0, LThumbLen - 2.0), Max(3.0, LThick - 2.0))
      else
        AThumbRect := MakeRect(LThumbPos, LOffset, LThumbLen, LThick);
    end;
  end;
end;

procedure TFluiCustomScrollBar.Paint;
var
  LGraphics: TGPGraphics;
  LTrackRect, LThumbRect: TGPRectF;
  LCanScroll: Boolean;
  LOpacity: Single;
  LTrackAlpha, LThumbAlpha: Byte;
  LTrackRadius, LThumbRadius: Single;
  LTrackPath, LThumbPath: TGPGraphicsPath;
  LTrackBrush, LThumbBrush: TGPSolidBrush;
  LSepPen: TGPPen;
  LThumbCol: TColor;
  LShowTrack: Boolean;
begin
  if FOwnerBox = nil then
    Exit;

  Canvas.Brush.Color := FOwnerBox.FBackgroundColor;
  Canvas.FillRect(ClientRect);

  if FOwnerBox.FScrollBarAutoHide and (not (csDesigning in FOwnerBox.ComponentState)) then
    LOpacity := FOwnerBox.FBarOpacity
  else
    LOpacity := 1.0;

  if LOpacity <= 0.02 then
    Exit;

  GetTrackAndThumbRects(LTrackRect, LThumbRect, LCanScroll);

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    // Determine whether to draw track
    LShowTrack := FOwnerBox.FScrollBarTrackVisible;
    if (FOwnerBox.FScrollBarStyle = sbsMinimal) and (not FTrackHovered) and (not FDragging) then
      LShowTrack := False;

    if LShowTrack and (LTrackRect.Width > 0.5) and (LTrackRect.Height > 0.5) then
    begin
      if FOwnerBox.FScrollBarStyle = sbsClassic then
        LTrackRadius := 0.0
      else if FOwnerBox.FScrollBarStyle = sbsPill then
        LTrackRadius := Min(LTrackRect.Width, LTrackRect.Height) * 0.5
      else
        LTrackRadius := Min(FOwnerBox.FScrollBarRounding, Min(LTrackRect.Width, LTrackRect.Height) * 0.5);

      LTrackAlpha := ClampByte(Round(255.0 * LOpacity));
      LTrackPath := FOwnerBox.CreateRoundedRectPath(LTrackRect, LTrackRadius);
      try
        LTrackBrush := TGPSolidBrush.Create(FOwnerBox.ColorToGDIP(FOwnerBox.FScrollBarTrackColor, LTrackAlpha));
        try
          LGraphics.FillPath(LTrackBrush, LTrackPath);
        finally
          LTrackBrush.Free;
        end;
      finally
        LTrackPath.Free;
      end;

      // Subtle inner separator line in Classic style
      if FOwnerBox.FScrollBarStyle = sbsClassic then
      begin
        LSepPen := TGPPen.Create(FOwnerBox.ColorToGDIP(FOwnerBox.FBorderColor, ClampByte(Round(180.0 * LOpacity))), 1.0);
        try
          if FOrientation = fsoVertical then
            LGraphics.DrawLine(LSepPen, 0.5, 0.0, 0.5, Height)
          else
            LGraphics.DrawLine(LSepPen, 0.0, 0.5, Width, 0.5);
        finally
          LSepPen.Free;
        end;
      end;
    end;

    // Draw thumb
    if LCanScroll and (LThumbRect.Width > 1.0) and (LThumbRect.Height > 1.0) then
    begin
      if FDragging then
        LThumbCol := FOwnerBox.FScrollBarThumbActiveColor
      else if FThumbHovered or FTrackHovered then
        LThumbCol := FOwnerBox.FScrollBarThumbHoverColor
      else
        LThumbCol := FOwnerBox.FScrollBarThumbColor;

      if FOwnerBox.FScrollBarStyle = sbsPill then
        LThumbRadius := Min(LThumbRect.Width, LThumbRect.Height) * 0.5
      else
        LThumbRadius := Min(FOwnerBox.FScrollBarRounding, Min(LThumbRect.Width, LThumbRect.Height) * 0.5);

      LThumbAlpha := ClampByte(Round(255.0 * LOpacity));
      LThumbPath := FOwnerBox.CreateRoundedRectPath(LThumbRect, LThumbRadius);
      try
        LThumbBrush := TGPSolidBrush.Create(FOwnerBox.ColorToGDIP(LThumbCol, LThumbAlpha));
        try
          LGraphics.FillPath(LThumbBrush, LThumbPath);
        finally
          LThumbBrush.Free;
        end;
      finally
        LThumbPath.Free;
      end;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiCustomScrollBar.MouseDown(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  LTrackRect, LThumbRect: TGPRectF;
  LCanScroll: Boolean;
  LMaxScroll: Integer;
  LTrackStart, LTrackLen, LThumbLen, LTravel, LRatio: Single;
  LNewPos: Integer;
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button <> mbLeft) or (FOwnerBox = nil) or (not FOwnerBox.Enabled) then
    Exit;

  FOwnerBox.NotifyActivity;
  GetTrackAndThumbRects(LTrackRect, LThumbRect, LCanScroll);
  if not LCanScroll then
    Exit;

  if FOrientation = fsoVertical then
  begin
    if (Y >= LThumbRect.Y - 2) and (Y <= LThumbRect.Y + LThumbRect.Height + 2) then
    begin
      FDragging := True;
      FDragOffset := Y - Round(LThumbRect.Y);
      Invalidate;
    end
    else
    begin
      // Track click-to-jump
      LMaxScroll := FOwnerBox.GetMaxScrollY;
      LTrackStart := FOwnerBox.FScrollBarPadding;
      LTrackLen := Max(1.0, Height - LTrackStart * 2.0);
      LThumbLen := LThumbRect.Height;
      LTravel := Max(1.0, LTrackLen - LThumbLen);
      LRatio := (Y - LTrackStart - LThumbLen * 0.5) / LTravel;
      LNewPos := ClampInt(Round(LRatio * LMaxScroll), 0, LMaxScroll);
      FOwnerBox.SetScrollTarget(FOwnerBox.FScrollPosX, LNewPos, False);
    end;
  end
  else
  begin
    if (X >= LThumbRect.X - 2) and (X <= LThumbRect.X + LThumbRect.Width + 2) then
    begin
      FDragging := True;
      FDragOffset := X - Round(LThumbRect.X);
      Invalidate;
    end
    else
    begin
      LMaxScroll := FOwnerBox.GetMaxScrollX;
      LTrackStart := FOwnerBox.FScrollBarPadding;
      LTrackLen := Max(1.0, Width - LTrackStart * 2.0);
      LThumbLen := LThumbRect.Width;
      LTravel := Max(1.0, LTrackLen - LThumbLen);
      LRatio := (X - LTrackStart - LThumbLen * 0.5) / LTravel;
      LNewPos := ClampInt(Round(LRatio * LMaxScroll), 0, LMaxScroll);
      FOwnerBox.SetScrollTarget(LNewPos, FOwnerBox.FScrollPosY, False);
    end;
  end;
end;

procedure TFluiCustomScrollBar.MouseMove(Shift: TShiftState; X, Y: Integer);
var
  LTrackRect, LThumbRect: TGPRectF;
  LCanScroll: Boolean;
  LOverThumb: Boolean;
  LMaxScroll: Integer;
  LTrackStart, LTrackLen, LThumbLen, LTravel, LRatio: Single;
  LNewPos: Integer;
begin
  inherited MouseMove(Shift, X, Y);
  if FOwnerBox = nil then
    Exit;

  GetTrackAndThumbRects(LTrackRect, LThumbRect, LCanScroll);

  if FDragging and LCanScroll then
  begin
    FOwnerBox.NotifyActivity;
    if FOrientation = fsoVertical then
    begin
      LMaxScroll := FOwnerBox.GetMaxScrollY;
      LTrackStart := FOwnerBox.FScrollBarPadding;
      LTrackLen := Max(1.0, Height - LTrackStart * 2.0);
      LThumbLen := LThumbRect.Height;
      LTravel := Max(1.0, LTrackLen - LThumbLen);
      LRatio := ((Y - FDragOffset) - LTrackStart) / LTravel;
      LNewPos := ClampInt(Round(LRatio * LMaxScroll), 0, LMaxScroll);
      FOwnerBox.SetScrollTarget(FOwnerBox.FScrollPosX, LNewPos, True);
    end
    else
    begin
      LMaxScroll := FOwnerBox.GetMaxScrollX;
      LTrackStart := FOwnerBox.FScrollBarPadding;
      LTrackLen := Max(1.0, Width - LTrackStart * 2.0);
      LThumbLen := LThumbRect.Width;
      LTravel := Max(1.0, LTrackLen - LThumbLen);
      LRatio := ((X - FDragOffset) - LTrackStart) / LTravel;
      LNewPos := ClampInt(Round(LRatio * LMaxScroll), 0, LMaxScroll);
      FOwnerBox.SetScrollTarget(LNewPos, FOwnerBox.FScrollPosY, True);
    end;
    Exit;
  end;

  if FOrientation = fsoVertical then
    LOverThumb := LCanScroll and (Y >= LThumbRect.Y - 2) and (Y <= LThumbRect.Y + LThumbRect.Height + 2)
  else
    LOverThumb := LCanScroll and (X >= LThumbRect.X - 2) and (X <= LThumbRect.X + LThumbRect.Width + 2);

  if FThumbHovered <> LOverThumb then
  begin
    FThumbHovered := LOverThumb;
    Invalidate;
  end;
end;

procedure TFluiCustomScrollBar.MouseUp(Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseUp(Button, Shift, X, Y);
  if (Button = mbLeft) and FDragging then
  begin
    FDragging := False;
    if FOwnerBox <> nil then
      FOwnerBox.NotifyActivity;
    Invalidate;
  end;
end;

procedure TFluiCustomScrollBar.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FTrackHovered := True;
  if FOwnerBox <> nil then
    FOwnerBox.NotifyActivity;
  Invalidate;
end;

procedure TFluiCustomScrollBar.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FTrackHovered := False;
  FThumbHovered := False;
  if FOwnerBox <> nil then
    FOwnerBox.UpdateTimerState;
  Invalidate;
end;

procedure TFluiCustomScrollBar.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiCustomScrollBar.WMMouseHWheel(var Message: TMessage);
begin
  if FOwnerBox <> nil then
  begin
    FOwnerBox.HandleHorizontalWheel(SmallInt(HiWord(Message.WParam)));
    Message.Result := 0;
  end
  else
    inherited;
end;

procedure TFluiCustomScrollBar.WMNCHitTest(var Message: TWMNCHitTest);
begin
  if (FOwnerBox <> nil) and (csDesigning in FOwnerBox.ComponentState) then
    Message.Result := HTTRANSPARENT
  else
    inherited;
end;

{ TFluiScrollBox }

constructor TFluiScrollBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csAcceptsControls] - [csOpaque];
  DoubleBuffered := True;
  ParentColor := False;
  ParentBackground := False;
  TabStop := True;

  Font.Name := 'Google Sans';
  Font.Size := 9;
  Font.Color := FLUI_ZINC_900;

  FBackgroundColor := clWhite;
  inherited Color := clWhite;
  FBorderColor := FLUI_ZINC_200;
  FBorderWidth := 1.0;
  FRounding := 10;
  FShowScrollShadows := True;

  FScrollBars := fsbVertical;
  FScrollBarStyle := sbsOverlay;
  FScrollBarWidth := 10;
  FScrollBarPadding := 3;
  FScrollBarRounding := 5;
  FScrollBarTrackColor := FLUI_ZINC_100;
  FScrollBarTrackVisible := True;
  FScrollBarThumbColor := FLUI_ZINC_300;
  FScrollBarThumbHoverColor := FLUI_ZINC_400;
  FScrollBarThumbActiveColor := FLUI_BLUE_600;
  FScrollBarAutoHide := False;
  FScrollBarAlwaysVisible := False;
  FScrollStep := 40;
  FSmoothScroll := True;

  FScrollPosX := 0;
  FScrollPosY := 0;
  FCurrentX := 0.0;
  FCurrentY := 0.0;
  FTargetX := 0.0;
  FTargetY := 0.0;
  FContentWidth := 0;
  FContentHeight := 0;

  FAnimTimer := nil;
  FBarOpacity := 1.0;
  FTargetBarOpacity := 1.0;
  FLastActivityTick := GetTickCount;
  FBoxHovered := False;

  FInternalUpdate := True;
  try
    FViewport := TFluiScrollViewport.CreateInternal(Self);
    FViewport.Parent := Self;
    FViewport.Color := FBackgroundColor;

    FContent := TFluiScrollContent.CreateInternal(Self);
    FContent.Parent := FViewport;
    FContent.Color := FBackgroundColor;

    FVertBar := TFluiCustomScrollBar.CreateInternal(Self, fsoVertical);
    FVertBar.Parent := Self;

    FHorzBar := TFluiCustomScrollBar.CreateInternal(Self, fsoHorizontal);
    FHorzBar.Parent := Self;
  finally
    FInternalUpdate := False;
  end;

  Width := 320;
  Height := 240;
  LayoutInternalControls;
end;

destructor TFluiScrollBox.Destroy;
begin
  FreeAndNil(FAnimTimer);
  // Internal controls have Parent = Self/FViewport and Owner = nil,
  // so VCL destroys them automatically with Self, or we free safely:
  FInternalUpdate := True;
  FreeAndNil(FVertBar);
  FreeAndNil(FHorzBar);
  FreeAndNil(FContent);
  FreeAndNil(FViewport);
  inherited Destroy;
end;

procedure TFluiScrollBox.Loaded;
begin
  inherited Loaded;
  if not (csDesigning in ComponentState) then
    MigrateDirectChildrenToContent;
  UpdateScrollBounds;
  LayoutInternalControls;
  Invalidate;
end;

procedure TFluiScrollBox.SetParent(AParent: TWinControl);
begin
  inherited SetParent(AParent);
  LayoutInternalControls;
  Invalidate;
end;

procedure TFluiScrollBox.CreateWnd;
begin
  inherited CreateWnd;
  LayoutInternalControls;
end;

procedure TFluiScrollBox.MigrateDirectChildrenToContent;
var
  I: Integer;
  LChild: TControl;
  LInset: Integer;
begin
  if (FContent = nil) or (FViewport = nil) then
    Exit;

  LInset := GetInnerBorderInset;
  FInternalUpdate := True;
  try
    for I := ControlCount - 1 downto 0 do
    begin
      LChild := Controls[I];
      if (LChild <> FViewport) and (LChild <> FVertBar) and (LChild <> FHorzBar) then
      begin
        LChild.Parent := FContent;
        if LChild.Align = alNone then
        begin
          LChild.Left := Max(0, LChild.Left - LInset);
          LChild.Top := Max(0, LChild.Top - LInset);
        end;
      end;
    end;
  finally
    FInternalUpdate := False;
  end;
end;

function TFluiScrollBox.GetParentSurfaceColor: TColor;
begin
  if Parent <> nil then
    Result := TControlAccess(Parent).Color
  else
    Result := clBtnFace;
end;

function TFluiScrollBox.IsDarkColor(AColor: TColor): Boolean;
var
  LRGB: COLORREF;
  LLuma: Single;
begin
  LRGB := ColorToRGB(AColor);
  LLuma := (0.299 * GetRValue(LRGB)) + (0.587 * GetGValue(LRGB)) + (0.114 * GetBValue(LRGB));
  Result := LLuma < 128.0;
end;

function TFluiScrollBox.CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LDiam: Single;
  LRight: Single;
  LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.0) or (ARect.Height <= 0.0) then
    Exit;

  if ARadius <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LDiam := Min(ARadius * 2.0, Min(ARect.Width, ARect.Height));
  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  Result.AddArc(ARect.X, ARect.Y, LDiam, LDiam, 180.0, 90.0);
  Result.AddArc(LRight - LDiam, ARect.Y, LDiam, LDiam, 270.0, 90.0);
  Result.AddArc(LRight - LDiam, LBottom - LDiam, LDiam, LDiam, 0.0, 90.0);
  Result.AddArc(ARect.X, LBottom - LDiam, LDiam, LDiam, 90.0, 90.0);
  Result.CloseFigure;
end;

function TFluiScrollBox.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiScrollBox.GetInnerBorderInset: Integer;
begin
  if FBorderWidth <= 0.05 then
    Result := 1
  else
    Result := Max(2, Ceil(FBorderWidth) + 1);
end;

function TFluiScrollBox.GetVertBarThickness: Integer;
begin
  Result := FScrollBarWidth + FScrollBarPadding * 2;
end;

function TFluiScrollBox.GetHorzBarThickness: Integer;
begin
  Result := FScrollBarWidth + FScrollBarPadding * 2;
end;

function TFluiScrollBox.GetViewportWidth: Integer;
begin
  if Assigned(FViewport) then
    Result := Max(1, FViewport.Width)
  else
    Result := Max(1, Width - GetInnerBorderInset * 2);
end;

function TFluiScrollBox.GetViewportHeight: Integer;
begin
  if Assigned(FViewport) then
    Result := Max(1, FViewport.Height)
  else
    Result := Max(1, Height - GetInnerBorderInset * 2);
end;

function TFluiScrollBox.GetMaxScrollX: Integer;
begin
  if not (FScrollBars in [fsbHorizontal, fsbBoth]) then
    Result := 0
  else
    Result := Max(0, FContentWidth - GetViewportWidth);
end;

function TFluiScrollBox.GetMaxScrollY: Integer;
begin
  if not (FScrollBars in [fsbVertical, fsbBoth]) then
    Result := 0
  else
    Result := Max(0, FContentHeight - GetViewportHeight);
end;

procedure TFluiScrollBox.SetBackgroundColor(const Value: TColor);
begin
  if FBackgroundColor <> Value then
  begin
    FBackgroundColor := Value;
    FSyncingColor := True;
    try
      inherited Color := Value;
    finally
      FSyncingColor := False;
    end;
    if Assigned(FViewport) then
      FViewport.Color := Value;
    if Assigned(FContent) then
      FContent.Color := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := Max(0.0, Min(6.0, Value));
  if Abs(FBorderWidth - LClamped) > 0.001 then
  begin
    FBorderWidth := LClamped;
    LayoutInternalControls;
    Invalidate;
  end;
end;

function TFluiScrollBox.IsBorderWidthStored: Boolean;
begin
  Result := Abs(FBorderWidth - 1.0) > 0.001;
end;

procedure TFluiScrollBox.SetRounding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(48, Value));
  if FRounding <> LClamped then
  begin
    FRounding := LClamped;
    if Assigned(FViewport) then
      FViewport.ApplyRoundClipRegion;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetShowScrollShadows(const Value: Boolean);
begin
  if FShowScrollShadows <> Value then
  begin
    FShowScrollShadows := Value;
    if Assigned(FContent) then
      FContent.Invalidate;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBars(const Value: TFluiScrollBarsMode);
begin
  if FScrollBars <> Value then
  begin
    FScrollBars := Value;
    UpdateScrollBounds;
    LayoutInternalControls;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarStyle(const Value: TFluiScrollBarStyle);
begin
  if FScrollBarStyle <> Value then
  begin
    FScrollBarStyle := Value;
    LayoutInternalControls;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarWidth(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 4, 24);
  if FScrollBarWidth <> LClamped then
  begin
    FScrollBarWidth := LClamped;
    LayoutInternalControls;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarPadding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, 12);
  if FScrollBarPadding <> LClamped then
  begin
    FScrollBarPadding := LClamped;
    LayoutInternalControls;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarRounding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, 20);
  if FScrollBarRounding <> LClamped then
  begin
    FScrollBarRounding := LClamped;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarTrackColor(const Value: TColor);
begin
  if FScrollBarTrackColor <> Value then
  begin
    FScrollBarTrackColor := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarTrackVisible(const Value: Boolean);
begin
  if FScrollBarTrackVisible <> Value then
  begin
    FScrollBarTrackVisible := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarThumbColor(const Value: TColor);
begin
  if FScrollBarThumbColor <> Value then
  begin
    FScrollBarThumbColor := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarThumbHoverColor(const Value: TColor);
begin
  if FScrollBarThumbHoverColor <> Value then
  begin
    FScrollBarThumbHoverColor := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarThumbActiveColor(const Value: TColor);
begin
  if FScrollBarThumbActiveColor <> Value then
  begin
    FScrollBarThumbActiveColor := Value;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarAutoHide(const Value: Boolean);
begin
  if FScrollBarAutoHide <> Value then
  begin
    FScrollBarAutoHide := Value;
    if not FScrollBarAutoHide then
    begin
      FBarOpacity := 1.0;
      FTargetBarOpacity := 1.0;
    end
    else
    begin
      FLastActivityTick := GetTickCount;
      FTargetBarOpacity := 1.0;
    end;
    UpdateTimerState;
    if Assigned(FVertBar) then
      FVertBar.Invalidate;
    if Assigned(FHorzBar) then
      FHorzBar.Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollBarAlwaysVisible(const Value: Boolean);
begin
  if FScrollBarAlwaysVisible <> Value then
  begin
    FScrollBarAlwaysVisible := Value;
    LayoutInternalControls;
    Invalidate;
  end;
end;

procedure TFluiScrollBox.SetScrollStep(const Value: Integer);
begin
  FScrollStep := ClampInt(Value, 4, 400);
end;

procedure TFluiScrollBox.SetSmoothScroll(const Value: Boolean);
begin
  if FSmoothScroll <> Value then
  begin
    FSmoothScroll := Value;
    if not FSmoothScroll then
    begin
      FCurrentX := FTargetX;
      FCurrentY := FTargetY;
      ApplyScrollPosition(Round(FTargetX), Round(FTargetY), True);
    end;
    UpdateTimerState;
  end;
end;

procedure TFluiScrollBox.SetScrollPosX(const Value: Integer);
begin
  SetScrollTarget(Value, FScrollPosY, not FSmoothScroll);
end;

procedure TFluiScrollBox.SetScrollPosY(const Value: Integer);
begin
  SetScrollTarget(FScrollPosX, Value, not FSmoothScroll);
end;

procedure TFluiScrollBox.EnsureAnimTimer;
begin
  if csDesigning in ComponentState then
    Exit;

  if FAnimTimer = nil then
  begin
    FAnimTimer := TTimer.Create(nil);
    FAnimTimer.Interval := 16;
    FAnimTimer.OnTimer := AnimTimerTick;
  end;
end;

procedure TFluiScrollBox.UpdateTimerState;
var
  LNeedsScrollAnim: Boolean;
  LNeedsFadeAnim: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := False;
    Exit;
  end;

  LNeedsScrollAnim := FSmoothScroll and
    ((Abs(FCurrentX - FTargetX) > 0.35) or (Abs(FCurrentY - FTargetY) > 0.35));

  LNeedsFadeAnim := FScrollBarAutoHide and
    ((Abs(FBarOpacity - FTargetBarOpacity) > 0.01) or (FBarOpacity > 0.01));

  if LNeedsScrollAnim or LNeedsFadeAnim then
  begin
    EnsureAnimTimer;
    if Assigned(FAnimTimer) then
      FAnimTimer.Enabled := True;
  end
  else if Assigned(FAnimTimer) then
  begin
    FAnimTimer.Enabled := False;
  end;
end;

procedure TFluiScrollBox.NotifyActivity;
begin
  FLastActivityTick := GetTickCount;
  if FScrollBarAutoHide then
    FTargetBarOpacity := 1.0;
  UpdateTimerState;
end;

procedure TFluiScrollBox.AnimTimerTick(Sender: TObject);
var
  LScrollChanged: Boolean;
  LNewX, LNewY: Integer;
  LElapsed: Cardinal;
  LAnyBarActive: Boolean;
  LPrevOpacity: Single;
begin
  LScrollChanged := False;

  if FSmoothScroll then
  begin
    if Abs(FCurrentX - FTargetX) > 0.35 then
    begin
      FCurrentX := FCurrentX + (FTargetX - FCurrentX) * 0.24;
      LScrollChanged := True;
    end
    else if Abs(FCurrentX - FTargetX) > 0.001 then
    begin
      FCurrentX := FTargetX;
      LScrollChanged := True;
    end;

    if Abs(FCurrentY - FTargetY) > 0.35 then
    begin
      FCurrentY := FCurrentY + (FTargetY - FCurrentY) * 0.24;
      LScrollChanged := True;
    end
    else if Abs(FCurrentY - FTargetY) > 0.001 then
    begin
      FCurrentY := FTargetY;
      LScrollChanged := True;
    end;

    if LScrollChanged then
    begin
      LNewX := ClampInt(Round(FCurrentX), 0, GetMaxScrollX);
      LNewY := ClampInt(Round(FCurrentY), 0, GetMaxScrollY);
      ApplyScrollPosition(LNewX, LNewY, True);
    end;
  end;

  if FScrollBarAutoHide then
  begin
    LAnyBarActive := FBoxHovered or
      (HandleAllocated and Visible and PtInRect(ClientRect, ScreenToClient(Mouse.CursorPos))) or
      (Assigned(FVertBar) and (FVertBar.IsDragging or FVertBar.TrackHovered)) or
      (Assigned(FHorzBar) and (FHorzBar.IsDragging or FHorzBar.TrackHovered));

    LElapsed := GetTickCount - FLastActivityTick;
    if LAnyBarActive or (LElapsed < 1100) then
      FTargetBarOpacity := 1.0
    else
      FTargetBarOpacity := 0.0;

    LPrevOpacity := FBarOpacity;
    if Abs(FBarOpacity - FTargetBarOpacity) > 0.02 then
      FBarOpacity := FBarOpacity + (FTargetBarOpacity - FBarOpacity) * 0.18
    else
      FBarOpacity := FTargetBarOpacity;

    if Abs(FBarOpacity - LPrevOpacity) > 0.005 then
    begin
      if Assigned(FVertBar) and FVertBar.Visible then
        FVertBar.Invalidate;
      if Assigned(FHorzBar) and FHorzBar.Visible then
        FHorzBar.Invalidate;
    end;
  end;

  UpdateTimerState;
end;

procedure TFluiScrollBox.LayoutInternalControls;
var
  LInset: Integer;
  LInnerW, LInnerH: Integer;
  LShowV, LShowH: Boolean;
  LVThick, LHThick: Integer;
  LViewW, LViewH: Integer;
  LCornerPad: Integer;
begin
  if (FViewport = nil) or (FContent = nil) or (FVertBar = nil) or (FHorzBar = nil) then
    Exit;

  FUpdatingLayout := True;
  try
    // In Design-Time keep internal helper controls hidden so the user can
    // click, select, drag and drop children directly anywhere on TFluiScrollBox.
    if csDesigning in ComponentState then
    begin
      FViewport.Visible := False;
      FVertBar.Visible := False;
      FHorzBar.Visible := False;
      Exit;
    end;

    if not FViewport.Visible then
      FViewport.Visible := True;

    LInset := GetInnerBorderInset;
    LInnerW := Max(1, Width - LInset * 2);
    LInnerH := Max(1, Height - LInset * 2);

    LVThick := GetVertBarThickness;
    LHThick := GetHorzBarThickness;

    // First pass check using full inner size
    LShowV := (FScrollBars in [fsbVertical, fsbBoth]) and
      (FScrollBarAlwaysVisible or (FContentHeight > LInnerH));
    LShowH := (FScrollBars in [fsbHorizontal, fsbBoth]) and
      (FScrollBarAlwaysVisible or (FContentWidth > LInnerW));

    // In Classic mode, showing one bar can cause the other axis to overflow
    if FScrollBarStyle = sbsClassic then
    begin
      if LShowV and (FScrollBars = fsbBoth) and (not LShowH) and
         (FContentWidth > Max(1, LInnerW - LVThick)) then
        LShowH := True;
      if LShowH and (FScrollBars = fsbBoth) and (not LShowV) and
         (FContentHeight > Max(1, LInnerH - LHThick)) then
        LShowV := True;
    end;

    if FScrollBarStyle = sbsClassic then
    begin
      LViewW := Max(1, LInnerW - Ord(LShowV) * LVThick);
      LViewH := Max(1, LInnerH - Ord(LShowH) * LHThick);
    end
    else
    begin
      LViewW := LInnerW;
      LViewH := LInnerH;
    end;

    FViewport.SetBounds(LInset, LInset, LViewW, LViewH);
    FViewport.ApplyRoundClipRegion;

    // Position scrollbars cleanly inside rounded border
    LCornerPad := 0;
    if (FScrollBarStyle <> sbsClassic) and (FRounding > 6) then
      LCornerPad := Min(FRounding div 3, 6);

    if LShowV then
    begin
      FVertBar.SetBounds(
        Width - LInset - LVThick,
        LInset + LCornerPad,
        LVThick,
        Max(16, LInnerH - LCornerPad * 2 - Ord(LShowH) * LHThick)
      );
      FVertBar.Visible := True;
      FVertBar.BringToFront;
      FVertBar.Invalidate;
    end
    else
    begin
      FVertBar.Visible := False;
    end;

    if LShowH then
    begin
      FHorzBar.SetBounds(
        LInset + LCornerPad,
        Height - LInset - LHThick,
        Max(16, LInnerW - LCornerPad * 2 - Ord(LShowV) * LVThick),
        LHThick
      );
      FHorzBar.Visible := True;
      FHorzBar.BringToFront;
      FHorzBar.Invalidate;
    end
    else
    begin
      FHorzBar.Visible := False;
    end;

    // Clamp scroll positions after layout change
    FScrollPosX := ClampInt(FScrollPosX, 0, GetMaxScrollX);
    FScrollPosY := ClampInt(FScrollPosY, 0, GetMaxScrollY);
    FCurrentX := ClampInt(Round(FCurrentX), 0, GetMaxScrollX);
    FCurrentY := ClampInt(Round(FCurrentY), 0, GetMaxScrollY);
    FTargetX := ClampInt(Round(FTargetX), 0, GetMaxScrollX);
    FTargetY := ClampInt(Round(FTargetY), 0, GetMaxScrollY);

    FContent.SetBounds(
      -FScrollPosX,
      -FScrollPosY,
      Max(LViewW, FContentWidth),
      Max(LViewH, FContentHeight)
    );
  finally
    FUpdatingLayout := False;
  end;
end;

procedure TFluiScrollBox.UpdateScrollBounds;
var
  I: Integer;
  LChild: TControl;
  LMaxX, LMaxY: Integer;
  LBottomPad, LRightPad: Integer;
begin
  if (FContent = nil) or (csDestroying in ComponentState) then
    Exit;

  LMaxX := 0;
  LMaxY := 0;

  for I := 0 to FContent.ControlCount - 1 do
  begin
    LChild := FContent.Controls[I];
    if LChild.Visible then
    begin
      if (LChild.Left + LChild.Width) > LMaxX then
        LMaxX := LChild.Left + LChild.Width;
      if (LChild.Top + LChild.Height) > LMaxY then
        LMaxY := LChild.Top + LChild.Height;
    end;
  end;

  LRightPad := Padding.Right;
  LBottomPad := Padding.Bottom;
  if (LRightPad = 0) and (LMaxX > 0) then
    LRightPad := 12;
  if (LBottomPad = 0) and (LMaxY > 0) then
    LBottomPad := 12;

  FContentWidth := LMaxX + LRightPad;
  FContentHeight := LMaxY + LBottomPad;

  LayoutInternalControls;
  if Assigned(FContent) then
    FContent.Invalidate;
  Invalidate;
end;

procedure TFluiScrollBox.ApplyScrollPosition(ANewX, ANewY: Integer;
  AFireEvent: Boolean);
var
  LClampedX, LClampedY: Integer;
  LChanged: Boolean;
begin
  LClampedX := ClampInt(ANewX, 0, GetMaxScrollX);
  LClampedY := ClampInt(ANewY, 0, GetMaxScrollY);
  LChanged := (LClampedX <> FScrollPosX) or (LClampedY <> FScrollPosY);

  FScrollPosX := LClampedX;
  FScrollPosY := LClampedY;

  if Assigned(FContent) then
  begin
    FUpdatingLayout := True;
    try
      FContent.Left := -FScrollPosX;
      FContent.Top := -FScrollPosY;
    finally
      FUpdatingLayout := False;
    end;
    if FShowScrollShadows then
      FContent.Invalidate;
  end;

  if Assigned(FVertBar) and FVertBar.Visible then
    FVertBar.Invalidate;
  if Assigned(FHorzBar) and FHorzBar.Visible then
    FHorzBar.Invalidate;
  if FShowScrollShadows then
    Invalidate;

  if LChanged and AFireEvent and Assigned(FOnScroll) then
    FOnScroll(Self);
end;

procedure TFluiScrollBox.SetScrollTarget(ATargetX, ATargetY: Integer;
  AImmediate: Boolean);
var
  LClampedX, LClampedY: Integer;
begin
  LClampedX := ClampInt(ATargetX, 0, GetMaxScrollX);
  LClampedY := ClampInt(ATargetY, 0, GetMaxScrollY);

  NotifyActivity;
  FTargetX := LClampedX;
  FTargetY := LClampedY;

  if AImmediate or (not FSmoothScroll) or (csDesigning in ComponentState) then
  begin
    FCurrentX := LClampedX;
    FCurrentY := LClampedY;
    ApplyScrollPosition(LClampedX, LClampedY, True);
  end;

  UpdateTimerState;
end;

procedure TFluiScrollBox.ScrollByDelta(ADeltaX, ADeltaY: Integer);
begin
  SetScrollTarget(
    Round(FTargetX) + ADeltaX,
    Round(FTargetY) + ADeltaY,
    False
  );
end;

procedure TFluiScrollBox.ScrollToTop;
begin
  SetScrollTarget(Round(FTargetX), 0, False);
end;

procedure TFluiScrollBox.ScrollToBottom;
begin
  SetScrollTarget(Round(FTargetX), GetMaxScrollY, False);
end;

procedure TFluiScrollBox.ScrollTo(AX, AY: Integer);
begin
  SetScrollTarget(AX, AY, False);
end;

procedure TFluiScrollBox.ScrollToControl(AControl: TControl);
var
  LTargetX, LTargetY: Integer;
  LViewW, LViewH: Integer;
  LPt: TPoint;
begin
  if (AControl = nil) or (FContent = nil) then
    Exit;

  LPt := Point(AControl.Left, AControl.Top);
  if (AControl.Parent <> nil) and (AControl.Parent <> FContent) then
  begin
    LPt := AControl.Parent.ClientToScreen(LPt);
    LPt := FContent.ScreenToClient(LPt);
  end;

  LViewW := GetViewportWidth;
  LViewH := GetViewportHeight;
  LTargetX := Round(FTargetX);
  LTargetY := Round(FTargetY);

  if FScrollBars in [fsbHorizontal, fsbBoth] then
  begin
    if LPt.X < LTargetX then
      LTargetX := Max(0, LPt.X - 12)
    else if (LPt.X + AControl.Width) > (LTargetX + LViewW) then
      LTargetX := (LPt.X + AControl.Width) - LViewW + 12;
  end;

  if FScrollBars in [fsbVertical, fsbBoth] then
  begin
    if LPt.Y < LTargetY then
      LTargetY := Max(0, LPt.Y - 12)
    else if (LPt.Y + AControl.Height) > (LTargetY + LViewH) then
      LTargetY := (LPt.Y + AControl.Height) - LViewH + 12;
  end;

  SetScrollTarget(LTargetX, LTargetY, False);
end;

procedure TFluiScrollBox.DrawScrollShadowsOn(AGraphics: TGPGraphics;
  const ARect: TGPRectF);
var
  LShadowDepth: Single;
  LMaxAlpha: Byte;
  LAlpha: Byte;
  LShadeRGB: TGPColor;
  LZeroRGB: TGPColor;
  LBandRect: TGPRectF;
  LBrush: TGPLinearGradientBrush;
  LMaxX, LMaxY: Integer;
  LBaseR, LBaseG, LBaseB: Byte;
begin
  if (not FShowScrollShadows) or (ARect.Width < 12.0) or (ARect.Height < 12.0) then
    Exit;

  LShadowDepth := 18.0;
  if IsDarkColor(FBackgroundColor) then
  begin
    LBaseR := 0;
    LBaseG := 0;
    LBaseB := 0;
    LMaxAlpha := 105;
  end
  else
  begin
    LBaseR := 15;
    LBaseG := 23;
    LBaseB := 42;
    LMaxAlpha := 38;
  end;

  LMaxX := GetMaxScrollX;
  LMaxY := GetMaxScrollY;

  // Top scroll shadow
  if (FScrollBars in [fsbVertical, fsbBoth]) and (FScrollPosY > 0) then
  begin
    LAlpha := ClampByte(Round(LMaxAlpha * Min(1.0, FScrollPosY / 24.0)));
    LShadeRGB := MakeColor(LAlpha, LBaseR, LBaseG, LBaseB);
    LZeroRGB := MakeColor(0, LBaseR, LBaseG, LBaseB);
    LBandRect := MakeRect(ARect.X, ARect.Y, ARect.Width, LShadowDepth);
    LBrush := TGPLinearGradientBrush.Create(
      MakePoint(LBandRect.X, LBandRect.Y),
      MakePoint(LBandRect.X, LBandRect.Y + LBandRect.Height),
      LShadeRGB, LZeroRGB
    );
    try
      LBrush.SetWrapMode(WrapModeTileFlipXY);
      AGraphics.FillRectangle(LBrush, LBandRect);
    finally
      LBrush.Free;
    end;
  end;

  // Bottom scroll shadow
  if (FScrollBars in [fsbVertical, fsbBoth]) and (FScrollPosY < LMaxY) then
  begin
    LAlpha := ClampByte(Round(LMaxAlpha * Min(1.0, (LMaxY - FScrollPosY) / 24.0)));
    LShadeRGB := MakeColor(LAlpha, LBaseR, LBaseG, LBaseB);
    LZeroRGB := MakeColor(0, LBaseR, LBaseG, LBaseB);
    LBandRect := MakeRect(ARect.X, ARect.Y + ARect.Height - LShadowDepth, ARect.Width, LShadowDepth);
    LBrush := TGPLinearGradientBrush.Create(
      MakePoint(LBandRect.X, LBandRect.Y),
      MakePoint(LBandRect.X, LBandRect.Y + LBandRect.Height),
      LZeroRGB, LShadeRGB
    );
    try
      LBrush.SetWrapMode(WrapModeTileFlipXY);
      AGraphics.FillRectangle(LBrush, LBandRect);
    finally
      LBrush.Free;
    end;
  end;

  // Left scroll shadow
  if (FScrollBars in [fsbHorizontal, fsbBoth]) and (FScrollPosX > 0) then
  begin
    LAlpha := ClampByte(Round(LMaxAlpha * Min(1.0, FScrollPosX / 24.0)));
    LShadeRGB := MakeColor(LAlpha, LBaseR, LBaseG, LBaseB);
    LZeroRGB := MakeColor(0, LBaseR, LBaseG, LBaseB);
    LBandRect := MakeRect(ARect.X, ARect.Y, LShadowDepth, ARect.Height);
    LBrush := TGPLinearGradientBrush.Create(
      MakePoint(LBandRect.X, LBandRect.Y),
      MakePoint(LBandRect.X + LBandRect.Width, LBandRect.Y),
      LShadeRGB, LZeroRGB
    );
    try
      LBrush.SetWrapMode(WrapModeTileFlipXY);
      AGraphics.FillRectangle(LBrush, LBandRect);
    finally
      LBrush.Free;
    end;
  end;

  // Right scroll shadow
  if (FScrollBars in [fsbHorizontal, fsbBoth]) and (FScrollPosX < LMaxX) then
  begin
    LAlpha := ClampByte(Round(LMaxAlpha * Min(1.0, (LMaxX - FScrollPosX) / 24.0)));
    LShadeRGB := MakeColor(LAlpha, LBaseR, LBaseG, LBaseB);
    LZeroRGB := MakeColor(0, LBaseR, LBaseG, LBaseB);
    LBandRect := MakeRect(ARect.X + ARect.Width - LShadowDepth, ARect.Y, LShadowDepth, ARect.Height);
    LBrush := TGPLinearGradientBrush.Create(
      MakePoint(LBandRect.X, LBandRect.Y),
      MakePoint(LBandRect.X + LBandRect.Width, LBandRect.Y),
      LZeroRGB, LShadeRGB
    );
    try
      LBrush.SetWrapMode(WrapModeTileFlipXY);
      AGraphics.FillRectangle(LBrush, LBandRect);
    finally
      LBrush.Free;
    end;
  end;
end;

procedure TFluiScrollBox.Paint;
var
  LGraphics: TGPGraphics;
  LOuterRect, LBorderRect: TGPRectF;
  LRadius: Single;
  LBodyPath, LBorderPath: TGPGraphicsPath;
  LFillBrush: TGPSolidBrush;
  LBorderPen: TGPPen;
  LParentSurf: TColor;
  LHalfBorder: Single;
  LShadowAccentPen: TGPPen;
  LAccentAlpha: Byte;
  LDesignTrackR, LDesignThumbR: TGPRectF;
  LDesignPath: TGPGraphicsPath;
  LDesignInset: Single;
begin
  // 1. Fill full rect with exact parent surface color (ZERO gray corner artifacts!)
  LParentSurf := GetParentSurfaceColor;
  Canvas.Brush.Color := LParentSurf;
  Canvas.FillRect(ClientRect);

  if (Width < 4) or (Height < 4) then
    Exit;

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);

    LOuterRect := MakeRect(0.0, 0.0, Width - 1.0, Height - 1.0);
    LRadius := Min(FRounding, Min(LOuterRect.Width, LOuterRect.Height) * 0.5);

    // 2. Rounded container background fill
    LBodyPath := CreateRoundedRectPath(LOuterRect, LRadius);
    try
      LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FBackgroundColor, 255));
      try
        LGraphics.FillPath(LFillBrush, LBodyPath);
      finally
        LFillBrush.Free;
      end;
    finally
      LBodyPath.Free;
    end;

    // 3. Subtle inner scroll shadow indicators along container edges
    if FShowScrollShadows then
    begin
      if IsDarkColor(FBackgroundColor) then
        LAccentAlpha := 90
      else
        LAccentAlpha := 48;

      if (FScrollBars in [fsbVertical, fsbBoth]) and (FScrollPosY > 0) then
      begin
        LShadowAccentPen := TGPPen.Create(MakeColor(LAccentAlpha, 15, 23, 42), 2.0);
        try
          LGraphics.DrawLine(LShadowAccentPen, LRadius + 2.0, GetInnerBorderInset, Width - LRadius - 2.0, GetInnerBorderInset);
        finally
          LShadowAccentPen.Free;
        end;
      end;

      if (FScrollBars in [fsbVertical, fsbBoth]) and (FScrollPosY < GetMaxScrollY) then
      begin
        LShadowAccentPen := TGPPen.Create(MakeColor(LAccentAlpha, 15, 23, 42), 2.0);
        try
          LGraphics.DrawLine(LShadowAccentPen, LRadius + 2.0, Height - GetInnerBorderInset, Width - LRadius - 2.0, Height - GetInnerBorderInset);
        finally
          LShadowAccentPen.Free;
        end;
      end;
    end;

    // 3b. Bottom-right corner junction in Classic dual-axis mode
    if (FScrollBarStyle = sbsClassic) and FScrollBarTrackVisible and
       Assigned(FVertBar) and FVertBar.Visible and
       Assigned(FHorzBar) and FHorzBar.Visible then
    begin
      LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FScrollBarTrackColor, 255));
      try
        LGraphics.FillRectangle(
          LFillBrush,
          FVertBar.Left,
          FHorzBar.Top,
          FVertBar.Width,
          FHorzBar.Height
        );
      finally
        LFillBrush.Free;
      end;
    end;

    // 3c. Design-Time subtle scrollbar preview directly on TFluiScrollBox canvas
    //     (so FViewport/FVertBar/FHorzBar stay hidden and never block form dragging)
    if (csDesigning in ComponentState) and (FScrollBars <> fsbNone) then
    begin
      LDesignInset := GetInnerBorderInset + FScrollBarPadding;
      if (FScrollBars in [fsbVertical, fsbBoth]) and (Height > LDesignInset * 2 + 24) then
      begin
        LDesignTrackR := MakeRect(
          Width - LDesignInset - FScrollBarWidth,
          LDesignInset + Min(FRounding * 0.35, 6.0),
          FScrollBarWidth,
          Max(16.0, Height - LDesignInset * 2.0 - Min(FRounding * 0.7, 12.0))
        );
        if FScrollBarTrackVisible then
        begin
          LDesignPath := CreateRoundedRectPath(LDesignTrackR, Min(FScrollBarRounding, FScrollBarWidth * 0.5));
          try
            LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FScrollBarTrackColor, 180));
            try
              LGraphics.FillPath(LFillBrush, LDesignPath);
            finally
              LFillBrush.Free;
            end;
          finally
            LDesignPath.Free;
          end;
        end;
        LDesignThumbR := MakeRect(
          LDesignTrackR.X,
          LDesignTrackR.Y + 2.0,
          LDesignTrackR.Width,
          Max(24.0, LDesignTrackR.Height * 0.38)
        );
        LDesignPath := CreateRoundedRectPath(LDesignThumbR, Min(FScrollBarRounding, FScrollBarWidth * 0.5));
        try
          LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FScrollBarThumbColor, 220));
          try
            LGraphics.FillPath(LFillBrush, LDesignPath);
          finally
            LFillBrush.Free;
          end;
        finally
          LDesignPath.Free;
        end;
      end;

      if (FScrollBars in [fsbHorizontal, fsbBoth]) and (Width > LDesignInset * 2 + 24) then
      begin
        LDesignTrackR := MakeRect(
          LDesignInset + Min(FRounding * 0.35, 6.0),
          Height - LDesignInset - FScrollBarWidth,
          Max(16.0, Width - LDesignInset * 2.0 - Min(FRounding * 0.7, 12.0) -
            Ord(FScrollBars = fsbBoth) * (FScrollBarWidth + FScrollBarPadding)),
          FScrollBarWidth
        );
        if FScrollBarTrackVisible then
        begin
          LDesignPath := CreateRoundedRectPath(LDesignTrackR, Min(FScrollBarRounding, FScrollBarWidth * 0.5));
          try
            LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FScrollBarTrackColor, 180));
            try
              LGraphics.FillPath(LFillBrush, LDesignPath);
            finally
              LFillBrush.Free;
            end;
          finally
            LDesignPath.Free;
          end;
        end;
        LDesignThumbR := MakeRect(
          LDesignTrackR.X + 2.0,
          LDesignTrackR.Y,
          Max(24.0, LDesignTrackR.Width * 0.38),
          LDesignTrackR.Height
        );
        LDesignPath := CreateRoundedRectPath(LDesignThumbR, Min(FScrollBarRounding, FScrollBarWidth * 0.5));
        try
          LFillBrush := TGPSolidBrush.Create(ColorToGDIP(FScrollBarThumbColor, 220));
          try
            LGraphics.FillPath(LFillBrush, LDesignPath);
          finally
            LFillBrush.Free;
          end;
        finally
          LDesignPath.Free;
        end;
      end;
    end;

    // 4. Crisp GDI+ anti-aliased rounded border
    if FBorderWidth > 0.05 then
    begin
      LHalfBorder := FBorderWidth * 0.5;
      LBorderRect := MakeRect(
        LHalfBorder,
        LHalfBorder,
        Max(1.0, Width - FBorderWidth),
        Max(1.0, Height - FBorderWidth)
      );
      LBorderPath := CreateRoundedRectPath(LBorderRect, Max(0.0, LRadius - LHalfBorder));
      try
        LBorderPen := TGPPen.Create(ColorToGDIP(FBorderColor, 255), FBorderWidth);
        try
          LGraphics.DrawPath(LBorderPen, LBorderPath);
        finally
          LBorderPen.Free;
        end;
      finally
        LBorderPath.Free;
      end;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiScrollBox.Resize;
begin
  inherited Resize;
  LayoutInternalControls;
  Invalidate;
end;

procedure TFluiScrollBox.HandleHorizontalWheel(AWheelDelta: SmallInt);
var
  LStep: Integer;
begin
  if (not Enabled) or (not (FScrollBars in [fsbHorizontal, fsbBoth])) then
    Exit;
  if GetMaxScrollX <= 0 then
    Exit;

  LStep := Round((AWheelDelta / WHEEL_DELTA) * FScrollStep);
  if LStep <> 0 then
    ScrollByDelta(LStep, 0);
end;

function TFluiScrollBox.DoMouseWheel(Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint): Boolean;
var
  LStep: Integer;
  LUseHorz: Boolean;
begin
  Result := inherited DoMouseWheel(Shift, WheelDelta, MousePos);
  if Result or (not Enabled) or (FScrollBars = fsbNone) then
    Exit;

  LStep := -Round((WheelDelta / WHEEL_DELTA) * FScrollStep);
  if LStep = 0 then
  begin
    if WheelDelta > 0 then
      LStep := -FScrollStep
    else
      LStep := FScrollStep;
  end;

  LUseHorz := (ssShift in Shift) or (GetKeyState(VK_SHIFT) < 0) or
    ((FScrollBars = fsbHorizontal) and (GetMaxScrollX > 0)) or
    ((FScrollBars = fsbBoth) and (GetMaxScrollY <= 0) and (GetMaxScrollX > 0));

  if LUseHorz and (FScrollBars in [fsbHorizontal, fsbBoth]) and (GetMaxScrollX > 0) then
  begin
    ScrollByDelta(LStep, 0);
    Result := True;
  end
  else if (FScrollBars in [fsbVertical, fsbBoth]) and (GetMaxScrollY > 0) then
  begin
    ScrollByDelta(0, LStep);
    Result := True;
  end;
end;

procedure TFluiScrollBox.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if not Enabled then
    Exit;

  case Key of
    VK_UP:
      if (FScrollBars in [fsbVertical, fsbBoth]) and (GetMaxScrollY > 0) then
      begin
        ScrollByDelta(0, -FScrollStep);
        Key := 0;
      end;
    VK_DOWN:
      if (FScrollBars in [fsbVertical, fsbBoth]) and (GetMaxScrollY > 0) then
      begin
        ScrollByDelta(0, FScrollStep);
        Key := 0;
      end;
    VK_LEFT:
      if (FScrollBars in [fsbHorizontal, fsbBoth]) and (GetMaxScrollX > 0) then
      begin
        ScrollByDelta(-FScrollStep, 0);
        Key := 0;
      end;
    VK_RIGHT:
      if (FScrollBars in [fsbHorizontal, fsbBoth]) and (GetMaxScrollX > 0) then
      begin
        ScrollByDelta(FScrollStep, 0);
        Key := 0;
      end;
    VK_PRIOR:
      if (FScrollBars in [fsbVertical, fsbBoth]) and (GetMaxScrollY > 0) then
      begin
        ScrollByDelta(0, -Max(FScrollStep, GetViewportHeight - 24));
        Key := 0;
      end;
    VK_NEXT:
      if (FScrollBars in [fsbVertical, fsbBoth]) and (GetMaxScrollY > 0) then
      begin
        ScrollByDelta(0, Max(FScrollStep, GetViewportHeight - 24));
        Key := 0;
      end;
    VK_HOME:
      if FScrollBars in [fsbVertical, fsbBoth] then
      begin
        ScrollToTop;
        Key := 0;
      end;
    VK_END:
      if FScrollBars in [fsbVertical, fsbBoth] then
      begin
        ScrollToBottom;
        Key := 0;
      end;
  end;
end;

procedure TFluiScrollBox.CMControlChange(var Message: TCMControlChange);
begin
  inherited;
  if FInternalUpdate or (csDestroying in ComponentState) or (csLoading in ComponentState) then
    Exit;

  if Message.Inserting and (Message.Control <> nil) and
     (Message.Control <> FViewport) and
     (Message.Control <> FVertBar) and
     (Message.Control <> FHorzBar) then
  begin
    if (not (csDesigning in ComponentState)) and Assigned(FContent) then
    begin
      FInternalUpdate := True;
      try
        Message.Control.Parent := FContent;
      finally
        FInternalUpdate := False;
      end;
      UpdateScrollBounds;
    end;
  end;
end;

procedure TFluiScrollBox.CMColorChanged(var Message: TMessage);
begin
  inherited;
  if not FSyncingColor then
    SetBackgroundColor(inherited Color);
end;

procedure TFluiScrollBox.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FBoxHovered := True;
  NotifyActivity;
end;

procedure TFluiScrollBox.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FBoxHovered := False;
  UpdateTimerState;
end;

procedure TFluiScrollBox.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiScrollBox.WMMouseHWheel(var Message: TMessage);
begin
  HandleHorizontalWheel(SmallInt(HiWord(Message.WParam)));
  Message.Result := 0;
end;

procedure TFluiScrollBox.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTARROWS;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiScrollBox]);
end;

end.
