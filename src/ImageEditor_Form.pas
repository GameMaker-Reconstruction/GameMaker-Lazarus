unit ImageEditor_Form;

{$mode delphi}{$H+}

interface

uses
  Windows, Classes, SysUtils, Types, Math, Forms, Controls, Graphics, Dialogs, Menus,
  ActnList, ComCtrls, ExtCtrls, StdCtrls, Buttons, LCLIntf, LCLType,
  MOcomponents, BM32_Color, BM32_Bitmap, ImageEditor_Draw, Maker_Images;

type
  TImageEditorForm = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    New1: TMenuItem;
    N9: TMenuItem;
    SaveAs1: TMenuItem;
    N1: TMenuItem;
    CloseSavingChanges1: TMenuItem;
    Edit1: TMenuItem;
    Undo1: TMenuItem;
    N3: TMenuItem;
    ActionList1: TActionList;
    Action_New: TAction;
    Action_Save: TAction;
    Action_Close: TAction;
    Action_Undo: TAction;
    Action_Redo: TAction;
    Redo1: TMenuItem;
    ToolBar: TToolBar;
    ToolButton1: TToolButton;
    ToolButton9: TToolButton;
    NewBtn: TToolButton;
    ToolButton2: TToolButton;
    UndoBtn: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    RightPanel: TPanel;
    StatusBar1: TStatusBar;
    LeftPanel: TPanel;
    PaintBtn: TSpeedButton;
    FillBtn: TSpeedButton;
    RectangleBtn: TSpeedButton;
    LineBtn: TSpeedButton;
    EllipseBtn: TSpeedButton;
    RoundRectBtn: TSpeedButton;
    GetColorBtn: TSpeedButton;
    SprayBtn: TSpeedButton;
    TextBtn: TSpeedButton;
    SRectBtn: TSpeedButton;
    Action_Grid: TAction;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    ColorDialog1: TColorDialog;
    Action_ZoomIn: TAction;
    Action_ZoomOut: TAction;
    Action_ZoomNo: TAction;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    View1: TMenuItem;
    Zoomout1: TMenuItem;
    Nozoom1: TMenuItem;
    Zoomin1: TMenuItem;
    N2: TMenuItem;
    ShowGrid1: TMenuItem;
    ColorGroup: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    LeftColBut: TShape;
    RightColBut: TShape;
    Panel4: TPanel;
    ColorImage2: TImage;
    Panel3: TPanel;
    ColorImage1: TImage;
    TransparencyGroup: TGroupBox;
    AlphaBar: TPanel;
    AlphaShape: TShape;
    FontDialog1: TFontDialog;
    Action_BlackandWhite: TAction;
    Action_Colorize: TAction;
    Image1: TMenuItem;
    BlackandWhite1: TMenuItem;
    Colorize1: TMenuItem;
    ShapeGroup: TGroupBox;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    FillGroup: TGroupBox;
    TolerancePanel: TPanel;
    ToleranceShape: TShape;
    FontGroup: TGroupBox;
    FontBtn: TSpeedButton;
    AntiAliasCheck: TCheckBox;
    LineGroup: TGroupBox;
    AntiAlias2Check: TCheckBox;
    DrawModeGroup: TRadioGroup;
    SizeGroup: TGroupBox;
    Size0Btn: TSpeedButton;
    Size1Btn: TSpeedButton;
    Size2Btn: TSpeedButton;
    Size3Btn: TSpeedButton;
    Size4Btn: TSpeedButton;
    Size5Btn: TSpeedButton;
    Action_Shift: TAction;
    Action_Mirror: TAction;
    Action_Rotate: TAction;
    Action_Scale: TAction;
    ransform1: TMenuItem;
    Shift1: TMenuItem;
    MirrorFlip1: TMenuItem;
    Rotate1: TMenuItem;
    Scale1: TMenuItem;
    N4: TMenuItem;
    Action_Resize: TAction;
    Action_Stretch: TAction;
    Action_Crop: TAction;
    ResizeCanvas1: TMenuItem;
    Stretch1: TMenuItem;
    Crop1: TMenuItem;
    Action_Erase: TAction;
    Action_Gradient: TAction;
    GradientFill1: TMenuItem;
    Action_ColorizePartial: TAction;
    Action_Intensity: TAction;
    Action_Invert: TAction;
    Action_Solid: TAction;
    Action_EraseColor: TAction;
    ColorizePartial1: TMenuItem;
    Intensity1: TMenuItem;
    Invert1: TMenuItem;
    N6: TMenuItem;
    MakeSolid1: TMenuItem;
    EraseaColor1: TMenuItem;
    Action_Smooth: TAction;
    Action_Transparency: TAction;
    Action_Fade: TAction;
    Action_Blur: TAction;
    Action_Outline: TAction;
    Action_Shadow: TAction;
    Action_Glow: TAction;
    SmoothEdges1: TMenuItem;
    ransparency1: TMenuItem;
    Fade1: TMenuItem;
    Blur1: TMenuItem;
    N7: TMenuItem;
    Outline1: TMenuItem;
    Shadow1: TMenuItem;
    Glow1: TMenuItem;
    Action_Next: TAction;
    Action_Previous: TAction;
    N8: TMenuItem;
    PreviousImage1: TMenuItem;
    NextImage1: TMenuItem;
    ToolButton13: TToolButton;
    ToolButton14: TToolButton;
    AlignLeftBtn: TSpeedButton;
    AlignCenterBtn: TSpeedButton;
    AlignRightBtn: TSpeedButton;
    ImagePanel: TPanel;
    TheImage: TImage;
    HScrollBar: TScrollBar;
    VScrollBar: TScrollBar;
    SprayImageList: TImageList;
    HardnessGroup: TGroupBox;
    HardnessPanel: TPanel;
    HardnessShape: TShape;
    Action_Open: TAction;
    ToolButton15: TToolButton;
    Open1: TMenuItem;
    PaintImageList: TImageList;
    Action_SelectAll: TAction;
    Action_Copy: TAction;
    Action_Paste: TAction;
    Copy1: TMenuItem;
    Paste1: TMenuItem;
    N10: TMenuItem;
    SelectAll1: TMenuItem;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    EraseBtn: TSpeedButton;
    Action_TranspBack: TAction;
    N11: TMenuItem;
    SetTransparencyBackground1: TMenuItem;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    PolygonBtn: TSpeedButton;
    Action_Skew: TAction;
    Skew1: TMenuItem;
    AlphaValue: TValueEdit;
    AlphaUpDown: TUpDown;
    HardnessValue: TValueEdit;
    HardnessUpDown: TUpDown;
    ToleranceValue: TValueEdit;
    ToleranceUpDown: TUpDown;
    Action_Buttonize: TAction;
    Buttonize1: TMenuItem;
    SaveDialog1: TSaveDialog;
    Action_Sharpen: TAction;
    Sharpen1: TMenuItem;
    ColorOnlyCheck: TCheckBox;
    Timer1: TTimer;
    Action_Cut: TAction;
    Action_Delete: TAction;
    ToolButton19: TToolButton;
    Cut1: TMenuItem;
    Delete1: TMenuItem;
    SWandBtn: TSpeedButton;
    SSprayBtn: TSpeedButton;
    PreviewBox: TGroupBox;
    PreviewPanel: TPanel;
    PreviewImage: TImage;
    Action_Preview: TAction;
    ShowPreview1: TMenuItem;
    ToolButton20: TToolButton;
    Action_Alpha: TAction;
    AlphafromImage1: TMenuItem;
    Action_PasteFile: TAction;
    PastefromFile1: TMenuItem;
    ToolButton21: TToolButton;
    ColorChangeBtn: TSpeedButton;
    Action_GridOptions: TAction;
    N12: TMenuItem;
    GridOptions1: TMenuItem;
    Clear2: TMenuItem;
    N13: TMenuItem;
    N5: TMenuItem;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure Action_NewExecute(Sender: TObject);
    procedure Action_SaveExecute(Sender: TObject);
    procedure Action_CloseExecute(Sender: TObject);
    procedure Action_GridExecute(Sender: TObject);
    procedure AlphaBarMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure AlphaBarMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure AlphaShapeMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure AlphaShapeMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ColorImage1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ColorImage1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure LeftColButMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure RightColButMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Action_ZoomNoExecute(Sender: TObject);
    procedure Action_ZoomInExecute(Sender: TObject);
    procedure Action_ZoomOutExecute(Sender: TObject);
    procedure Action_ZoomInUpdate(Sender: TObject);
    procedure Action_ZoomOutUpdate(Sender: TObject);
    procedure SizeBtnClick(Sender: TObject);
    procedure FontBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Action_UndoExecute(Sender: TObject);
    procedure Action_UndoUpdate(Sender: TObject);
    procedure Action_RedoExecute(Sender: TObject);
    procedure Action_RedoUpdate(Sender: TObject);
    procedure Action_BlackandWhiteExecute(Sender: TObject);
    procedure Action_ColorizeExecute(Sender: TObject);
    procedure Action_ChangeUpdate(Sender: TObject);
    procedure Action_SaveUpdate(Sender: TObject);
    procedure DrawStartClick(Sender: TObject);
    procedure TheImageMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TheImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure TheImageMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ShapeStyleClick(Sender: TObject);
    procedure AntiAliasCheckClick(Sender: TObject);
    procedure TolerancePanelMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TolerancePanelMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure DrawModeGroupClick(Sender: TObject);
    procedure Action_ShiftExecute(Sender: TObject);
    procedure Action_MirrorExecute(Sender: TObject);
    procedure Action_RotateExecute(Sender: TObject);
    procedure Action_ScaleExecute(Sender: TObject);
    procedure Action_ResizeExecute(Sender: TObject);
    procedure Action_StretchExecute(Sender: TObject);
    procedure Action_CropExecute(Sender: TObject);
    procedure Action_EraseExecute(Sender: TObject);
    procedure Action_GradientExecute(Sender: TObject);
    procedure Action_ColorizePartialExecute(Sender: TObject);
    procedure Action_IntensityExecute(Sender: TObject);
    procedure Action_InvertExecute(Sender: TObject);
    procedure Action_SolidExecute(Sender: TObject);
    procedure Action_EraseColorExecute(Sender: TObject);
    procedure Action_SmoothExecute(Sender: TObject);
    procedure Action_TransparencyExecute(Sender: TObject);
    procedure Action_FadeExecute(Sender: TObject);
    procedure Action_BlurExecute(Sender: TObject);
    procedure Action_OutlineExecute(Sender: TObject);
    procedure Action_ShadowExecute(Sender: TObject);
    procedure Action_GlowExecute(Sender: TObject);
    procedure Action_PreviousExecute(Sender: TObject);
    procedure Action_NextExecute(Sender: TObject);
    procedure ImagePanelResize(Sender: TObject);
    procedure HScrollBarChange(Sender: TObject);
    procedure VScrollBarChange(Sender: TObject);
    procedure HardnessPanelMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HardnessPanelMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Action_OpenExecute(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure AlignBtnClick(Sender: TObject);
    procedure Action_SelectAllExecute(Sender: TObject);
    procedure Action_CopyExecute(Sender: TObject);
    procedure Action_CopyUpdate(Sender: TObject);
    procedure Action_PasteExecute(Sender: TObject);
    procedure Action_PasteUpdate(Sender: TObject);
    procedure Action_TranspBackExecute(Sender: TObject);
    procedure LineStyleClick(Sender: TObject);
    procedure Action_SkewExecute(Sender: TObject);
    procedure AlphaValueChange(Sender: TObject);
    procedure AlphaUpDownClick(Sender: TObject; Button: TUDBtnType);
    procedure HardnessValueChange(Sender: TObject);
    procedure HardnessUpDownClick(Sender: TObject; Button: TUDBtnType);
    procedure ToleranceValueChange(Sender: TObject);
    procedure ToleranceUpDownClick(Sender: TObject; Button: TUDBtnType);
    procedure Action_ButtonizeExecute(Sender: TObject);
    procedure Action_SharpenExecute(Sender: TObject);
    procedure ColorOnlyCheckClick(Sender: TObject);
    procedure Action_CutUpdate(Sender: TObject);
    procedure Action_CutExecute(Sender: TObject);
    procedure Action_DeleteExecute(Sender: TObject);
    procedure Action_DeleteUpdate(Sender: TObject);
    procedure PreviewImageMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure PreviewImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure Action_PreviewExecute(Sender: TObject);
    procedure Action_AlphaExecute(Sender: TObject);
    procedure Action_PasteFileExecute(Sender: TObject);
    procedure Action_GridOptionsExecute(Sender: TObject);
    procedure StatusBar1DrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const Rect: TRect);
    procedure PreviewImageDblClick(Sender: TObject);
    procedure MouseWheelEvent(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
  private
    procedure Color_Init;
    procedure Backup_Init;
    procedure Backup_Clear;
    procedure Backup_Undo;
    procedure Backup_Redo;
    procedure PreviewCreateForm;
    procedure PreviewAdapt;
    procedure PreviewDraw;
    procedure PreviewMouseDown;
    procedure PreviewMouseMove;
    procedure SetTopPosition(ix, iy: Integer);
    procedure Draw_Start(tool: Integer);
    procedure Draw_End;
    procedure Draw_Down(Button: TMouseButton; Shift: TShiftState; x, y: Integer);
    procedure Draw_Move(Shift: TShiftState; x, y: Integer);
    procedure Draw_Up(Button: TMouseButton; Shift: TShiftState; x, y: Integer);
    procedure ChangeImage(kind, p1: Integer; col: TColor32; p2, p3, p4: Integer);
  public
    hscroll: Integer;
    vscroll: Integer;
    movdir: Integer;
    imgname: string;
    curimage: TBitmap32;
    backimage: TBitmap;
    allowresize: Boolean;
    ischanged: Boolean;
    savechanges: Boolean;
    zoom: Integer;
    showgrid: Boolean;
    lcolor: TColor32;
    rcolor: TColor32;
    alpha: Integer;
    colbmp1: TBitmap32;
    colbmp2: TBitmap32;
    drawsize: Integer;
    textalign: Integer;
    drawfont: TFont;
    curtool: Integer;
    curhint: string;
    canundo: Boolean;
    canredo: Boolean;
    curx, cury: Integer;
    shapefill: Boolean;
    shapeoutline: Boolean;
    linestyle: Integer;
    antialias: Boolean;
    tolerance: Integer;
    coloronly: Boolean;
    blendmode: Integer;
    hardness: Integer;
    drawmode: DM_Base;
    previewform: TForm;
    previewimage2: TImage;
    panning: Boolean;
    panstartx, panstarty: Integer;
    panhscroll, panvscroll: Integer;
    vieww, viewh: Integer;
    destructor Destroy; override;
    procedure Backup_Save;
    procedure AdaptImage;
    procedure DrawImage;
    procedure DrawImageRect(const r: TRect);
    procedure UpdateStatus;
  end;

var
  ImageEditorForm: TImageEditorForm;

function Image_Edit(var bm: TBitmap32; const name: string; allowresize: Boolean;
  resetzoom: Boolean; hasprev, hasnext: Boolean; var dir: Integer): Boolean;

implementation

uses
  BM32_Effect, BM32_Misc,
  Editor_GridForm, Editor_TransparencyForm, Editor_ResizeForm, Editor_ChangeForm,
  ImageEditor_Select,
  Support_Cursors, Support_File, Support_PictureDialog, Support_ValuesDialog,
  Maker_Preferences, Maker_Registration;

{$R *.lfm}

const
  ZOOM_COUNT = 35;
  ZOOM_LEVELS: array[0..ZOOM_COUNT - 1] of Integer = (
    1, 2, 3, 4, 5, 6, 8, 10, 12, 15, 20, 25, 30, 40, 50, 60, 80,
    100, 200, 300, 400, 500, 600, 800, 1000, 1200, 1600, 2000,
    2500, 3000, 4000, 5000, 6000, 8000, 10000
  );
  PRO_ONLY_MSG = 'This feature is only available in the Standard Edition.';

var
  backups: array[0..15] of TBitmap32;
  backuppos: Integer = 0;
  backupmax: Integer = -1;
  mousebtn: Integer = -1;
  temppick: Boolean = False;
  scrollEnabled: Boolean = True;
  formMouseOffX: Integer = -176;
  formMouseOffY: Integer = -40;
  prevDragStartX: Integer = 0;
  prevDragStartY: Integer = 0;
  prevImgStartX: Integer = 0;
  prevImgStartY: Integer = 0;

function OpenBitmap32FromDialog(bm: TBitmap32; var dir: string): Boolean;
var
  fn: string;
  makeOpaque, removeBack, smoothEdges: Boolean;
begin
  Result := False;
  if bm = nil then
    Exit;
  fn := '';
  if OpenPictureDialogFile(pdImage, fn, dir, makeOpaque, removeBack, smoothEdges) then
  begin
    if bm.LoadFromImageFile(fn) then
    begin
      if makeOpaque then
        BM32_RemoveTransparency(bm);
      if removeBack then
        BM32_RemoveBackground(bm, 0);
      if smoothEdges then
        BM32_SmoothEdges(bm);
      Result := True;
    end;
  end;
end;

function EditImageExternal(var bm: TBitmap32; allowresize: Boolean): Boolean;
var
  oldw, oldh: Integer;
  fn: string;
begin
  oldw := bm.Width;
  oldh := bm.Height;
  fn := File_TempFile('.png');
  bm.SaveToImageFile(fn);
  if Application.MainForm <> nil then
    Application.MainForm.Hide;
  try
    Result := File_Execute(pref_imageeditor, '"' + fn + '"', ExtractFilePath(pref_imageeditor), True);
  finally
    if Application.MainForm <> nil then
      Application.MainForm.Show;
  end;
  if FileExists(fn) then
  begin
    bm.LoadFromImageFile(fn);
    if (not allowresize) and ((bm.Width <> oldw) or (bm.Height <> oldh)) then
      bm.Resize(oldw, oldh);
    DeleteFile(fn);
  end
  else
  begin
    ShowMessage('Failed to load the edited image.');
    Result := False;
  end;
end;

function Image_Edit(var bm: TBitmap32; const name: string; allowresize: Boolean;
  resetzoom: Boolean; hasprev, hasnext: Boolean; var dir: Integer): Boolean;
begin
  dir := 0;
  if bm = nil then
  begin
    Result := False;
    Exit;
  end;

  if (not pref_imageeditorinternal) and (pref_imageeditor <> '') and FileExists(pref_imageeditor) then
  begin
    Result := EditImageExternal(bm, allowresize);
    Exit;
  end;

  if ImageEditorForm = nil then
    ImageEditorForm := TImageEditorForm.Create(Application);

  ImageEditorForm.Caption := 'Image Editor: ' + name;
  ImageEditorForm.imgname := name;
  ImageEditorForm.allowresize := allowresize;

  with ImageEditorForm do
  begin
    FreeAndNil(curimage);
    curimage := TBitmap32.Create(bm);
    FreeAndNil(backimage);
    ischanged := False;
    savechanges := False;
    if resetzoom then
      zoom := 100;
    Backup_Clear;
    curx := 0;
    cury := 0;

    Action_Open.Visible := allowresize;
    Action_Resize.Visible := allowresize;
    Action_Stretch.Visible := allowresize;
    Action_Crop.Visible := allowresize;

    Action_Previous.Enabled := hasprev;
    Action_Next.Enabled := hasnext;
    Action_Previous.Visible := hasprev or hasnext;
    Action_Next.Visible := hasprev or hasnext;

    AdaptImage;
    DrawImage;
    UpdateStatus;

    movdir := 0;
    ShowModal;
    Backup_Clear;
    dir := movdir;
    Result := savechanges;
    if Result then
      bm.Assign(curimage);
    FreeAndNil(curimage);
  end;
end;

{ TImageEditorForm }

destructor TImageEditorForm.Destroy;
begin
  FreeAndNil(drawmode);
  Backup_Clear;
  FreeAndNil(curimage);
  FreeAndNil(backimage);
  FreeAndNil(drawfont);
  FreeAndNil(colbmp1);
  FreeAndNil(colbmp2);
  FreeAndNil(previewform);
  inherited Destroy;
end;

procedure TImageEditorForm.FormCreate(Sender: TObject);
begin
  previewform := nil;
  previewimage2 := nil;
  curimage := TBitmap32.Create;
  backimage := nil;
  lcolor := c32Black;
  rcolor := c32White;
  alpha := 255;
  drawsize := 0;
  drawfont := TFont.Create;
  textalign := 0;
  zoom := 100;
  showgrid := False;
  shapefill := True;
  shapeoutline := True;
  linestyle := 0;
  antialias := False;
  blendmode := bmBlend;
  LineGroup.Top := ShapeGroup.Top;
  Color_Init;
  Backup_Init;
  LeftColBut.Cursor := crPick;
  RightColBut.Cursor := crPick;
  ColorImage1.Cursor := crPick;
  ColorImage2.Cursor := crPick;
  tolerance := 0;
  coloronly := False;
  ToleranceShape.Width := 0;
  hardness := 128;
  HardnessShape.Width := HardnessPanel.Width div 2;
  FillGroup.Top := ShapeGroup.Top;
  FillGroup.Left := ShapeGroup.Left;
  LineGroup.Top := ShapeGroup.Top;
  LineGroup.Left := ShapeGroup.Left;
  FontGroup.Top := ShapeGroup.Top;
  FontGroup.Left := ShapeGroup.Left;
  HardnessGroup.Top := ShapeGroup.Top;
  HardnessGroup.Left := ShapeGroup.Left;
  drawmode := nil;
  Draw_Start(1);
end;

procedure TImageEditorForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var
  res: Integer;
begin
  Draw_End;
  if ischanged and (not savechanges) then
  begin
    res := MessageDlg('Do you want to save the changes to the image?',
      mtWarning, [mbYes, mbNo, mbCancel], 0);
    if res = mrCancel then
    begin
      CloseAction := caNone;
      Exit;
    end;
    if res = mrYes then
      savechanges := True;
  end;
  if previewform <> nil then
    previewform.Hide;
end;

procedure TImageEditorForm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
  begin
    Draw_End;
    Key := #0;
  end
  else
  begin
    case Key of
      'd', 'D': DrawStartClick(PaintBtn);
      'a', 'A': DrawStartClick(SprayBtn);
      'e', 'E': DrawStartClick(EraseBtn);
      'c', 'C': DrawStartClick(GetColorBtn);
      's', 'S': DrawStartClick(SRectBtn);
      'w', 'W': DrawStartClick(SWandBtn);
      'y', 'Y': DrawStartClick(SSprayBtn);
      'l', 'L': DrawStartClick(LineBtn);
      'r', 'R': DrawStartClick(RectangleBtn);
      'i', 'I': DrawStartClick(EllipseBtn);
      'o', 'O': DrawStartClick(RoundRectBtn);
      'p', 'P': DrawStartClick(PolygonBtn);
      't', 'T': DrawStartClick(TextBtn);
      'f', 'F': DrawStartClick(FillBtn);
      'h', 'H': DrawStartClick(ColorChangeBtn);
    end;
    if (not ((Key >= '0') and (Key <= '9'))) and (Key <> #8) then
      Key := #0;
  end;
end;

procedure TImageEditorForm.Color_Init;
var
  bmp: TBitmap;
begin
  LeftColBut.Brush.Color := Color32ToColor(lcolor);
  RightColBut.Brush.Color := Color32ToColor(rcolor);

  FreeAndNil(colbmp1);
  colbmp1 := BM32_CreateColorPicker2(ColorImage1.Width, ColorImage1.Height);
  bmp := colbmp1.CreateBitmap;
  try
    ColorImage1.Picture.Assign(bmp);
  finally
    bmp.Free;
  end;

  FreeAndNil(colbmp2);
  colbmp2 := BM32_CreateColorPicker1(ColorImage2.Width, ColorImage2.Height);
  bmp := colbmp2.CreateBitmap;
  try
    ColorImage2.Picture.Assign(bmp);
  finally
    bmp.Free;
  end;
end;

procedure TImageEditorForm.Backup_Init;
var
  i: Integer;
begin
  for i := 0 to 15 do
    backups[i] := nil;
  backuppos := 0;
  backupmax := -1;
  canundo := False;
  canredo := False;
end;

procedure TImageEditorForm.Backup_Clear;
var
  i: Integer;
begin
  for i := 0 to 15 do
    FreeAndNil(backups[i]);
  backuppos := 0;
  backupmax := -1;
  canundo := False;
  canredo := False;
end;

procedure TImageEditorForm.Backup_Save;
var
  i: Integer;
  lastBm: TBitmap32;
begin
  if backuppos > 0 then
  begin
    for i := 0 to backuppos - 1 do
      FreeAndNil(backups[i]);
    for i := backuppos to 15 do
      backups[i - backuppos] := backups[i];
    for i := 16 - backuppos to 15 do
      backups[i] := nil;
    backupmax := backupmax - backuppos;
    backuppos := 0;
  end;

  lastBm := backups[15];
  for i := 14 downto 0 do
    backups[i + 1] := backups[i];
  backups[0] := lastBm;
  if backups[0] = nil then
    backups[0] := TBitmap32.Create;
  backups[0].Assign(curimage);
  if backupmax < 15 then
    Inc(backupmax);
  canundo := True;
  canredo := False;
end;

procedure TImageEditorForm.Backup_Undo;
begin
  if canundo then
  begin
    if not canredo then
    begin
      Backup_Save;
      Inc(backuppos);
    end;
    curimage.Assign(backups[backuppos]);
    Inc(backuppos);
    canundo := (backuppos <= backupmax);
    canredo := True;
  end;
end;

procedure TImageEditorForm.Backup_Redo;
begin
  if canredo then
  begin
    curimage.Assign(backups[backuppos - 2]);
    Dec(backuppos);
    canundo := True;
    canredo := (backuppos > 1);
  end;
end;

procedure TImageEditorForm.PreviewCreateForm;
var
  sb: TScrollBox;
  w, h: Integer;
begin
  if previewform <> nil then
  begin
    previewform.Show;
    Exit;
  end;

  previewform := TForm.Create(Self);
  w := Max(200, curimage.Width + 16);
  h := Max(200, curimage.Height + 16);
  previewform.ClientWidth := w;
  previewform.ClientHeight := h;
  previewform.Caption := 'Image Preview';

  sb := TScrollBox.Create(previewform);
  sb.Parent := previewform;
  sb.Align := alClient;

  previewimage2 := TImage.Create(previewform);
  previewimage2.Parent := sb;
  previewimage2.AutoSize := True;

  previewform.Show;
  PreviewDraw;
end;

procedure TImageEditorForm.PreviewAdapt;
begin
  if DrawModeGroup.Visible then
    PreviewBox.Top := DrawModeGroup.Top + DrawModeGroup.Height + 6
  else
    PreviewBox.Top := TransparencyGroup.Top + TransparencyGroup.Height + 6;

  if PreviewImage.Left + PreviewImage.Width < PreviewPanel.Width then
    PreviewImage.Left := PreviewPanel.Width - PreviewImage.Width;
  if PreviewImage.Left > 0 then
    PreviewImage.Left := 0;

  if PreviewImage.Top + PreviewImage.Height < PreviewPanel.Height then
    PreviewImage.Top := PreviewPanel.Height - PreviewImage.Height;
  if PreviewImage.Top > 0 then
    PreviewImage.Top := 0;
end;

procedure TImageEditorForm.PreviewDraw;
var
  bmp: TBitmap;
begin
  if (not PreviewBox.Visible) or (curimage = nil) then
    Exit;
  bmp := CreateTransparencyBitmap(curimage.Width, curimage.Height);
  try
    curimage.Paint(bmp, 0, 0, True);
    if (PreviewImage.Picture.Bitmap.PixelFormat <> pf24bit) or
       (PreviewImage.Picture.Bitmap.Width <> bmp.Width) or
       (PreviewImage.Picture.Bitmap.Height <> bmp.Height) then
    begin
      PreviewImage.Picture.Bitmap.PixelFormat := pf24bit;
      PreviewImage.Picture.Bitmap.SetSize(bmp.Width, bmp.Height);
    end;
    PreviewImage.Picture.Bitmap.Canvas.Changing;
    Windows.BitBlt(PreviewImage.Picture.Bitmap.Canvas.Handle, 0, 0, bmp.Width, bmp.Height,
      bmp.Canvas.Handle, 0, 0, SRCCOPY);
    PreviewImage.Picture.Bitmap.Canvas.Changed;
    if (previewform <> nil) and (previewimage2 <> nil) then
    begin
      if (previewimage2.Picture.Bitmap.PixelFormat <> pf24bit) or
         (previewimage2.Picture.Bitmap.Width <> bmp.Width) or
         (previewimage2.Picture.Bitmap.Height <> bmp.Height) then
      begin
        previewimage2.Picture.Bitmap.PixelFormat := pf24bit;
        previewimage2.Picture.Bitmap.SetSize(bmp.Width, bmp.Height);
      end;
      previewimage2.Picture.Bitmap.Canvas.Changing;
      Windows.BitBlt(previewimage2.Picture.Bitmap.Canvas.Handle, 0, 0, bmp.Width, bmp.Height,
        bmp.Canvas.Handle, 0, 0, SRCCOPY);
      previewimage2.Picture.Bitmap.Canvas.Changed;
      previewimage2.Refresh;
    end;
  finally
    bmp.Free;
  end;
  PreviewAdapt;
  PreviewImage.Refresh;
end;

procedure TImageEditorForm.PreviewMouseDown;
var
  pt: TPoint;
begin
  pt := Mouse.CursorPos;
  prevDragStartX := pt.x;
  prevDragStartY := pt.y;
  prevImgStartX := PreviewImage.Left;
  prevImgStartY := PreviewImage.Top;
end;

procedure TImageEditorForm.PreviewMouseMove;
var
  pt: TPoint;
begin
  pt := Mouse.CursorPos;
  PreviewImage.Left := prevImgStartX + pt.x - prevDragStartX;
  PreviewImage.Top := prevImgStartY + pt.y - prevDragStartY;
  PreviewAdapt;
end;

procedure TImageEditorForm.AdaptImage;
var
  sw, sh, availW, availH: Integer;
begin
  if curimage = nil then
    Exit;

  sw := Round((1.0 * zoom * curimage.Width) / 100.0);
  sh := Round((1.0 * zoom * curimage.Height) / 100.0);
  availW := ImagePanel.Width - 4;
  availH := ImagePanel.Height - 4;

  HScrollBar.Visible := (sw > availW);
  VScrollBar.Visible := (sh > availH);
  if VScrollBar.Visible then
    availW := availW - VScrollBar.Width - 2;
  if HScrollBar.Visible then
    availH := availH - HScrollBar.Height - 2;
  HScrollBar.Visible := (sw > availW);
  VScrollBar.Visible := (sh > availH);

  if sw < availW then availW := sw;
  if sh < availH then availH := sh;
  if availW < 0 then availW := 0;
  if availH < 0 then availH := 0;

  TheImage.Width := availW;
  TheImage.Height := availH;
  TheImage.Picture.Bitmap.PixelFormat := pf24bit;
  TheImage.Picture.Bitmap.SetSize(availW, availH);

  FreeAndNil(backimage);
  backimage := CreateTransparencyBitmap(TheImage.Width, TheImage.Height);

  scrollEnabled := False;
  try
    hscroll := 0;
    if sw < availW + HScrollBar.Position then
      HScrollBar.Position := Max(0, sw - availW);
    HScrollBar.PageSize := 0;
    HScrollBar.Max := Max(0, sw);
    HScrollBar.PageSize := Max(0, availW);
    HScrollBar.SmallChange := Min(16, Max(1, availW));
    HScrollBar.LargeChange := Max(1, availW);
    hscroll := HScrollBar.Position;

    vscroll := 0;
    if sh < availH + VScrollBar.Position then
      VScrollBar.Position := Max(0, sh - availH);
    VScrollBar.PageSize := 0;
    VScrollBar.Max := Max(0, sh);
    VScrollBar.PageSize := Max(0, availH);
    VScrollBar.SmallChange := Min(16, Max(1, availH));
    VScrollBar.LargeChange := Max(1, availH);
    vscroll := VScrollBar.Position;
  finally
    scrollEnabled := True;
  end;

  vieww := availW;
  viewh := availH;
end;

procedure TImageEditorForm.SetTopPosition(ix, iy: Integer);
var
  px, py, sw, sh, maxX, maxY: Integer;
begin
  if curimage = nil then
    Exit;
  px := zoom * ix div 100;
  py := zoom * iy div 100;
  sw := Round((1.0 * zoom * curimage.Width) / 100.0);
  sh := Round((1.0 * zoom * curimage.Height) / 100.0);
  maxX := Max(0, sw - TheImage.Width);
  maxY := Max(0, sh - TheImage.Height);

  scrollEnabled := False;
  try
    if px > maxX then px := maxX;
    if px < 0 then px := 0;
    hscroll := px;
    HScrollBar.Position := px;

    if py > maxY then py := maxY;
    if py < 0 then py := 0;
    vscroll := py;
    VScrollBar.Position := py;
  finally
    scrollEnabled := True;
  end;
end;

procedure TImageEditorForm.DrawImage;
begin
  if curimage = nil then
    Exit;
  DrawImageRect(Bounds(0, 0, curimage.Width, curimage.Height));
end;

procedure TImageEditorForm.DrawImageRect(const r: TRect);
var
  rx, ry, rw, rh: Integer;
  visX, visY, visW, visH: Integer;
  destX, destY, destW, destH: Integer;
  tmp: TBitmap;
  cnv: TCanvas;
  i, linePos: Integer;
begin
  if (curimage = nil) or (backimage = nil) then
    Exit;
  PreviewDraw;

  rx := r.Left;
  ry := r.Top;
  rw := r.Right - r.Left;
  rh := r.Bottom - r.Top;
  if (rw <= 0) or (rh <= 0) then
    Exit;

  visX := Floor(100.0 * hscroll / zoom);
  visY := Floor(100.0 * vscroll / zoom);
  visW := Ceil(100.0 * TheImage.Width / zoom) + 1;
  visH := Ceil(100.0 * TheImage.Height / zoom) + 1;

  if rx < visX then
  begin
    rw := r.Right - visX;
    rx := visX;
  end;
  if rx + rw > visX + visW then
    rw := visX + visW - rx;
  if rw <= 0 then
    Exit;

  if ry < visY then
  begin
    rh := r.Bottom - visY;
    ry := visY;
  end;
  if ry + rh > visY + visH then
    rh := visY + visH - ry;
  if rh <= 0 then
    Exit;

  destX := zoom * rx div 100 - hscroll;
  destY := zoom * ry div 100 - vscroll;
  destW := Ceil((1.0 * zoom * rw) / 100.0);
  destH := Ceil((1.0 * zoom * rh) / 100.0);
  if (destW <= 0) or (destH <= 0) then
    Exit;

  tmp := TBitmap.Create;
  try
    tmp.PixelFormat := pf32bit;
    tmp.SetSize(destW, destH);
    tmp.Canvas.Changing;
    Windows.BitBlt(tmp.Canvas.Handle, 0, 0, destW, destH,
      backimage.Canvas.Handle, destX, destY, SRCCOPY);
    tmp.Canvas.Changed;
    curimage.StretchPaintPart(tmp, 0, 0, destW, destH, rx, ry, rw, rh, True);

    if (TheImage.Picture.Bitmap.PixelFormat <> pf24bit) or
       (TheImage.Picture.Bitmap.Width <> TheImage.Width) or
       (TheImage.Picture.Bitmap.Height <> TheImage.Height) then
    begin
      TheImage.Picture.Bitmap.PixelFormat := pf24bit;
      TheImage.Picture.Bitmap.SetSize(TheImage.Width, TheImage.Height);
    end;
    cnv := TheImage.Picture.Bitmap.Canvas;
    cnv.Changing;
    Windows.BitBlt(cnv.Handle, destX, destY, destW, destH,
      tmp.Canvas.Handle, 0, 0, SRCCOPY);
    cnv.Changed;
  finally
    tmp.Free;
  end;

  if showgrid and (zoom * grid_hsize >= 400) and (zoom * grid_vsize >= 400) then
  begin
    cnv := TheImage.Picture.Bitmap.Canvas;
    cnv.Pen.Color := grid_color;
    if grid_exor then
      cnv.Pen.Mode := pmXor
    else
      cnv.Pen.Mode := pmCopy;

    for i := rx to rx + rw - 1 do
      if (i mod grid_hsize) = 0 then
      begin
        linePos := i * zoom div 100 - hscroll;
        cnv.MoveTo(linePos, destY);
        cnv.LineTo(linePos, destY + destH);
      end;

    for i := ry to ry + rh - 1 do
      if (i mod grid_vsize) = 0 then
      begin
        linePos := i * zoom div 100 - vscroll;
        cnv.MoveTo(destX, linePos);
        cnv.LineTo(destX + destW, linePos);
      end;
    cnv.Pen.Mode := pmCopy;
  end;
  TheImage.Invalidate;
end;

procedure TImageEditorForm.UpdateStatus;
var
  memBytes: Int64;
  mbTenths: Integer;
begin
  if (StatusBar1 = nil) or (StatusBar1.Panels.Count < 5) or (curimage = nil) then
    Exit;
  StatusBar1.Panels[0].Text := ' ' + curhint;
  StatusBar1.Panels[1].Text := ' (' + IntToStr(curx) + ',' + IntToStr(cury) + ')';
  StatusBar1.Panels[2].Text := ' Zoom: ' + IntToStr(zoom) + '%';
  StatusBar1.Panels[3].Text := ' Size: ' + IntToStr(curimage.Width) + ' x ' + IntToStr(curimage.Height);
  memBytes := 4 * Int64(curimage.Width) * Int64(curimage.Height);
  if memBytes < 1000000 then
    StatusBar1.Panels[4].Text := ' Memory: ' + IntToStr(Round(memBytes / 1000.0)) + ' KB'
  else
  begin
    mbTenths := Round(memBytes / 100000.0);
    StatusBar1.Panels[4].Text := ' Memory: ' + IntToStr(mbTenths div 10) + '.' +
      IntToStr(mbTenths mod 10) + ' MB';
  end;
  StatusBar1.Refresh;
end;

procedure TImageEditorForm.StatusBar1DrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
begin
  StatusBar.Canvas.FillRect(Rect);
  StatusBar.Canvas.Brush.Style := bsClear;
  StatusBar.Canvas.Font.Style := [];
  StatusBar.Canvas.TextOut(Rect.Left + 2, Rect.Top + 1, Panel.Text);
  StatusBar.Canvas.Brush.Style := bsSolid;
end;

procedure TImageEditorForm.Draw_Start(tool: Integer);
begin
  ShapeGroup.Visible := False;
  FillGroup.Visible := False;
  LineGroup.Visible := False;
  FontGroup.Visible := False;
  HardnessGroup.Visible := False;
  DrawModeGroup.Visible := False;

  FreeAndNil(drawmode);
  curtool := tool;
  case tool of
    1:  drawmode := DM_Paint.Create;
    2:  drawmode := DM_GetColor.Create;
    3:  drawmode := DM_Fill.Create;
    4:  drawmode := DM_Line.Create;
    5:  drawmode := DM_Rectangle.Create;
    6:  drawmode := DM_Ellipse.Create;
    7:  drawmode := DM_RoundRect.Create;
    8:  drawmode := DM_Spray.Create;
    9:  drawmode := DM_Text.Create;
    11: drawmode := DM_Erase.Create;
    12: drawmode := DM_Polygon.Create;
    15, 16, 17: drawmode := DM_Select.Create;
    18: drawmode := DM_ChangeColor.Create;
  end;

  if drawmode <> nil then
    drawmode.Draw_Start;

  if (curtool = 15) and (drawmode is DM_Select) then
    DM_Select(drawmode).SetKind(1);
  if (curtool = 16) and (drawmode is DM_Select) then
    DM_Select(drawmode).SetKind(2);
  if (curtool = 17) and (drawmode is DM_Select) then
    DM_Select(drawmode).SetKind(3);

  UpdateStatus;
  PreviewAdapt;
end;

procedure TImageEditorForm.Draw_End;
begin
  temppick := False;
  if drawmode <> nil then
    drawmode.Draw_End;
  UpdateStatus;
end;

procedure TImageEditorForm.Draw_Down(Button: TMouseButton; Shift: TShiftState; x, y: Integer);
begin
  curx := x;
  cury := y;
  if (ssCtrl in Shift) and (curtool in [1, 3, 4, 8, 18]) then
  begin
    if not temppick then
    begin
      FreeAndNil(drawmode);
      drawmode := DM_GetColor.Create;
      drawmode.Draw_Start;
    end;
    temppick := True;
  end;
  if mousebtn = -1 then
  begin
    if Button = mbLeft then
      mousebtn := 0
    else if Button = mbRight then
      mousebtn := 1;
    if (drawmode <> nil) and (mousebtn <> -1) then
      drawmode.Draw_Down(mousebtn, Shift, x, y);
  end;
  UpdateStatus;
end;

procedure TImageEditorForm.Draw_Move(Shift: TShiftState; x, y: Integer);
begin
  curx := x;
  cury := y;
  if (mousebtn = 0) and (not (ssLeft in Shift)) then
    Draw_Up(mbLeft, Shift, x, y);
  if (mousebtn = 1) and (not (ssRight in Shift)) then
    Draw_Up(mbRight, Shift, x, y);

  if mousebtn = -1 then
  begin
    if (ssCtrl in Shift) and (curtool in [1, 3, 4, 8, 18]) then
    begin
      if not temppick then
      begin
        FreeAndNil(drawmode);
        drawmode := DM_GetColor.Create;
        drawmode.Draw_Start;
      end;
      temppick := True;
    end;
    if (not (ssCtrl in Shift)) and temppick then
    begin
      Draw_Start(curtool);
      temppick := False;
    end;
  end;

  if drawmode <> nil then
    drawmode.Draw_Move(mousebtn, Shift, x, y);
  UpdateStatus;
end;

procedure TImageEditorForm.Draw_Up(Button: TMouseButton; Shift: TShiftState; x, y: Integer);
begin
  curx := x;
  cury := y;
  if ((mousebtn = 0) and (Button = mbLeft)) or ((mousebtn = 1) and (Button = mbRight)) then
  begin
    if drawmode <> nil then
      drawmode.Draw_Up(mousebtn, Shift, x, y);
    mousebtn := -1;
  end;
  UpdateStatus;
end;

procedure TImageEditorForm.ChangeImage(kind, p1: Integer; col: TColor32; p2, p3, p4: Integer);
begin
  Screen.Cursor := crHourGlass;
  try
    Draw_End;
    Backup_Save;
    case kind of
      1: BM32_Shift(curimage, p1, p4, c32Transparent, p3 > 0, p2 > 0);
      2:
        begin
          if p1 > 0 then BM32_Mirror(curimage);
          if p4 > 0 then BM32_Flip(curimage);
        end;
      3: BM32_Rotate(curimage, p1, False, False, 3, c32Transparent);
      4: BM32_Scale(curimage, p1 / 100.0, p4 / 100.0, 3, 5, False, c32Transparent);
      5:
        begin
          curimage.Resize(p1, p4, p3, c32Transparent);
          AdaptImage;
        end;
      6:
        begin
          curimage.Stretch(p1, p4, p3);
          AdaptImage;
        end;
      7:
        begin
          curimage.Crop(p1);
          AdaptImage;
        end;
      8: BM32_Skew(curimage, p1 / 100.0, p4 / 100.0, 3, c32Transparent);
      10: curimage.Fill(col, bmReplace);
      12: BM32_BlackAndWhite(curimage);
      13:
        if p4 > 0 then
          BM32_ShiftHue(curimage, Byte(p1))
        else
          BM32_Colorize(curimage, Byte(p1));
      14:
        if p2 > 0 then
          BM32_ShiftHuePartial(curimage, p4 - p3, p4 + p3, Byte(p1))
        else
          BM32_ColorizePartial(curimage, p4 - p3, p4 + p3, Byte(p1));
      15:
        begin
          BM32_ChangeValue(curimage, p1);
          BM32_ChangeSaturation(curimage, p4);
        end;
      16: BM32_Invert(curimage);
      17: BM32_RemoveTransparency(curimage);
      18: BM32_EraseColor(curimage, col, p1);
      19: BM32_SmoothEdges(curimage);
      20: BM32_Opacity(curimage, p1, p4 > 0);
      21: BM32_Fade(curimage, col, p1);
      22: BM32_Blur(curimage, p1, False, p4 > 0, p3 > 0);
      23: BM32_Outline(curimage, col, 0, p2, p1 > 0, p4 > 0, p3 > 0);
      24: BM32_Shadow(curimage, col, p1, p4, p3 > 0);
      25: BM32_Glow(curimage, col, p1, p4 > 0);
      26: BM32_Buttonize(curimage, col, p1, p4 > 0);
      27: BM32_Sharpen(curimage, p1, p4 > 0, p3 > 0);
    else
      ShowMessage('Unknown image operation.');
    end;
    DrawImage;
    ischanged := True;
  finally
    Screen.Cursor := crDefault;
  end;
end;

{ Mouse & Control Event Handlers }

procedure TImageEditorForm.ImagePanelResize(Sender: TObject);
begin
  AdaptImage;
  DrawImage;
end;

procedure TImageEditorForm.HScrollBarChange(Sender: TObject);
begin
  if HScrollBar.Position + HScrollBar.PageSize > HScrollBar.Max then
    HScrollBar.Position := Max(0, HScrollBar.Max - HScrollBar.PageSize);
  if HScrollBar.Position < 0 then
    HScrollBar.Position := 0;
  hscroll := HScrollBar.Position;
  if scrollEnabled then
  begin
    DrawImage;
    TheImage.Refresh;
  end;
end;

procedure TImageEditorForm.VScrollBarChange(Sender: TObject);
begin
  if VScrollBar.Position + VScrollBar.PageSize > VScrollBar.Max then
    VScrollBar.Position := Max(0, VScrollBar.Max - VScrollBar.PageSize);
  if VScrollBar.Position < 0 then
    VScrollBar.Position := 0;
  vscroll := VScrollBar.Position;
  if scrollEnabled then
  begin
    DrawImage;
    TheImage.Refresh;
  end;
end;

procedure TImageEditorForm.TheImageMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ix, iy: Integer;
begin
  if ImagePanel.CanFocus then
    ImagePanel.SetFocus;

  if Button = mbMiddle then
  begin
    panstartx := X;
    panstarty := Y;
    panhscroll := hscroll;
    panvscroll := vscroll;
    panning := True;
    SetCapture(Handle);
  end
  else
  begin
    ix := 100 * (hscroll + X) div zoom;
    if grid_snap then
      ix := grid_hsize * Round(ix / grid_hsize);
    iy := 100 * (vscroll + Y) div zoom;
    if grid_snap then
      iy := grid_vsize * Round(iy / grid_vsize);
    Draw_Down(Button, Shift, ix, iy);
  end;
end;

procedure TImageEditorForm.TheImageMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  ix, iy, maxH, maxV: Integer;
begin
  if panning then
  begin
    hscroll := panhscroll + panstartx - X;
    vscroll := panvscroll + panstarty - Y;
    if hscroll < 0 then hscroll := 0;
    if vscroll < 0 then vscroll := 0;
    maxH := HScrollBar.Max - vieww;
    if hscroll > maxH then hscroll := maxH;
    maxV := VScrollBar.Max - viewh;
    if vscroll > maxV then vscroll := maxV;
    if not HScrollBar.Visible then hscroll := 0;
    if not VScrollBar.Visible then vscroll := 0;
    HScrollBar.Position := hscroll;
    VScrollBar.Position := vscroll;
  end;

  ix := 100 * (hscroll + X) div zoom;
  if grid_snap then
    ix := grid_hsize * Floor(ix / grid_hsize);
  iy := 100 * (vscroll + Y) div zoom;
  if grid_snap then
    iy := grid_vsize * Floor(iy / grid_vsize);
  Draw_Move(Shift, ix, iy);
end;

procedure TImageEditorForm.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if panning then
    TheImageMouseMove(Sender, Shift, X + formMouseOffX, Y + formMouseOffY);
end;

procedure TImageEditorForm.TheImageMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ix, iy: Integer;
begin
  panning := False;
  ReleaseCapture;
  ix := 100 * (hscroll + X) div zoom;
  if grid_snap then
    ix := grid_hsize * Round(ix / grid_hsize);
  iy := 100 * (vscroll + Y) div zoom;
  if grid_snap then
    iy := grid_vsize * Round(iy / grid_vsize);
  Draw_Up(Button, Shift, ix, iy);
end;

procedure TImageEditorForm.MouseWheelEvent(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if WheelDelta >= 0 then
    Action_ZoomInExecute(Sender)
  else
    Action_ZoomOutExecute(Sender);
  Handled := True;
end;

procedure TImageEditorForm.LeftColButMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ColorDialog1.Color := LeftColBut.Brush.Color;
  if ColorDialog1.Execute then
  begin
    LeftColBut.Brush.Color := ColorDialog1.Color;
    lcolor := ColorToColor32(ColorDialog1.Color, Byte(alpha));
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.RightColButMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ColorDialog1.Color := RightColBut.Brush.Color;
  if ColorDialog1.Execute then
  begin
    RightColBut.Brush.Color := ColorDialog1.Color;
    rcolor := ColorToColor32(ColorDialog1.Color, Byte(alpha));
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.ColorImage1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  ColorImage1MouseMove(Sender, Shift, X, Y);
end;

procedure TImageEditorForm.ColorImage1MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  cbm: TBitmap32;
begin
  if Sender = ColorImage1 then
    cbm := colbmp1
  else
    cbm := colbmp2;
  if (cbm = nil) then
    Exit;
  if ((ssLeft in Shift) or (ssRight in Shift)) and
     (X >= 0) and (X < cbm.Width) and (Y >= 0) and (Y < cbm.Height) then
  begin
    if ssLeft in Shift then
      lcolor := cbm.GetPixel(X, Y);
    if ssRight in Shift then
      rcolor := cbm.GetPixel(X, Y);
    lcolor.a := Byte(alpha);
    rcolor.a := Byte(alpha);
    LeftColBut.Brush.Color := Color32ToColor(lcolor);
    RightColBut.Brush.Color := Color32ToColor(rcolor);
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.AlphaValueChange(Sender: TObject);
begin
  if AlphaValue.Value <> alpha then
  begin
    alpha := AlphaValue.Value;
    AlphaShape.Width := Max(0, Round((1.0 * alpha * AlphaBar.Width) / 255.0) - 1);
    AlphaUpDown.Position := alpha;
    lcolor.a := Byte(alpha);
    rcolor.a := Byte(alpha);
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.AlphaBarMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  AlphaBarMouseMove(Sender, Shift, X, Y);
end;

procedure TImageEditorForm.AlphaBarMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  v: Integer;
begin
  if (ssLeft in Shift) and (AlphaBar.Width > 1) then
  begin
    v := Round((255.0 * X) / (AlphaBar.Width - 1));
    if v < 0 then v := 0;
    if v > 255 then v := 255;
    AlphaValue.Value := v;
  end;
end;

procedure TImageEditorForm.AlphaShapeMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  AlphaShapeMouseMove(Sender, Shift, X, Y);
end;

procedure TImageEditorForm.AlphaShapeMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  AlphaBarMouseMove(Sender, Shift, X + 1, Y);
end;

procedure TImageEditorForm.AlphaUpDownClick(Sender: TObject; Button: TUDBtnType);
begin
  if AlphaUpDown.Position <> AlphaValue.Value then
    AlphaValue.Value := AlphaUpDown.Position;
end;

procedure TImageEditorForm.TolerancePanelMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  TolerancePanelMouseMove(Sender, Shift, X, Y);
end;

procedure TImageEditorForm.TolerancePanelMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  v: Integer;
begin
  if (ssLeft in Shift) and (TolerancePanel.Width > 1) then
  begin
    v := Round((64.0 * X) / (TolerancePanel.Width - 1));
    if v < 0 then v := 0;
    if v > 64 then v := 64;
    ToleranceValue.Value := v;
  end;
end;

procedure TImageEditorForm.ToleranceUpDownClick(Sender: TObject; Button: TUDBtnType);
begin
  if ToleranceUpDown.Position <> ToleranceValue.Value then
    ToleranceValue.Value := ToleranceUpDown.Position;
end;

procedure TImageEditorForm.ToleranceValueChange(Sender: TObject);
begin
  if ToleranceValue.Value <> tolerance then
  begin
    tolerance := ToleranceValue.Value;
    ToleranceShape.Width := Max(0, Round((1.0 * tolerance * TolerancePanel.Width) / 64.0) - 1);
    ToleranceUpDown.Position := tolerance;
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.ColorOnlyCheckClick(Sender: TObject);
begin
  if ColorOnlyCheck.Checked <> coloronly then
  begin
    coloronly := ColorOnlyCheck.Checked;
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.HardnessPanelMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  HardnessPanelMouseMove(Sender, Shift, X, Y);
end;

procedure TImageEditorForm.HardnessPanelMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  v: Integer;
begin
  if (ssLeft in Shift) and (HardnessPanel.Width > 1) then
  begin
    v := Round((255.0 * X) / (HardnessPanel.Width - 1));
    if v < 0 then v := 0;
    if v > 255 then v := 255;
    HardnessValue.Value := v;
  end;
end;

procedure TImageEditorForm.HardnessUpDownClick(Sender: TObject; Button: TUDBtnType);
begin
  if HardnessUpDown.Position <> HardnessValue.Value then
    HardnessValue.Value := HardnessUpDown.Position;
end;

procedure TImageEditorForm.HardnessValueChange(Sender: TObject);
begin
  if HardnessValue.Value <> hardness then
  begin
    hardness := HardnessValue.Value;
    HardnessShape.Width := Max(0, Round((1.0 * hardness * HardnessPanel.Width) / 255.0) - 1);
    HardnessUpDown.Position := hardness;
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.SizeBtnClick(Sender: TObject);
begin
  if Sender is TComponent then
    drawsize := TComponent(Sender).Tag;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.LineStyleClick(Sender: TObject);
begin
  if Sender is TComponent then
    linestyle := TComponent(Sender).Tag;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.ShapeStyleClick(Sender: TObject);
var
  t: Integer;
begin
  if Sender is TComponent then
  begin
    t := TComponent(Sender).Tag;
    shapefill := (t >= 1);
    shapeoutline := (t <= 1);
  end;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.AntiAliasCheckClick(Sender: TObject);
begin
  if Sender is TCheckBox then
    antialias := TCheckBox(Sender).Checked;
  AntiAliasCheck.Checked := antialias;
  AntiAlias2Check.Checked := antialias;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.DrawModeGroupClick(Sender: TObject);
begin
  if DrawModeGroup.ItemIndex = 0 then
    blendmode := bmBlend
  else if DrawModeGroup.ItemIndex = 1 then
    blendmode := bmReplace;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.AlignBtnClick(Sender: TObject);
begin
  if Sender is TComponent then
    textalign := TComponent(Sender).Tag;
  if drawmode <> nil then
    drawmode.Draw_Update;
end;

procedure TImageEditorForm.FontBtnClick(Sender: TObject);
begin
  FontDialog1.Font.Assign(drawfont);
  if FontDialog1.Execute then
  begin
    drawfont.Assign(FontDialog1.Font);
    FontBtn.Font.Assign(FontDialog1.Font);
    if FontBtn.Font.Size > 32 then
      FontBtn.Font.Size := 32;
    FontBtn.Font.Color := clBlack;
    if drawmode <> nil then
      drawmode.Draw_Update;
  end;
end;

procedure TImageEditorForm.DrawStartClick(Sender: TObject);
var
  t: Integer;
begin
  if not (Sender is TSpeedButton) then
    Exit;
  TSpeedButton(Sender).Down := True;
  t := TSpeedButton(Sender).Tag;
  if (curtool in [15, 16, 17]) and (t in [15, 16, 17]) and (drawmode is DM_Select) then
  begin
    if t = 15 then DM_Select(drawmode).SetKind(1);
    if t = 16 then DM_Select(drawmode).SetKind(2);
    if t = 17 then DM_Select(drawmode).SetKind(3);
    curtool := t;
  end
  else
  begin
    Draw_End;
    Draw_Start(t);
  end;
end;

procedure TImageEditorForm.PreviewImageDblClick(Sender: TObject);
begin
  PreviewCreateForm;
end;

procedure TImageEditorForm.PreviewImageMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if ssLeft in Shift then
    PreviewMouseDown;
end;

procedure TImageEditorForm.PreviewImageMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if ssLeft in Shift then
    PreviewMouseMove;
end;

{ Actions }

procedure TImageEditorForm.Action_CloseExecute(Sender: TObject);
begin
  Draw_End;
  savechanges := True;
  movdir := 0;
  Close;
end;

procedure TImageEditorForm.Action_PreviousExecute(Sender: TObject);
begin
  Draw_End;
  savechanges := True;
  movdir := -1;
  Close;
end;

procedure TImageEditorForm.Action_NextExecute(Sender: TObject);
begin
  Draw_End;
  savechanges := True;
  movdir := 1;
  Close;
end;

procedure TImageEditorForm.Action_NewExecute(Sender: TObject);
var
  w, h: Integer;
  nb: TBitmap32;
begin
  Draw_End;
  w := curimage.Width;
  if w = 0 then w := 64;
  h := curimage.Height;
  if h = 0 then h := 64;

  if (not allowresize) or
     (Query2Values('New Image', 'Width:', w, 'Height:', h, 1, 10000, 1, 10000) and
      (w > 0) and (h > 0)) then
  begin
    nb := TBitmap32.Create(w, h, c32Transparent);
    Backup_Save;
    FreeAndNil(curimage);
    curimage := nb;
    AdaptImage;
    DrawImage;
    UpdateStatus;
    ischanged := True;
  end;
end;

procedure TImageEditorForm.Action_OpenExecute(Sender: TObject);
var
  dir: string;
begin
  Draw_End;
  dir := '';
  Backup_Save;
  if OpenBitmap32FromDialog(curimage, dir) then
  begin
    AdaptImage;
    DrawImage;
    UpdateStatus;
    ischanged := True;
  end;
end;

procedure TImageEditorForm.Action_SaveExecute(Sender: TObject);
begin
  Draw_End;
  if SaveDialog1.Execute then
    curimage.SaveToImageFile(SaveDialog1.FileName);
end;

procedure TImageEditorForm.Action_SaveUpdate(Sender: TObject);
begin
  Action_Save.Enabled := (curimage <> nil) and (curimage.Width > 0) and (curimage.Height > 0);
end;

procedure TImageEditorForm.Action_ChangeUpdate(Sender: TObject);
begin
  if Sender is TAction then
    TAction(Sender).Enabled := (curimage <> nil) and (curimage.Width > 0) and (curimage.Height > 0);
end;

procedure TImageEditorForm.Action_UndoExecute(Sender: TObject);
var
  oldw, oldh: Integer;
begin
  Draw_End;
  oldw := curimage.Width;
  oldh := curimage.Height;
  Backup_Undo;
  if (oldw <> curimage.Width) or (oldh <> curimage.Height) then
    AdaptImage;
  DrawImage;
  UpdateStatus;
  ischanged := True;
end;

procedure TImageEditorForm.Action_UndoUpdate(Sender: TObject);
begin
  Action_Undo.Enabled := canundo;
end;

procedure TImageEditorForm.Action_RedoExecute(Sender: TObject);
var
  oldw, oldh: Integer;
begin
  Draw_End;
  oldw := curimage.Width;
  oldh := curimage.Height;
  Backup_Redo;
  if (oldw <> curimage.Width) or (oldh <> curimage.Height) then
    AdaptImage;
  DrawImage;
  UpdateStatus;
  ischanged := True;
end;

procedure TImageEditorForm.Action_RedoUpdate(Sender: TObject);
begin
  Action_Redo.Enabled := canredo;
end;

procedure TImageEditorForm.Action_CutExecute(Sender: TObject);
begin
  if drawmode is DM_Select then
    DM_Select(drawmode).Cut;
end;

procedure TImageEditorForm.Action_CutUpdate(Sender: TObject);
begin
  Action_Cut.Enabled := (drawmode is DM_Select) and DM_Select(drawmode).CanCut;
end;

procedure TImageEditorForm.Action_CopyExecute(Sender: TObject);
begin
  if drawmode is DM_Select then
    DM_Select(drawmode).Copy;
end;

procedure TImageEditorForm.Action_CopyUpdate(Sender: TObject);
begin
  Action_Copy.Enabled := (drawmode is DM_Select) and DM_Select(drawmode).CanCut;
end;

procedure TImageEditorForm.Action_DeleteExecute(Sender: TObject);
begin
  if drawmode is DM_Select then
    DM_Select(drawmode).Delete;
end;

procedure TImageEditorForm.Action_DeleteUpdate(Sender: TObject);
begin
  Action_Delete.Enabled := (drawmode is DM_Select) and DM_Select(drawmode).CanCut;
end;

procedure TImageEditorForm.Action_PasteExecute(Sender: TObject);
begin
  DrawStartClick(SRectBtn);
  if drawmode is DM_Select then
    DM_Select(drawmode).Paste;
end;

procedure TImageEditorForm.Action_PasteUpdate(Sender: TObject);
begin
  Action_Paste.Enabled := BM32_ClipboardHasImage;
end;

procedure TImageEditorForm.Action_PasteFileExecute(Sender: TObject);
var
  bm: TBitmap32;
  dir: string;
begin
  bm := TBitmap32.Create;
  try
    dir := '';
    if OpenBitmap32FromDialog(bm, dir) then
    begin
      DrawStartClick(SRectBtn);
      if drawmode is DM_Select then
        DM_Select(drawmode).PasteBitmap(bm);
    end;
  finally
    bm.Free;
  end;
end;

procedure TImageEditorForm.Action_SelectAllExecute(Sender: TObject);
begin
  Draw_End;
  DrawStartClick(SRectBtn);
  if drawmode is DM_Select then
    DM_Select(drawmode).SelectAll;
end;

procedure TImageEditorForm.Action_EraseExecute(Sender: TObject);
begin
  Draw_End;
  ChangeImage(10, 0, lcolor, 0, 0, 0);
end;

procedure TImageEditorForm.Action_ZoomInExecute(Sender: TObject);
var
  pt: TPoint;
  cx, cy, ix, iy, i: Integer;
begin
  pt := TheImage.ScreenToClient(Mouse.CursorPos);
  cx := pt.x;
  cy := pt.y;
  if (cx < 0) or (cy < 0) or (cx >= TheImage.Width) or (cy >= TheImage.Height) then
  begin
    cx := TheImage.Width div 2;
    cy := TheImage.Height div 2;
  end;
  ix := 100 * (cx + hscroll) div zoom;
  iy := 100 * (cy + vscroll) div zoom;

  for i := 0 to ZOOM_COUNT - 2 do
    if zoom = ZOOM_LEVELS[i] then
    begin
      zoom := ZOOM_LEVELS[i + 1];
      Break;
    end;

  AdaptImage;
  SetTopPosition(ix - 100 * cx div zoom, iy - 100 * cy div zoom);
  DrawImage;
  TheImage.Refresh;
  UpdateStatus;
end;

procedure TImageEditorForm.Action_ZoomInUpdate(Sender: TObject);
begin
  Action_ZoomIn.Enabled := (zoom < ZOOM_LEVELS[ZOOM_COUNT - 1]);
end;

procedure TImageEditorForm.Action_ZoomOutExecute(Sender: TObject);
var
  pt: TPoint;
  cx, cy, ix, iy, i: Integer;
begin
  pt := TheImage.ScreenToClient(Mouse.CursorPos);
  cx := pt.x;
  cy := pt.y;
  if (cx < 0) or (cy < 0) or (cx >= TheImage.Width) or (cy >= TheImage.Height) then
  begin
    cx := TheImage.Width div 2;
    cy := TheImage.Height div 2;
  end;
  ix := 100 * (cx + hscroll) div zoom;
  iy := 100 * (cy + vscroll) div zoom;

  for i := 1 to ZOOM_COUNT - 1 do
    if zoom = ZOOM_LEVELS[i] then
    begin
      zoom := ZOOM_LEVELS[i - 1];
      Break;
    end;

  AdaptImage;
  SetTopPosition(ix - 100 * cx div zoom, iy - 100 * cy div zoom);
  DrawImage;
  TheImage.Refresh;
  UpdateStatus;
end;

procedure TImageEditorForm.Action_ZoomOutUpdate(Sender: TObject);
begin
  Action_ZoomOut.Enabled := (zoom > ZOOM_LEVELS[0]);
end;

procedure TImageEditorForm.Action_ZoomNoExecute(Sender: TObject);
begin
  if zoom <> 100 then
  begin
    zoom := 100;
    AdaptImage;
    DrawImage;
    TheImage.Refresh;
    UpdateStatus;
  end;
end;

procedure TImageEditorForm.Action_GridExecute(Sender: TObject);
begin
  showgrid := Action_Grid.Checked;
  DrawImage;
  TheImage.Refresh;
end;

procedure TImageEditorForm.Action_GridOptionsExecute(Sender: TObject);
begin
  if ShowGridForm then
  begin
    DrawImage;
    TheImage.Refresh;
  end;
end;

procedure TImageEditorForm.Action_TranspBackExecute(Sender: TObject);
begin
  Draw_End;
  if ShowTranspForm then
    AdaptImage;
  DrawImage;
end;

procedure TImageEditorForm.Action_PreviewExecute(Sender: TObject);
begin
  PreviewBox.Visible := Action_Preview.Checked;
  if (previewform <> nil) and (not Action_Preview.Checked) then
    previewform.Hide;
  PreviewDraw;
end;

{ Transform & Effect Actions }

procedure TImageEditorForm.Action_ShiftExecute(Sender: TObject);
var
  dx, dy: Integer;
  wraph, wrapv, doall: Boolean;
begin
  Draw_End;
  if Change_Shift(curimage, False, dx, dy, wraph, wrapv, doall) then
    ChangeImage(1, dx, c32Black, Ord(wrapv), Ord(wraph), dy);
end;

procedure TImageEditorForm.Action_MirrorExecute(Sender: TObject);
var
  mirror, flip, doall: Boolean;
begin
  Draw_End;
  if Change_Mirror(curimage, False, mirror, flip, doall) then
    ChangeImage(2, Ord(mirror), c32Black, 0, 0, Ord(flip));
end;

procedure TImageEditorForm.Action_RotateExecute(Sender: TObject);
var
  angle: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_Rotate(curimage, False, angle, doall) then
    ChangeImage(3, angle, c32Black, 0, 0, 0);
end;

procedure TImageEditorForm.Action_ScaleExecute(Sender: TObject);
var
  xscale, yscale: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_Scale(curimage, False, xscale, yscale, doall) then
    ChangeImage(4, xscale, c32Black, 0, 0, yscale);
end;

procedure TImageEditorForm.Action_SkewExecute(Sender: TObject);
var
  skewx, skewy: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_Skew(curimage, False, skewx, skewy, doall) then
    ChangeImage(8, skewx, c32Black, 0, 0, skewy);
end;

procedure TImageEditorForm.Action_ResizeExecute(Sender: TObject);
begin
  Draw_End;
  if ResizeDialog = nil then
    ResizeDialog := TResizeDialog.Create(Application);
  ResizeDialog.ShowQuality := False;
  ResizeDialog.ShowPosition := True;
  ResizeDialog.ShowMaintainOrigin := False;
  ResizeDialog.Caption := 'Resize';
  ResizeDialog.ImageWidth := curimage.Width;
  ResizeDialog.ImageHeight := curimage.Height;
  if ResizeDialog.Execute then
    ChangeImage(5, ResizeDialog.ImageWidth, c32Black, 0, ResizeDialog.Corner, ResizeDialog.ImageHeight);
end;

procedure TImageEditorForm.Action_StretchExecute(Sender: TObject);
begin
  Draw_End;
  if ResizeDialog = nil then
    ResizeDialog := TResizeDialog.Create(Application);
  ResizeDialog.ShowQuality := True;
  ResizeDialog.ShowPosition := False;
  ResizeDialog.ShowMaintainOrigin := False;
  ResizeDialog.Caption := 'Stretch Images';
  ResizeDialog.ImageWidth := curimage.Width;
  ResizeDialog.ImageHeight := curimage.Height;
  if ResizeDialog.Execute then
    ChangeImage(6, ResizeDialog.ImageWidth, c32Black, 0, ResizeDialog.Quality, ResizeDialog.ImageHeight);
end;

procedure TImageEditorForm.Action_CropExecute(Sender: TObject);
var
  bsize: Integer;
begin
  bsize := 0;
  if Query1Value('Crop Image', 'Border size:', bsize, 0, 1000) then
  begin
    Draw_End;
    ChangeImage(7, bsize, c32Black, 0, 0, 0);
  end;
end;

procedure TImageEditorForm.Action_BlackandWhiteExecute(Sender: TObject);
var
  doall: Boolean;
begin
  Draw_End;
  if Change_BlackAndWhite(curimage, False, doall) then
    ChangeImage(12, 0, c32Black, 0, 0, 0);
end;

procedure TImageEditorForm.Action_ColorizeExecute(Sender: TObject);
var
  hue: Integer;
  shift, doall: Boolean;
begin
  Draw_End;
  if Change_Colorize(curimage, False, hue, shift, doall) then
    ChangeImage(13, hue, c32Black, 0, 0, Ord(shift));
end;

procedure TImageEditorForm.Action_ColorizePartialExecute(Sender: TObject);
var
  newhue, oldhue, tol: Integer;
  shift, doall: Boolean;
begin
  Draw_End;
  if Change_ColorizePartial(curimage, False, newhue, oldhue, tol, shift, doall) then
    ChangeImage(14, newhue, c32Black, Ord(shift), tol, oldhue);
end;

procedure TImageEditorForm.Action_IntensityExecute(Sender: TObject);
var
  val, sat: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_Intensity(curimage, False, val, sat, doall) then
    ChangeImage(15, val, c32Black, 0, 0, sat);
end;

procedure TImageEditorForm.Action_InvertExecute(Sender: TObject);
var
  doall: Boolean;
begin
  Draw_End;
  if Change_Invert(curimage, False, doall) then
    ChangeImage(16, 0, c32Black, 0, 0, 0);
end;

procedure TImageEditorForm.Action_SolidExecute(Sender: TObject);
var
  doall: Boolean;
begin
  Draw_End;
  if Change_Solid(curimage, False, doall) then
    ChangeImage(17, 0, c32Black, 0, 0, 0);
end;

procedure TImageEditorForm.Action_EraseColorExecute(Sender: TObject);
var
  col: TColor32;
  tol: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_EraseBackground(curimage, False, col, tol, doall) then
    ChangeImage(18, tol, col, 0, 0, 0);
end;

procedure TImageEditorForm.Action_SmoothExecute(Sender: TObject);
var
  doall: Boolean;
begin
  Draw_End;
  if Change_Smooth(curimage, False, doall) then
    ChangeImage(19, 0, c32Black, 0, 0, 0);
end;

procedure TImageEditorForm.Action_TransparencyExecute(Sender: TObject);
var
  val: Integer;
  rel, doall: Boolean;
begin
  Draw_End;
  if Change_Opacity(curimage, False, val, rel, doall) then
    ChangeImage(20, val, c32Black, 0, 0, Ord(rel));
end;

procedure TImageEditorForm.Action_FadeExecute(Sender: TObject);
var
  col: TColor32;
  amount: Integer;
  doall: Boolean;
begin
  Draw_End;
  if Change_Fade(curimage, False, col, amount, doall) then
    ChangeImage(21, amount, col, 0, 0, 0);
end;

procedure TImageEditorForm.Action_BlurExecute(Sender: TObject);
var
  amount: Integer;
  docolor, doalpha, doall: Boolean;
begin
  Draw_End;
  if Change_Blur(curimage, False, amount, docolor, doalpha, doall) then
    ChangeImage(22, amount, c32Black, 0, Ord(doalpha), Ord(docolor));
end;

procedure TImageEditorForm.Action_SharpenExecute(Sender: TObject);
var
  amount: Integer;
  docolor, doalpha, doall: Boolean;
begin
  Draw_End;
  if Change_Sharpen(curimage, False, amount, docolor, doalpha, doall) then
    ChangeImage(27, amount, c32Black, 0, Ord(doalpha), Ord(docolor));
end;

procedure TImageEditorForm.Action_AlphaExecute(Sender: TObject);
var
  bm: TBitmap32;
  dir: string;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  bm := TBitmap32.Create;
  try
    dir := '';
    if OpenBitmap32FromDialog(bm, dir) then
    begin
      Screen.Cursor := crHourGlass;
      try
        Draw_End;
        Backup_Save;
        bm.Stretch(curimage.Width, curimage.Height, 3);
        BM32_AlphaFromBitmap(curimage, bm);
        DrawImage;
        ischanged := True;
      finally
        Screen.Cursor := crDefault;
      end;
    end;
  finally
    bm.Free;
  end;
end;

procedure TImageEditorForm.Action_OutlineExecute(Sender: TObject);
var
  col: TColor32;
  inside, remove, smooth, doall: Boolean;
  thick: Integer;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  Draw_End;
  if Change_Outline(curimage, False, col, inside, remove, smooth, thick, doall) then
    ChangeImage(23, Ord(inside), col, thick, Ord(smooth), Ord(remove));
end;

procedure TImageEditorForm.Action_ShadowExecute(Sender: TObject);
var
  col: TColor32;
  dx, dy: Integer;
  smooth, doall: Boolean;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  Draw_End;
  if Change_Shadow(curimage, False, col, dx, dy, smooth, doall) then
    ChangeImage(24, dx, col, 0, Ord(smooth), dy);
end;

procedure TImageEditorForm.Action_GlowExecute(Sender: TObject);
var
  col: TColor32;
  size: Integer;
  inside, doall: Boolean;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  Draw_End;
  if Change_Glow(curimage, False, col, size, inside, doall) then
    ChangeImage(25, size, col, 0, 0, Ord(inside));
end;

procedure TImageEditorForm.Action_ButtonizeExecute(Sender: TObject);
var
  col: TColor32;
  size: Integer;
  smooth, doall: Boolean;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  Draw_End;
  if Change_Buttonize(curimage, False, col, size, smooth, doall) then
    ChangeImage(26, size, col, 0, 0, Ord(smooth));
end;

procedure TImageEditorForm.Action_GradientExecute(Sender: TObject);
var
  col1, col2: TColor32;
  kind: Integer;
  replace, changealpha, doall: Boolean;
  grad: TBitmap32;
begin
  if not Pro_Check then
  begin
    ShowMessage(PRO_ONLY_MSG);
    Exit;
  end;
  Draw_End;
  if Change_Gradient(curimage, False, col1, col2, kind, replace, changealpha, doall) then
  begin
    Screen.Cursor := crHourGlass;
    try
      Backup_Save;
      grad := BM32_CreateGradient(curimage.Width, curimage.Height,
        Color32ToColor(col1), Color32ToColor(col2), kind);
      try
        if col1.a <> 255 then
          BM32_Opacity(grad, col1.a, False);
        BM32_Overlay(curimage, grad, False, replace, changealpha);
      finally
        grad.Free;
      end;
      DrawImage;
      ischanged := True;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

end.
