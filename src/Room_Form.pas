unit Room_Form;

{$mode delphi}{$H+}

interface

uses
  Windows, Classes, SysUtils, Types, Math, LCLType, LCLIntf, Forms, Controls, Graphics,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons, Menus,
  MOcomponents, GM81_Compat, BM32_Bitmap, Room_Class;

type
  TRoomRenderItem = record
    tag: Integer;
    bucket: Integer;
    tileidx: Integer;
    instidx: Integer;
  end;

  TRoomDepthBucket = record
    depth: Integer;
    items: TList;
  end;

  TRoomForm = class(TForm)
    Panel1: TPanel;
    TabPages: TPageControl;
    TabSettings: TTabSheet;
    Panel8: TPanel;
    RoomCaption: TEdit;
    Value1Text: TStaticText;
    StaticText1: TStaticText;
    StaticText2: TStaticText;
    WidthValue: TValueEdit;
    HeightValue: TValueEdit;
    SpeedValue: TValueEdit;
    StaticText4: TStaticText;
    Panel4: TPanel;
    StatusBar1: TStatusBar;
    ImagePanel: TPanel;
    RoomImg: TImage;
    TabObjects: TTabSheet;
    Panel3: TPanel;
    TabBackgrounds: TTabSheet;
    TabViews: TTabSheet;
    TabTiles: TTabSheet;
    Label8: TLabel;
    NameEdit: TEdit;
    PersistentCheck: TCheckBox;
    CodeBtn: TBitBtn;
    Splitter1: TSplitter;
    Panel5: TPanel;
    DrawBackgroundColorCheck: TCheckBox;
    ColorDialog1: TColorDialog;
    BackgroundList: TListBox;
    BackgroundMenu: TSpeedButton;
    BackgroundName: TPanel;
    StaticText3: TStaticText;
    StaticText5: TStaticText;
    HSpeedEdit: TValueEdit;
    VSpeedEdit: TValueEdit;
    StaticText6: TStaticText;
    XValueEdit: TValueEdit;
    StaticText7: TStaticText;
    YValueEdit: TValueEdit;
    HTiledBtn: TCheckBox;
    VTiledBtn: TCheckBox;
    ForegroundCheck: TCheckBox;
    VisibleCheck: TCheckBox;
    Panel6: TPanel;
    EnableViewsCheck: TCheckBox;
    ViewList: TListBox;
    ViewDefined: TCheckBox;
    Panel7: TPanel;
    Panel9: TPanel;
    ScrollBox2: TScrollBox;
    TileImage: TImage;
    TileSetName: TPanel;
    TileSetMenu: TSpeedButton;
    ObjectMenu: TSpeedButton;
    ObjectName: TPanel;
    UnderlyingObjCheck: TCheckBox;
    Label3: TLabel;
    ScrollBox1: TScrollBox;
    ObjectImage: TImage;
    ShowMenu: TPopupMenu;
    ShowObjects1: TMenuItem;
    ShowTiles1: TMenuItem;
    ShowBackgrounds1: TMenuItem;
    ShowViews1: TMenuItem;
    DeleteUnderlyingTileCheck: TCheckBox;
    ShowForegrounds1: TMenuItem;
    DefaultImage: TImage;
    ObjectPopup: TPopupMenu;
    ObjectDelete1: TMenuItem;
    ObjectDeleteAll1: TMenuItem;
    N1: TMenuItem;
    ObjectSendtoBack1: TMenuItem;
    ObjectBringtoFront1: TMenuItem;
    N2: TMenuItem;
    ObjectCreationCode1: TMenuItem;
    N3: TMenuItem;
    ObjectLock1: TMenuItem;
    Label9: TLabel;
    BackgroundColor: TShape;
    ToolBar1: TToolBar;
    Label1: TLabel;
    HSnapValue: TValueEdit;
    Label2: TLabel;
    VSnapValue: TValueEdit;
    GridBtn: TToolButton;
    ToolButton1: TToolButton;
    Label10: TLabel;
    N4: TMenuItem;
    SnaptoGrid1: TMenuItem;
    TilePopup: TPopupMenu;
    TileDelete1: TMenuItem;
    TileDeleteAll1: TMenuItem;
    MenuItem3: TMenuItem;
    TileSnapToGrid1: TMenuItem;
    MenuItem5: TMenuItem;
    TileLocked1: TMenuItem;
    OKBtn: TToolButton;
    ToolButton2: TToolButton;
    ShowBtn: TToolButton;
    LayerList: TComboBox;
    ClearBtn: TToolButton;
    ToolButton3: TToolButton;
    ShiftBtn: TToolButton;
    SortXBtn: TToolButton;
    SortYBtn: TToolButton;
    AddLayerBtn: TBitBtn;
    DeleteLayerBtn: TBitBtn;
    ChangeLayerBtn: TBitBtn;
    ChangePosition1: TMenuItem;
    TileChangePosition2: TMenuItem;
    LockAllBtn: TToolButton;
    UnlockAllBtn: TToolButton;
    IsometricBtn: TToolButton;
    UndoBtn: TToolButton;
    ToolButton4: TToolButton;
    StretchBtn: TCheckBox;
    ViewGroup: TGroupBox;
    XViewEdit: TValueEdit;
    YViewEdit: TValueEdit;
    HViewEdit: TValueEdit;
    WViewEdit: TValueEdit;
    PortGroup: TGroupBox;
    XPortEdit: TValueEdit;
    YPortEdit: TValueEdit;
    HPortEdit: TValueEdit;
    WPortEdit: TValueEdit;
    ObjectGroup: TGroupBox;
    ViewObjectMenu: TSpeedButton;
    VBorderEdit: TValueEdit;
    HBorderEdit: TValueEdit;
    HSpEdit: TValueEdit;
    VSpEdit: TValueEdit;
    ViewObjectName: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label4: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    ZoomOutButton: TToolButton;
    NoZoomButton: TToolButton;
    ZoomInButton: TToolButton;
    ToolButton8: TToolButton;
    EditObject1: TMenuItem;
    N5: TMenuItem;
    Splitter2: TSplitter;
    HiddenPages: TPageControl;
    ScrollBox3: TScrollBox;
    Splitter3: TSplitter;
    Panel2: TPanel;
    MiniMapImage: TImage;
    ShowInvisible1: TMenuItem;
    ShowCreationCodeToolTip1: TMenuItem;
    ScreenTipsManager1: TScreenTipsManager;
    ShowObjectswithnosprites1: TMenuItem;
    ClearViewBackground: TCheckBox;
    procedure OKBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure ObjectNameClick(Sender: TObject);
    procedure RoomImgMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure HSnapValueChange(Sender: TObject);
    procedure RoomCaptionChange(Sender: TObject);
    procedure WidthValueChange(Sender: TObject);
    procedure HeightValueChange(Sender: TObject);
    procedure SpeedValueChange(Sender: TObject);
    procedure ClearBtnClick(Sender: TObject);
    procedure ShiftBtnClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure PersistentCheckClick(Sender: TObject);
    procedure NameEditChange(Sender: TObject);
    procedure VSnapValueChange(Sender: TObject);
    procedure SortXBtnClick(Sender: TObject);
    procedure SortYBtnClick(Sender: TObject);
    procedure RoomImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure RoomImgMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImagePanelResize(Sender: TObject);
    procedure CodeBtnClick(Sender: TObject);
    procedure UnderlyingObjCheckClick(Sender: TObject);
    procedure DrawBackgroundColorCheckClick(Sender: TObject);
    procedure BackgroundListDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
    procedure VSpeedEditChange(Sender: TObject);
    procedure BackgroundListClick(Sender: TObject);
    procedure VisibleCheckClick(Sender: TObject);
    procedure ForegroundCheckClick(Sender: TObject);
    procedure HTiledBtnClick(Sender: TObject);
    procedure VTiledBtnClick(Sender: TObject);
    procedure XValueEditChange(Sender: TObject);
    procedure YValueEditChange(Sender: TObject);
    procedure HSpeedEditChange(Sender: TObject);
    procedure BackgroundNameClick(Sender: TObject);
    procedure EnableViewsCheckClick(Sender: TObject);
    procedure ViewListClick(Sender: TObject);
    procedure ViewListDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
    procedure ViewDefinedClick(Sender: TObject);
    procedure XViewEditChange(Sender: TObject);
    procedure YViewEditChange(Sender: TObject);
    procedure WViewEditChange(Sender: TObject);
    procedure HViewEditChange(Sender: TObject);
    procedure XPortEditChange(Sender: TObject);
    procedure YPortEditChange(Sender: TObject);
    procedure WPortEditChange(Sender: TObject);
    procedure HPortEditChange(Sender: TObject);
    procedure HBorderEditChange(Sender: TObject);
    procedure VBorderEditChange(Sender: TObject);
    procedure HSpEditChange(Sender: TObject);
    procedure VSpEditChange(Sender: TObject);
    procedure ViewObjectNameClick(Sender: TObject);
    procedure TabPagesChange(Sender: TObject);
    procedure TileSetNameClick(Sender: TObject);
    procedure TileImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ShowGrid1Click(Sender: TObject);
    procedure DeleteUnderlyingTileCheckClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ObjectDelete1Click(Sender: TObject);
    procedure ObjectDeleteAll1Click(Sender: TObject);
    procedure ObjectSendtoBack1Click(Sender: TObject);
    procedure ObjectBringtoFront1Click(Sender: TObject);
    procedure ObjectCreationCode1Click(Sender: TObject);
    procedure ObjectLock1Click(Sender: TObject);
    procedure ObjectPopupPopup(Sender: TObject);
    procedure BackgroundColorMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure GridBtnClick(Sender: TObject);
    procedure SnaptoGrid1Click(Sender: TObject);
    procedure TileDeleteAll1Click(Sender: TObject);
    procedure TileDelete1Click(Sender: TObject);
    procedure TileImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure TileSnapToGrid1Click(Sender: TObject);
    procedure TileLocked1Click(Sender: TObject);
    procedure TilePopupPopup(Sender: TObject);
    procedure AddLayerBtnClick(Sender: TObject);
    procedure LayerListChange(Sender: TObject);
    procedure DeleteLayerBtnClick(Sender: TObject);
    procedure ChangeLayerBtnClick(Sender: TObject);
    procedure ChangePosition1Click(Sender: TObject);
    procedure TileChangePosition2Click(Sender: TObject);
    procedure LockAllBtnClick(Sender: TObject);
    procedure UnlockAllBtnClick(Sender: TObject);
    procedure IsometricBtnClick(Sender: TObject);
    procedure UndoBtnClick(Sender: TObject);
    procedure StretchBtnClick(Sender: TObject);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure RoomFormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure RoomFormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure ZoomOutButtonClick(Sender: TObject);
    procedure NoZoomButtonClick(Sender: TObject);
    procedure ZoomInButtonClick(Sender: TObject);
    procedure EditObject1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Splitter3Moved(Sender: TObject);
    procedure ScrollBox3Resize(Sender: TObject);
    procedure MiniMapImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure MiniMapImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure MiniMapImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ClearViewBackgroundClick(Sender: TObject);
  private
    backbitmap: TBitmap;
    theroom: CRoom;
    origroom: CRoom;
    origname: string;
    ischanged: Boolean;
    undoroom: CRoom;
    roomind: Integer;
    curobj: Integer;
    curinst: Integer;
    curback: Integer;
    curtileset: Integer;
    curtile: Integer;
    tilew, tileh: Integer;
    tilehoff, tilevoff: Integer;
    tilehsep, tilevsep: Integer;
    selx, sely, selw, selh: Integer;
    tilebmp: TBitmap;
    layers: array[0..999] of Integer;
    layernumb: Integer;
    curlayer: Integer;
    curbackind: Integer;
    curview: Integer;
    curviewobj: Integer;
    showgrid: Boolean;
    showbackgrounds: Boolean;
    showforegrounds: Boolean;
    showobjects: Boolean;
    showtiles: Boolean;
    showviews: Boolean;
    showinvisible: Boolean;
    showcodetooltip: Boolean;
    shownosprites: Boolean;
    highlightcode: Boolean;
    dragdx, dragdy: Integer;
    popupx, popupy: Integer;
    xscroll, yscroll: Integer;
    delunder: Boolean;
    delundertile: Boolean;
    inpopup: Boolean;
    zoom: Single;
    popupopen: Boolean;
    firstdraw: Boolean;
    panning: Boolean;
    panstartx, panstarty: Integer;
    panscrollx, panscrolly: Integer;
    imgw, imgh: Integer;
    transpbitmap: TBitmap;
    defaultbm32: TBitmap32;
    nozoomupdate: Boolean;
    gridw, gridh: Integer;
    gridcellw, gridcellh: Integer;
    renderstamp: Integer;
    depthbuckets: array of TRoomDepthBucket;
    renderitems: array of TRoomRenderItem;
    gridcells: array of TList;
    minimaprect: TRect;
    minimapdrag: Boolean;

    procedure Undo_Save;
    procedure Undo_Do;
    procedure UpdateButtons;
    procedure UpdateTabScrollBar;
    procedure SnapPoint(var ax, ay: Integer);
    procedure FillSettings;
    function InstanceRect(ind: Integer): TRect;
    function TileRect(ind: Integer): TRect;
    procedure InitObjects;
    procedure DrawObjectImage;
    procedure InitDefaultBitmap;
    procedure ObjectMouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ObjectMouseMove(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ObjectMouseUp(Shift: TShiftState; X, Y: Integer);
    procedure InitTiles;
    procedure DrawTileImage;
    procedure CreateTileBitmap;
    procedure InitLayers;
    procedure AddLayer(depth: Integer);
    procedure DeleteLayer(depth: Integer);
    procedure ChangeLayer(olddepth, newdepth: Integer);
    procedure TileMouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure TileMouseMove(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure TileMouseUp(Shift: TShiftState; X, Y: Integer);
    procedure InitBackgrounds;
    procedure FillBackground(ind: Integer);
    procedure StoreBackground;
    procedure InitViews;
    procedure FillView(ind: Integer);
    procedure StoreView;
    procedure FreeSpatialGrid;
    procedure CreateGrid;
    procedure BuildGrid;
    procedure DrawBackgrounds(bmp: TBitmap; fore: Boolean; const r: TRect);
    procedure DrawObjects(bmp: TBitmap; const r: TRect);
    procedure DrawGrid(bmp: TBitmap; const r: TRect);
    procedure DrawViews(bmp: TBitmap; const r: TRect);
    procedure DrawPart(const r: TRect);
    procedure DrawRoom;
    procedure ShowStatus(Shift: TShiftState; X, Y: Integer);
    procedure SetSize;
    procedure ZoomAt(imgX, imgY, WheelDelta: Integer);
    procedure MiniMapGoto(X, Y: Integer);
    procedure DrawMiniMap(redraw: Boolean);
  public
  end;

function Room_ShowForm(ind: Integer): TRoomForm;

implementation

uses
  BM32_Color, Editor_TransparencyForm,
  Sprite_Class, Sprite_Main, Background_Class, Background_Main,
  Object_Class, Object_Main, Room_Main,
  Maker_Form, Maker_Preferences, Maker_Images, Resource_Tree,
  Support_ValuesDialog, Support_File, Action_Code;

{$R *.lfm}

function Room_ShowForm(ind: Integer): TRoomForm;
var
  frm: TRoomForm;
  ed: REditInfo;
  maxw, maxh: Integer;
begin
  frm := TRoomForm.Create(Application);
  if not pref_advanced then
  begin
    frm.TabViews.PageControl := frm.HiddenPages;
    frm.TabTiles.PageControl := frm.HiddenPages;
  end;
  frm.PersistentCheck.Visible := pref_advanced;
  frm.CodeBtn.Visible := pref_advanced;
  frm.OnMouseWheel := frm.FormMouseWheel;
  frm.DoubleBuffered := True;
  if ImagesForm <> nil then
    frm.ToolBar1.Images := ImagesForm.ToolbarImages;

  frm.theroom := Room_Data(ind);
  frm.zoom := 1.0;
  frm.depthbuckets := nil;
  frm.renderitems := nil;
  frm.gridcells := nil;
  frm.backbitmap := nil;
  frm.transpbitmap := nil;
  frm.defaultbm32 := nil;
  frm.tilebmp := nil;
  frm.undoroom := nil;
  frm.InitDefaultBitmap;

  frm.showobjects := True;
  frm.showtiles := True;
  frm.showbackgrounds := True;
  frm.showforegrounds := True;
  frm.showviews := False;
  frm.showcodetooltip := True;
  frm.shownosprites := True;
  frm.showinvisible := True;
  frm.showgrid := pref_roomgriddefault;
  frm.highlightcode := False;

  frm.roomind := ind;
  frm.origroom := CRoom.Create;
  frm.origroom.Assign(frm.theroom);
  frm.origname := Room_Name(ind);
  frm.ischanged := False;
  frm.renderstamp := 0;

  frm.FillSettings;
  frm.InitObjects;
  frm.InitTiles;
  frm.InitBackgrounds;
  frm.InitViews;

  frm.gridcellw := 32;
  frm.gridcellh := 32;
  frm.renderstamp := 0;
  frm.CreateGrid;
  frm.BuildGrid;

  frm.popupx := -100;
  frm.popupy := -100;
  frm.inpopup := False;
  frm.xscroll := 0;
  frm.yscroll := 0;
  frm.firstdraw := True;
  frm.nozoomupdate := False;
  frm.panning := False;
  frm.popupopen := False;
  frm.minimapdrag := False;
  frm.minimaprect := Rect(0, 0, 0, 0);

  frm.Panel2.Visible := pref_roomminimap;
  frm.Splitter3.Visible := pref_roomminimap;

  frm.SetSize;
  frm.delunder := False;

  if pref_rememberroomsettings and (frm.theroom <> nil) and frm.theroom.editor.remember then
  begin
    ed := frm.theroom.editor;
    if ed.width > 0 then
      frm.Width := ed.width;
    if ed.height > 0 then
      frm.Height := ed.height;
    frm.showgrid := ed.showgrid;
    frm.showobjects := ed.showobjects;
    frm.showtiles := ed.showtiles;
    frm.showbackgrounds := ed.showbackgrounds;
    frm.showforegrounds := ed.showforegrounds;
    frm.showviews := ed.showviews;
    frm.delunder := ed.deleteunderlying;
    frm.UnderlyingObjCheck.Checked := frm.delunder;
    frm.delundertile := ed.deleteunderlyingtiles;
    frm.DeleteUnderlyingTileCheck.Checked := frm.delundertile;
    if (ed.tab >= 0) and (ed.tab < frm.TabPages.PageCount) then
      frm.TabPages.ActivePageIndex := ed.tab;
    frm.xscroll := ed.xscroll;
    frm.yscroll := ed.yscroll;
    if ed.maximized then
      frm.WindowState := wsMaximized
    else
      frm.WindowState := wsNormal;
  end;

  if (frm.WindowState = wsNormal) and (MainForm <> nil) then
  begin
    maxw := MainForm.ClientWidth - MainForm.ResourceTree.Width - 30;
    maxh := MainForm.ClientHeight - MainForm.ResourceTree.Top - 30;
    if (maxw > 400) and (frm.Left + frm.Width > maxw) then
      frm.Width := Max(400, maxw - frm.Left - 20);
    if (maxh > 368) and (frm.Top + frm.Height > maxh) then
      frm.Height := Max(368, maxh - frm.Top - 80);
    MainForm.CorrectMDIPosition(frm);
  end;

  frm.TabPagesChange(frm.TabPages);
  frm.UpdateTabScrollBar;
  frm.DrawMiniMap(True);
  Result := frm;
end;

{ TRoomForm }

procedure TRoomForm.Undo_Save;
begin
  if undoroom = nil then
    undoroom := CRoom.Create;
  if theroom <> nil then
    undoroom.Assign(theroom);
end;

procedure TRoomForm.Undo_Do;
var
  tmp: CRoom;
begin
  if (undoroom <> nil) and (theroom <> nil) then
  begin
    tmp := CRoom.Create;
    tmp.Assign(theroom);
    theroom.Assign(undoroom);
    undoroom.Free;
    undoroom := tmp;
  end;
end;

procedure TRoomForm.UpdateButtons;
begin
  SortXBtn.Visible := pref_advanced;
  SortYBtn.Visible := pref_advanced;
  LockAllBtn.Visible := pref_advanced;
  UnlockAllBtn.Visible := pref_advanced;
  IsometricBtn.Visible := pref_advanced;

  ClearBtn.Enabled := False;
  ShiftBtn.Enabled := False;
  SortXBtn.Enabled := False;
  SortYBtn.Enabled := False;
  LockAllBtn.Enabled := False;
  UnlockAllBtn.Enabled := False;

  if TabPages.ActivePage = TabObjects then
  begin
    ClearBtn.Enabled := True;
    ClearBtn.Hint := 'Clear all instances from the room';
    ShiftBtn.Enabled := True;
    ShiftBtn.Hint := 'Shift all instances by a given amount';
    SortXBtn.Enabled := True;
    SortXBtn.Hint := 'Sort all instances by x-coordinate';
    SortYBtn.Enabled := True;
    SortYBtn.Hint := 'Sort all instances by y-coordinate';
    LockAllBtn.Enabled := True;
    LockAllBtn.Hint := 'Lock all instances';
    UnlockAllBtn.Enabled := True;
    UnlockAllBtn.Hint := 'Unlock all instances';
  end
  else if TabPages.ActivePage = TabTiles then
  begin
    ClearBtn.Enabled := True;
    ClearBtn.Hint := 'Clear all tiles in the current layer';
    ShiftBtn.Enabled := True;
    ShiftBtn.Hint := 'Shift all tiles in the current layer by a given amount';
    SortXBtn.Enabled := True;
    SortXBtn.Hint := 'Sort all tiles in the current layer by x-coordinate';
    SortYBtn.Enabled := True;
    SortYBtn.Hint := 'Sort all tiles in the current layer by y-coordinate';
    LockAllBtn.Enabled := True;
    LockAllBtn.Hint := 'Lock all tiles in the current layer';
    UnlockAllBtn.Enabled := True;
    UnlockAllBtn.Hint := 'Unlock all tiles in the current layer';
  end;

  if theroom <> nil then
  begin
    HSnapValue.Value := theroom.snapx;
    VSnapValue.Value := theroom.snapy;
    IsometricBtn.Down := theroom.isometric;
  end;
  GridBtn.Down := showgrid;
  ShowObjects1.Checked := showobjects;
  ShowTiles1.Checked := showtiles;
  ShowBackgrounds1.Checked := showbackgrounds;
  ShowForegrounds1.Checked := showforegrounds;
  ShowViews1.Checked := showviews;
  ShowInvisible1.Checked := showinvisible;
  ShowCreationCodeToolTip1.Checked := showcodetooltip;
  ShowObjectswithnosprites1.Checked := shownosprites;
end;

procedure TRoomForm.SnapPoint(var ax, ay: Integer);
var
  sx, sy: Integer;
  fx, fy: Double;
begin
  if theroom = nil then
    Exit;
  if theroom.snapx <= 0 then
    theroom.snapx := 1;
  if theroom.snapy <= 0 then
    theroom.snapy := 1;

  if theroom.isometric then
  begin
    sx := (ax div theroom.snapx) * theroom.snapx;
    sy := (ay div theroom.snapy) * theroom.snapy;
    fx := (ax - sx) / theroom.snapx - 0.5;
    fy := (ay - sy) / theroom.snapy - 0.5;
    if (fx < 0.0) and (Abs(fx) + Abs(fy) > 0.5) then
      sx := sx - (theroom.snapx div 2);
    if (fx > 0.0) and (Abs(fx) + Abs(fy) > 0.5) then
      sx := sx + (theroom.snapx div 2);
    if (fy < 0.0) and (Abs(fx) + Abs(fy) > 0.5) then
      sy := sy - (theroom.snapy div 2);
    if (fy > 0.0) and (Abs(fx) + Abs(fy) > 0.5) then
      sy := sy + (theroom.snapy div 2);
    ax := sx;
    ay := sy;
  end
  else
  begin
    ax := (ax div theroom.snapx) * theroom.snapx;
    ay := (ay div theroom.snapy) * theroom.snapy;
  end;
end;

procedure TRoomForm.UndoBtnClick(Sender: TObject);
begin
  Undo_Do;
  BuildGrid;
  DrawRoom;
end;

procedure TRoomForm.ClearBtnClick(Sender: TObject);
begin
  Undo_Save;
  if TabPages.ActivePage = TabObjects then
  begin
    if MessageDlg('Are you sure you want to delete all object instances?',
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
    Undo_Save;
    theroom.DeleteAll;
  end
  else if TabPages.ActivePage = TabTiles then
  begin
    if MessageDlg('Are you sure you want to delete all tiles in the current layer?',
      mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
      Exit;
    Undo_Save;
    theroom.DeleteAllTiles(curlayer);
  end
  else
    Exit;

  BuildGrid;
  DrawRoom;
  Room_SetChanged(roomind);
  ischanged := True;
end;

procedure TRoomForm.ClearViewBackgroundClick(Sender: TObject);
begin
  if ClearViewBackground.Checked <> theroom.clearviewbackground then
  begin
    theroom.clearviewbackground := ClearViewBackground.Checked;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ShiftBtnClick(Sender: TObject);
var
  dx, dy: Integer;
begin
  dx := theroom.snapx;
  dy := theroom.snapy;
  if TabPages.ActivePage = TabObjects then
  begin
    if not Query2Values('Shifting all instances', 'Horizontal:', dx, 'Vertical:', dy,
      -999999, 999999, -999999, 999999) then
      Exit;
    Undo_Save;
    theroom.Shift(dx, dy);
  end
  else if TabPages.ActivePage = TabTiles then
  begin
    if not Query2Values('Shifting all tiles in the layer', 'Horizontal:', dx, 'Vertical:', dy,
      -999999, 999999, -999999, 999999) then
      Exit;
    Undo_Save;
    theroom.ShiftTiles(dx, dy, curlayer);
  end
  else
    Exit;

  BuildGrid;
  DrawRoom;
  Room_SetChanged(roomind);
  ischanged := True;
end;

procedure TRoomForm.SortXBtnClick(Sender: TObject);
begin
  if TabPages.ActivePage = TabObjects then
  begin
    Undo_Save;
    theroom.SortInstances(1);
  end;
  if TabPages.ActivePage = TabTiles then
  begin
    Undo_Save;
    theroom.SortTiles(1, curlayer);
  end;
  Room_SetChanged(roomind);
  ischanged := True;
  BuildGrid;
  DrawRoom;
end;

procedure TRoomForm.SortYBtnClick(Sender: TObject);
begin
  if TabPages.ActivePage = TabObjects then
  begin
    Undo_Save;
    theroom.SortInstances(2);
  end;
  if TabPages.ActivePage = TabTiles then
  begin
    Undo_Save;
    theroom.SortTiles(2, curlayer);
  end;
  Room_SetChanged(roomind);
  ischanged := True;
  BuildGrid;
  DrawRoom;
end;

procedure TRoomForm.LockAllBtnClick(Sender: TObject);
begin
  if TabPages.ActivePage = TabObjects then
  begin
    Undo_Save;
    theroom.Lock(True);
  end;
  if TabPages.ActivePage = TabTiles then
  begin
    Undo_Save;
    theroom.LockTiles(True, curlayer);
  end;
  Room_SetChanged(roomind);
  ischanged := True;
end;

procedure TRoomForm.UnlockAllBtnClick(Sender: TObject);
begin
  if TabPages.ActivePage = TabObjects then
  begin
    Undo_Save;
    theroom.Lock(False);
  end;
  if TabPages.ActivePage = TabTiles then
  begin
    Undo_Save;
    theroom.LockTiles(False, curlayer);
  end;
  Room_SetChanged(roomind);
  ischanged := True;
end;

procedure TRoomForm.HSnapValueChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HSnapValue.Value <> theroom.snapx then
  begin
    theroom.snapx := HSnapValue.Value;
    Room_SetChanged(roomind);
    ischanged := True;
    if showgrid then
      DrawRoom;
  end;
end;

procedure TRoomForm.VSnapValueChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VSnapValue.Value <> theroom.snapy then
  begin
    theroom.snapy := VSnapValue.Value;
    Room_SetChanged(roomind);
    ischanged := True;
    if showgrid then
      DrawRoom;
  end;
end;

procedure TRoomForm.GridBtnClick(Sender: TObject);
begin
  showgrid := GridBtn.Down;
  DrawRoom;
end;

procedure TRoomForm.IsometricBtnClick(Sender: TObject);
begin
  theroom.isometric := IsometricBtn.Down;
  DrawRoom;
end;

procedure TRoomForm.ShowGrid1Click(Sender: TObject);
var
  mi: TMenuItem;
begin
  mi := Sender as TMenuItem;
  mi.Checked := not mi.Checked;
  case mi.Tag of
    0: showobjects := mi.Checked;
    1: showtiles := mi.Checked;
    3: showbackgrounds := mi.Checked;
    4: showforegrounds := mi.Checked;
    5: showviews := mi.Checked;
    6: showinvisible := mi.Checked;
    7: showcodetooltip := mi.Checked;
    8: shownosprites := mi.Checked;
  end;
  DrawMiniMap(True);
  DrawRoom;
end;

procedure TRoomForm.FillSettings;
begin
  NameEdit.Text := Room_Name(roomind);
  Caption := 'Room Properties: ' + NameEdit.Text;
  RoomCaption.Text := theroom.caption;
  WidthValue.Value := theroom.width;
  HeightValue.Value := theroom.height;
  SpeedValue.Value := theroom.speed;
  PersistentCheck.Checked := theroom.persistent;
end;

procedure TRoomForm.NameEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if NameEdit.Text <> Room_Name(roomind) then
  begin
    Caption := 'Room Properties: ' + NameEdit.Text;
    Room_SetName(roomind, NameEdit.Text);
    ResourceTree_Repaint;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.RoomCaptionChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if RoomCaption.Text <> theroom.caption then
  begin
    theroom.caption := RoomCaption.Text;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.WidthValueChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if WidthValue.Value <> theroom.width then
  begin
    theroom.width := WidthValue.Value;
    theroom.CalcExtents;
    SetSize;
    CreateGrid;
    BuildGrid;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HeightValueChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HeightValue.Value <> theroom.height then
  begin
    theroom.height := HeightValue.Value;
    theroom.CalcExtents;
    SetSize;
    CreateGrid;
    BuildGrid;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.SpeedValueChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if SpeedValue.Value <> theroom.speed then
  begin
    theroom.speed := SpeedValue.Value;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.Splitter3Moved(Sender: TObject);
begin
  UpdateTabScrollBar;
  DrawMiniMap(True);
end;

procedure TRoomForm.UpdateTabScrollBar;
var
  clientH, rangeH, newPage: Integer;
begin
  if ScrollBox3 = nil then
    Exit;
  rangeH := ScrollBox3.VertScrollBar.Range;
  if rangeH < 1 then
    Exit;
  clientH := ScrollBox3.ClientHeight;
  if clientH < 1 then
    clientH := 1;
  newPage := Min(rangeH, clientH);
  if ScrollBox3.VertScrollBar.Page <> newPage then
    ScrollBox3.VertScrollBar.Page := newPage;
end;

procedure TRoomForm.ScrollBox3Resize(Sender: TObject);
begin
  UpdateTabScrollBar;
end;

procedure TRoomForm.PersistentCheckClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if PersistentCheck.Checked <> theroom.persistent then
  begin
    theroom.persistent := PersistentCheck.Checked;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.CodeBtnClick(Sender: TObject);
var
  str: string;
  who: Integer;
begin
  str := theroom.code;
  who := 0;
  if (not pref_codeeditorinternal) and (pref_codeeditor <> '') and FileExists(pref_codeeditor) then
  begin
    if MainForm <> nil then
      MainForm.Hide;
    str := File_EditExternal(str, pref_codeeditor);
    if MainForm <> nil then
      MainForm.Show;
    theroom.code := str;
    Room_SetChanged(roomind);
    ischanged := True;
  end
  else if Action_ShowCodeForm(str, who, 'Room Creation Code', True, False) then
  begin
    theroom.code := str;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

function TRoomForm.InstanceRect(ind: Integer): TRect;
var
  inst: RInstance;
  obj: CObject;
  spr: CSprite;
begin
  Result := Bounds(0, 0, 0, 0);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    obj := Object_Data(inst.obj_index);
    if obj <> nil then
    begin
      spr := Sprite_Data(obj.sprite_index);
      if spr <> nil then
        Result := Rect(
          inst.x - spr.xorigin,
          inst.y - spr.yorigin,
          inst.x - spr.xorigin + spr.width,
          inst.y - spr.yorigin + spr.height)
      else
        Result := Rect(inst.x, inst.y, inst.x + 16, inst.y + 16);
    end;
  end;
end;

procedure TRoomForm.InitObjects;
var
  i: Integer;
begin
  curobj := -1;
  for i := 0 to Object_Number - 1 do
    if Object_Exists(i) then
      curobj := i;
  if curobj = -1 then
    ObjectName.Caption := '<undefined>'
  else
    ObjectName.Caption := Object_Name(curobj);
  curinst := -1;
  delunder := False;
  DrawObjectImage;
end;

procedure TRoomForm.DrawObjectImage;
var
  obj: CObject;
  spr: CSprite;
  bm32: TBitmap32;
  bmp: TBitmap;
  ox, oy: Integer;
begin
  spr := nil;
  if (curobj >= 0) and Object_Exists(curobj) then
  begin
    obj := Object_Data(curobj);
    if obj <> nil then
      spr := Sprite_Data(obj.sprite_index);
  end;
  ObjectImage.Visible := False;
  if spr <> nil then
  begin
    if spr.number > 0 then
    begin
      bm32 := CreateTransparencyBitmap32(spr.width, spr.height);
      try
        bm32.Draw(0, 0, spr.GetImage(0), bmBlend);
        bmp := bm32.CreateBitmap;
        try
          ObjectImage.Picture.Bitmap.PixelFormat := pf24bit;
          ObjectImage.Picture.Bitmap.SetSize(bmp.Width, bmp.Height);
          ObjectImage.Picture.Bitmap.Canvas.Changing;
          Windows.BitBlt(ObjectImage.Picture.Bitmap.Canvas.Handle, 0, 0, bmp.Width, bmp.Height,
            bmp.Canvas.Handle, 0, 0, SRCCOPY);
          ObjectImage.Picture.Bitmap.Canvas.Changed;
          ObjectImage.Visible := True;
        finally
          bmp.Free;
        end;
      finally
        bm32.Free;
      end;

      ox := spr.xorigin;
      oy := spr.yorigin;
      ObjectImage.Picture.Bitmap.Canvas.Pen.Color := clWhite;
      ObjectImage.Picture.Bitmap.Canvas.Pen.Mode := pmXor;
      ObjectImage.Picture.Bitmap.Canvas.Pen.Width := 1;
      ObjectImage.Picture.Bitmap.Canvas.MoveTo(ox - 32, oy);
      ObjectImage.Picture.Bitmap.Canvas.LineTo(ox + 32, oy);
      ObjectImage.Picture.Bitmap.Canvas.MoveTo(ox, oy - 32);
      ObjectImage.Picture.Bitmap.Canvas.LineTo(ox, oy + 32);
    end;
  end;
end;

procedure TRoomForm.InitDefaultBitmap;
var
  src: TBitmap;
  x, y, w, h: Integer;
  tc, px: TColor32;
begin
  FreeAndNil(defaultbm32);
  if (DefaultImage = nil) or (DefaultImage.Picture.Bitmap = nil) then
    Exit;
  src := DefaultImage.Picture.Bitmap;
  w := src.Width;
  h := src.Height;
  if (w <= 0) or (h <= 0) then
    Exit;
  defaultbm32 := TBitmap32.Create(w, h);
  tc := ColorToColor32(src.Canvas.Pixels[0, h - 1], 255);
  for y := 0 to h - 1 do
    for x := 0 to w - 1 do
    begin
      px := ColorToColor32(src.Canvas.Pixels[x, y], 255);
      if (px.r = tc.r) and (px.g = tc.g) and (px.b = tc.b) then
        defaultbm32.Data[y * w + x] := c32Transparent
      else
        defaultbm32.Data[y * w + x] := px;
    end;
end;

procedure TRoomForm.ObjectNameClick(Sender: TObject);
var
  res: Integer;
begin
  if inpopup then
    Exit;
  inpopup := True;
  try
    res := ResourceTree_ShowPopupMenu(1, '');
  finally
    inpopup := False;
  end;
  if res >= 0 then
  begin
    curobj := res;
    DrawObjectImage;
    if curobj <> -100 then
    begin
      if curobj = -1 then
        ObjectName.Caption := '<undefined>'
      else
        ObjectName.Caption := Object_Name(curobj);
    end;
  end;
end;

procedure TRoomForm.UnderlyingObjCheckClick(Sender: TObject);
begin
  delunder := UnderlyingObjCheck.Checked;
end;

procedure TRoomForm.ObjectPopupPopup(Sender: TObject);
var
  ind: Integer;
  inst: RInstance;
  locked: Boolean;
begin
  popupopen := True;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    locked := inst.locked;
    ObjectLock1.Checked := locked;
    ObjectLock1.Visible := pref_advanced;
    ObjectDelete1.Enabled := not locked;
    ObjectDeleteAll1.Enabled := not locked;
    ChangePosition1.Enabled := not locked;
    SnaptoGrid1.Enabled := not locked;
    ObjectSendtoBack1.Enabled := not locked;
    ObjectBringtoFront1.Enabled := not locked;
    ObjectCreationCode1.Visible := pref_advanced;
    Undo_Save;
  end;
end;

procedure TRoomForm.ObjectDelete1Click(Sender: TObject);
var
  ind: Integer;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    if not theroom.instances[ind].locked then
    begin
      theroom.Delete(ind);
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.ObjectDeleteAll1Click(Sender: TObject);
var
  ind: Integer;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    while ind >= 0 do
    begin
      if theroom.instances[ind].locked then
        Break;
      theroom.Delete(ind);
      Room_SetChanged(roomind);
      ischanged := True;
      ind := theroom.TopInstanceAt(popupx, popupy);
    end;
    BuildGrid;
    DrawRoom;
  end;
end;

procedure TRoomForm.ChangePosition1Click(Sender: TObject);
var
  ind: Integer;
  inst: RInstance;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    if not inst.locked then
    begin
      if Query2Values('Position for Instance', 'X:', inst.x, 'Y:', inst.y,
        -999999, 999999, -999999, 999999) then
      begin
        theroom.instances[ind] := inst;
        theroom.CalcExtents;
        BuildGrid;
        DrawRoom;
        Room_SetChanged(roomind);
        ischanged := True;
      end;
    end;
  end;
end;

procedure TRoomForm.SnaptoGrid1Click(Sender: TObject);
var
  ind: Integer;
  inst: RInstance;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    if not inst.locked then
    begin
      SnapPoint(inst.x, inst.y);
      theroom.instances[ind] := inst;
      theroom.CalcExtents;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.ObjectSendtoBack1Click(Sender: TObject);
var
  ind: Integer;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    if not theroom.instances[ind].locked then
    begin
      theroom.SendToBack(ind);
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.ObjectBringtoFront1Click(Sender: TObject);
var
  ind: Integer;
begin
  popupopen := False;
  ind := theroom.BottomInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    if not theroom.instances[ind].locked then
    begin
      theroom.BringToFront(ind);
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.ObjectLock1Click(Sender: TObject);
var
  ind: Integer;
  inst: RInstance;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    inst.locked := not inst.locked;
    theroom.instances[ind] := inst;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ObjectCreationCode1Click(Sender: TObject);
var
  ind, who: Integer;
  inst: RInstance;
  str: string;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    str := inst.code;
    who := 0;
    if (not pref_codeeditorinternal) and (pref_codeeditor <> '') and FileExists(pref_codeeditor) then
    begin
      if MainForm <> nil then
        MainForm.Hide;
      str := File_EditExternal(str, pref_codeeditor);
      if MainForm <> nil then
        MainForm.Show;
    end
    else
    begin
      if not Action_ShowCodeForm(str, who,
        'Instance Creation Code for Instance of ' + Object_Name(inst.obj_index),
        True, False) then
        Exit;
    end;
    str := Trim(str);
    if str <> inst.code then
    begin
      inst.code := str;
      theroom.instances[ind] := inst;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.EditObject1Click(Sender: TObject);
var
  ind: Integer;
  inst: RInstance;
begin
  popupopen := False;
  ind := theroom.TopInstanceAt(popupx, popupy);
  if (ind >= 0) and (ind < theroom.instnumb) then
  begin
    inst := theroom.instances[ind];
    Object_EditProperties(inst.obj_index);
  end;
end;

procedure TRoomForm.ObjectMouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind: Integer;
  inst: RInstance;
  pt: TPoint;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);

  if Button = mbLeft then
  begin
    if popupopen then
    begin
      popupopen := False;
    end
    else if ssCtrl in Shift then
    begin
      ind := theroom.TopInstanceAt(rx, ry);
      if ind < 0 then
        Exit;
      Undo_Save;
      inst := theroom.instances[ind];
      dragdx := inst.x - rx;
      dragdy := inst.y - ry;
      if inst.locked then
        curinst := -1
      else
        curinst := inst.id;
    end
    else if curobj >= 0 then
    begin
      Undo_Save;
      if not (ssAlt in Shift) then
        SnapPoint(rx, ry);
      if delunder and (ssShift in Shift) then
      begin
        popupx := rx;
        popupy := ry;
        ObjectDeleteAll1Click(nil);
      end;
      ind := theroom.Add(rx, ry, curobj);
      curinst := theroom.instances[ind].id;
      dragdx := 0;
      dragdy := 0;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;

  if Button = mbRight then
  begin
    if ssCtrl in Shift then
    begin
      popupx := rx;
      popupy := ry;
      ObjectDelete1Click(nil);
    end
    else
    begin
      Undo_Save;
      popupx := rx;
      popupy := ry;
      if ssShift in Shift then
      begin
        ObjectDeleteAll1Click(nil);
      end
      else
      begin
        if theroom.TopInstanceAt(rx, ry) >= 0 then
        begin
          pt := Mouse.CursorPos;
          ObjectPopup.Popup(pt.X, pt.Y);
        end;
      end;
    end;
  end;
end;

procedure TRoomForm.ObjectMouseMove(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind: Integer;
  inst: RInstance;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);

  if Button = mbLeft then
  begin
    if (ssShift in Shift) and (curobj >= 0) and not (ssCtrl in Shift) then
    begin
      ind := theroom.Find(curinst);
      if not (ssAlt in Shift) then
        SnapPoint(rx, ry);
      if (ind < 0) or (ind <> theroom.TopInstanceAt(rx, ry)) then
      begin
        if delunder then
        begin
          popupx := rx;
          popupy := ry;
          ObjectDeleteAll1Click(nil);
        end;
        ind := theroom.Add(rx, ry, curobj);
        curinst := theroom.instances[ind].id;
        BuildGrid;
        DrawRoom;
        Room_SetChanged(roomind);
        ischanged := True;
      end;
    end
    else
    begin
      ind := theroom.Find(curinst);
      if ind < 0 then
        Exit;
      if ssAlt in Shift then
      begin
        rx := rx + dragdx;
        ry := ry + dragdy;
      end
      else
        SnapPoint(rx, ry);
      inst := theroom.instances[ind];
      inst.x := rx;
      inst.y := ry;
      theroom.instances[ind] := inst;
      theroom.CalcExtents;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;

  if Button = mbRight then
  begin
    popupx := rx;
    popupy := ry;
    if ssShift in Shift then
      ObjectDeleteAll1Click(nil)
    else if ssCtrl in Shift then
      ObjectDelete1Click(nil);
  end;
end;

procedure TRoomForm.ObjectMouseUp(Shift: TShiftState; X, Y: Integer);
var
  ind, savex: Integer;
  inst: RInstance;
begin
  ind := theroom.Find(curinst);
  if delunder and (ind >= 0) then
  begin
    inst := theroom.instances[ind];
    savex := inst.x;
    inst.x := -10000000;
    theroom.instances[ind] := inst;
    inst.x := savex;
    if not (ssAlt in Shift) then
      SnapPoint(X, Y);
    popupx := X;
    popupy := Y;
    ObjectDeleteAll1Click(nil);
    ind := theroom.Find(curinst);
    if ind >= 0 then
      theroom.instances[ind] := inst;
    theroom.CalcExtents;
    BuildGrid;
    DrawRoom;
  end;
  curinst := -1;
end;

function TRoomForm.TileRect(ind: Integer): TRect;
var
  t: RTile;
begin
  Result := Bounds(0, 0, 0, 0);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    t := theroom.tiles[ind];
    Result := Rect(t.x, t.y, t.x + t.w, t.y + t.h);
  end;
end;

procedure TRoomForm.InitTiles;
var
  i: Integer;
begin
  delundertile := True;
  tilew := 16;
  tileh := 16;
  tilehoff := 0;
  tilevoff := 0;
  tilehsep := 0;
  tilevsep := 0;
  selx := 0;
  sely := 0;
  selw := 16;
  selh := 16;
  curtile := -1;
  curtileset := -1;
  for i := 0 to Background_Number - 1 do
    if Background_Exists(i) then
      curtileset := i;
  if curtileset >= 0 then
    TileSetName.Caption := Background_Name(curtileset)
  else
    TileSetName.Caption := '<undefined>';
  tilebmp := nil;
  CreateTileBitmap;
  DrawTileImage;
  InitLayers;
end;

procedure TRoomForm.DrawTileImage;
begin
  if tilebmp = nil then
  begin
    TileImage.Visible := False;
    Exit;
  end;
  if (TileImage.Picture.Bitmap.PixelFormat <> pf24bit) or
     (TileImage.Picture.Bitmap.Width <> tilebmp.Width) or
     (TileImage.Picture.Bitmap.Height <> tilebmp.Height) then
  begin
    TileImage.Picture.Bitmap.PixelFormat := pf24bit;
    TileImage.Picture.Bitmap.SetSize(tilebmp.Width, tilebmp.Height);
  end;
  TileImage.Picture.Bitmap.Canvas.Changing;
  Windows.BitBlt(TileImage.Picture.Bitmap.Canvas.Handle, 0, 0, tilebmp.Width, tilebmp.Height,
    tilebmp.Canvas.Handle, 0, 0, SRCCOPY);
  TileImage.Picture.Bitmap.Canvas.Changed;
  TileImage.Picture.Bitmap.Canvas.Pen.Color := clWhite;
  TileImage.Picture.Bitmap.Canvas.Pen.Mode := pmXor;
  TileImage.Picture.Bitmap.Canvas.Pen.Width := 3;
  TileImage.Picture.Bitmap.Canvas.Brush.Style := bsClear;
  TileImage.Picture.Bitmap.Canvas.Rectangle(selx - 1, sely - 1, selx + selw + 1, sely + selh + 1);
  TileImage.Visible := True;
  TileImage.Refresh;
end;

procedure TRoomForm.CreateTileBitmap;
var
  bg: CBackground;
  bm32: TBitmap32;
  tmp: TBitmap;
begin
  if tilebmp <> nil then
  begin
    tilebmp.Free;
    tilebmp := nil;
  end;
  if (curtileset >= 0) and Background_Exists(curtileset) then
  begin
    bg := Background_Data(curtileset);
    if bg <> nil then
    begin
      if bg.tileset then
      begin
        tilew := bg.tilewidth;
        tileh := bg.tileheight;
        tilehoff := bg.tilehoff;
        tilevoff := bg.tilevoff;
        tilehsep := bg.tilehsep;
        tilevsep := bg.tilevsep;
      end
      else
      begin
        tilew := bg.width;
        tileh := bg.height;
        tilehoff := 0;
        tilevoff := 0;
        tilehsep := 0;
        tilevsep := 0;
      end;
      if tilew < 1 then tilew := 16;
      if tileh < 1 then tileh := 16;
      selw := tilew;
      selh := tileh;
      if (bg.width > 0) and (bg.height > 0) then
      begin
        bm32 := CreateTransparencyBitmap32(bg.width, bg.height);
        try
          bm32.Draw(0, 0, bg.image, bmBlend);
          tmp := bm32.CreateBitmap;
          try
            tilebmp := TBitmap.Create;
            tilebmp.PixelFormat := pf24bit;
            tilebmp.SetSize(tmp.Width, tmp.Height);
            tilebmp.Canvas.Changing;
            Windows.BitBlt(tilebmp.Canvas.Handle, 0, 0, tmp.Width, tmp.Height,
              tmp.Canvas.Handle, 0, 0, SRCCOPY);
            tilebmp.Canvas.Changed;
          finally
            tmp.Free;
          end;
        finally
          bm32.Free;
        end;
        if tilebmp <> nil then
          TileImage.Picture.Assign(tilebmp);
      end;
    end;
  end;
end;

procedure TRoomForm.TileImageMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ox, oy, w, h, stepx, stepy: Integer;
begin
  if not (ssLeft in Shift) then
    Exit;
  if (ssAlt in Shift) or (ssShift in Shift) or (ssCtrl in Shift) then
  begin
    if ssCtrl in Shift then
    begin
      ox := 0;
      oy := 0;
      w := Max(1, theroom.snapx);
      h := Max(1, theroom.snapy);
    end
    else if ssAlt in Shift then
    begin
      ox := 0;
      oy := 0;
      w := 1;
      h := 1;
    end
    else
    begin
      ox := tilehoff;
      oy := tilevoff;
      w := Max(1, tilew);
      h := Max(1, tileh);
    end;
    selx := ox + ((X - ox) div w) * w;
    sely := oy + ((Y - oy) div h) * h;
    selw := w;
    selh := h;
    DrawTileImage;
  end
  else
  begin
    stepx := Max(1, tilew + tilehsep);
    stepy := Max(1, tileh + tilevsep);
    selx := tilehoff + ((X - tilehoff) div stepx) * stepx;
    sely := tilevoff + ((Y - tilevoff) div stepy) * stepy;
    selw := tilew;
    selh := tileh;
    DrawTileImage;
  end;
end;

procedure TRoomForm.TileImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  w, h, stepx, stepy: Integer;
begin
  if not (ssLeft in Shift) then
    Exit;
  if (ssAlt in Shift) or (ssShift in Shift) or (ssCtrl in Shift) then
  begin
    if ssCtrl in Shift then
    begin
      w := Max(1, theroom.snapx);
      h := Max(1, theroom.snapy);
    end
    else if ssAlt in Shift then
    begin
      w := 1;
      h := 1;
    end
    else
    begin
      w := Max(1, tilew);
      h := Max(1, tileh);
    end;
    if X <= selx + w then
      selw := w
    else
      selw := (((X - selx) div w) + 1) * w;
    if Y <= sely + h then
      selh := h
    else
      selh := (((Y - sely) div h) + 1) * h;
    DrawTileImage;
  end
  else
  begin
    stepx := Max(1, tilew + tilehsep);
    stepy := Max(1, tileh + tilevsep);
    selx := tilehoff + ((X - tilehoff) div stepx) * stepx;
    sely := tilevoff + ((Y - tilevoff) div stepy) * stepy;
    selw := tilew;
    selh := tileh;
    DrawTileImage;
  end;
end;

procedure TRoomForm.TileSetNameClick(Sender: TObject);
var
  res: Integer;
begin
  res := ResourceTree_ShowPopupMenu(6, '');
  if res >= -1 then
  begin
    curtileset := res;
    CreateTileBitmap;
    DrawTileImage;
    if curtileset >= 0 then
      TileSetName.Caption := Background_Name(curtileset)
    else
      TileSetName.Caption := '<undefined>';
  end;
end;

procedure TRoomForm.DeleteUnderlyingTileCheckClick(Sender: TObject);
begin
  delundertile := DeleteUnderlyingTileCheck.Checked;
end;

procedure TRoomForm.InitLayers;
var
  i, j, d: Integer;
  found: Boolean;
begin
  layernumb := 0;
  theroom.SortTiles(0, 0);
  for i := 0 to theroom.tilenumb - 1 do
  begin
    d := theroom.tiles[i].depth;
    found := False;
    for j := 0 to layernumb - 1 do
      if layers[j] = d then
      begin
        found := True;
        Break;
      end;
    if (not found) and (layernumb < 1000) then
    begin
      layers[layernumb] := d;
      Inc(layernumb);
    end;
  end;
  if layernumb = 0 then
  begin
    layernumb := 1;
    layers[0] := 1000000;
  end;
  LayerList.Items.Clear;
  for i := 0 to layernumb - 1 do
    LayerList.Items.Add('Layer ' + IntToStr(layers[i]));
  LayerList.ItemIndex := 0;
  curlayer := layers[0];
end;

procedure TRoomForm.AddLayer(depth: Integer);
var
  i, j: Integer;
begin
  i := 0;
  while (i < layernumb) and (layers[i] > depth) do
    Inc(i);
  if (i = layernumb) or (layers[i] <> depth) then
  begin
    if layernumb < 1000 then
    begin
      for j := layernumb - 1 downto i do
        layers[j + 1] := layers[j];
      layers[i] := depth;
      Inc(layernumb);
    end;
  end;
  LayerList.Items.Clear;
  for j := 0 to layernumb - 1 do
    LayerList.Items.Add('Layer ' + IntToStr(layers[j]));
  LayerList.ItemIndex := i;
  curlayer := depth;
end;

procedure TRoomForm.DeleteLayer(depth: Integer);
var
  i, j: Integer;
begin
  theroom.DeleteAllTiles(depth);
  i := 0;
  while (i < layernumb) and (layers[i] <> depth) do
    Inc(i);
  if i < layernumb then
  begin
    for j := i to layernumb - 2 do
      layers[j] := layers[j + 1];
    Dec(layernumb);
    if layernumb = 0 then
    begin
      layernumb := 1;
      layers[0] := 1000000;
    end;
    if i >= layernumb then
      i := layernumb - 1;
    curlayer := layers[i];
    LayerList.Items.Clear;
    for j := 0 to layernumb - 1 do
      LayerList.Items.Add('Layer ' + IntToStr(layers[j]));
    LayerList.ItemIndex := i;
  end;
end;

procedure TRoomForm.ChangeLayer(olddepth, newdepth: Integer);
var
  i, j: Integer;
  t: RTile;
begin
  for i := 0 to theroom.tilenumb - 1 do
  begin
    t := theroom.tiles[i];
    if t.depth = olddepth then
    begin
      t.depth := newdepth;
      theroom.tiles[i] := t;
    end;
  end;
  i := 0;
  while (i < layernumb) and (layers[i] <> olddepth) do
    Inc(i);
  if i < layernumb then
  begin
    for j := i to layernumb - 2 do
      layers[j] := layers[j + 1];
    Dec(layernumb);
    AddLayer(newdepth);
  end;
end;

procedure TRoomForm.LayerListChange(Sender: TObject);
begin
  if (LayerList.ItemIndex >= 0) and (LayerList.ItemIndex < layernumb) then
  begin
    curlayer := layers[LayerList.ItemIndex];
    DrawRoom;
  end;
end;

procedure TRoomForm.AddLayerBtnClick(Sender: TObject);
var
  d: Integer;
begin
  d := curlayer;
  if Query1Value('Add a new tile layer', 'Depth:', d, -99999999, 99999999) then
  begin
    AddLayer(d);
    DrawRoom;
  end;
end;

procedure TRoomForm.DeleteLayerBtnClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to delete this layer and all tiles in it?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    Undo_Save;
    DeleteLayer(curlayer);
    BuildGrid;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ChangeLayerBtnClick(Sender: TObject);
var
  d: Integer;
begin
  d := curlayer;
  if Query1Value('Change depth of tile layer', 'Depth:', d, -99999999, 99999999) then
  begin
    if d <> curlayer then
    begin
      Undo_Save;
      ChangeLayer(curlayer, d);
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.TilePopupPopup(Sender: TObject);
var
  ind: Integer;
  t: RTile;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    t := theroom.tiles[ind];
    TileLocked1.Checked := t.locked;
    TileLocked1.Visible := pref_advanced;
    Undo_Save;
  end;
end;

procedure TRoomForm.TileDelete1Click(Sender: TObject);
var
  ind: Integer;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    if not theroom.tiles[ind].locked then
    begin
      theroom.DeleteTile(ind);
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.TileDeleteAll1Click(Sender: TObject);
var
  ind: Integer;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    repeat
      ind := theroom.TopTileAt(popupx, popupy, curlayer);
      if (ind < 0) or (ind >= theroom.tilenumb) then
        Break;
      if theroom.tiles[ind].locked then
        Break;
      theroom.DeleteTile(ind);
      Room_SetChanged(roomind);
      ischanged := True;
    until ind < 0;
    BuildGrid;
    DrawRoom;
  end;
end;

procedure TRoomForm.TileChangePosition2Click(Sender: TObject);
var
  ind: Integer;
  t: RTile;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    t := theroom.tiles[ind];
    if not t.locked then
    begin
      if Query2Values('Position for Tile', 'X:', t.x, 'Y:', t.y,
        -999999, 999999, -999999, 999999) then
      begin
        theroom.tiles[ind] := t;
        theroom.CalcExtents;
        BuildGrid;
        DrawRoom;
        Room_SetChanged(roomind);
        ischanged := True;
      end;
    end;
  end;
end;

procedure TRoomForm.TileSnapToGrid1Click(Sender: TObject);
var
  ind: Integer;
  t: RTile;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    t := theroom.tiles[ind];
    if not t.locked then
    begin
      SnapPoint(t.x, t.y);
      theroom.tiles[ind] := t;
      theroom.CalcExtents;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;
end;

procedure TRoomForm.TileLocked1Click(Sender: TObject);
var
  ind: Integer;
  t: RTile;
begin
  ind := theroom.TopTileAt(popupx, popupy, curlayer);
  if (ind >= 0) and (ind < theroom.tilenumb) then
  begin
    t := theroom.tiles[ind];
    t.locked := not t.locked;
    theroom.tiles[ind] := t;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.TileMouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind: Integer;
  t: RTile;
  pt: TPoint;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);

  if Button = mbLeft then
  begin
    if ssCtrl in Shift then
    begin
      ind := theroom.TopTileAt(rx, ry, curlayer);
      if ind < 0 then
        Exit;
      Undo_Save;
      t := theroom.tiles[ind];
      dragdx := t.x - rx;
      dragdy := t.y - ry;
      if t.locked then
        curtile := -1
      else
        curtile := t.id;
    end
    else if curtileset >= 0 then
    begin
      Undo_Save;
      if not (ssAlt in Shift) then
        SnapPoint(rx, ry);
      if delundertile and (ssShift in Shift) then
      begin
        popupx := rx;
        popupy := ry;
        TileDeleteAll1Click(nil);
      end;
      t.x := rx;
      t.y := ry;
      t.back_index := curtileset;
      t.xoff := selx;
      t.yoff := sely;
      t.w := selw;
      t.h := selh;
      t.depth := curlayer;
      t.id := 0;
      t.locked := False;
      ind := theroom.AddTile(t);
      curtile := theroom.tiles[ind].id;
      dragdx := 0;
      dragdy := 0;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;

  if Button = mbRight then
  begin
    if ssCtrl in Shift then
    begin
      popupx := rx;
      popupy := ry;
      if theroom.TopTileAt(rx, ry, curlayer) >= 0 then
      begin
        pt := Mouse.CursorPos;
        TilePopup.Popup(pt.X, pt.Y);
      end;
    end
    else
    begin
      Undo_Save;
      popupx := rx;
      popupy := ry;
      if ssShift in Shift then
        TileDeleteAll1Click(nil)
      else
        TileDelete1Click(nil);
    end;
  end;
end;

procedure TRoomForm.TileMouseMove(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind: Integer;
  t: RTile;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);

  if Button = mbLeft then
  begin
    if (ssShift in Shift) and (curtileset >= 0) and not (ssCtrl in Shift) then
    begin
      ind := theroom.FindTile(curtile);
      if not (ssAlt in Shift) then
        SnapPoint(rx, ry);
      if (ind < 0) or (ind <> theroom.TopTileAt(rx, ry, curlayer)) then
      begin
        if delundertile then
        begin
          popupx := rx;
          popupy := ry;
          TileDeleteAll1Click(nil);
        end;
        t.x := rx;
        t.y := ry;
        t.back_index := curtileset;
        t.xoff := selx;
        t.yoff := sely;
        t.w := selw;
        t.h := selh;
        t.depth := curlayer;
        t.id := 0;
        t.locked := False;
        ind := theroom.AddTile(t);
        curtile := theroom.tiles[ind].id;
        BuildGrid;
        DrawRoom;
        Room_SetChanged(roomind);
        ischanged := True;
      end;
    end
    else
    begin
      ind := theroom.FindTile(curtile);
      if ind < 0 then
        Exit;
      if ssAlt in Shift then
      begin
        rx := rx + dragdx;
        ry := ry + dragdy;
      end
      else
        SnapPoint(rx, ry);
      t := theroom.tiles[ind];
      t.x := rx;
      t.y := ry;
      theroom.tiles[ind] := t;
      theroom.CalcExtents;
      BuildGrid;
      DrawRoom;
      Room_SetChanged(roomind);
      ischanged := True;
    end;
  end;

  if (Button = mbRight) and not (ssCtrl in Shift) then
  begin
    popupx := rx;
    popupy := ry;
    if ssShift in Shift then
      TileDeleteAll1Click(nil)
    else
      TileDelete1Click(nil);
  end;
end;

procedure TRoomForm.TileMouseUp(Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind, savex: Integer;
  t: RTile;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);
  ind := theroom.FindTile(curtile);
  if delundertile and (ind >= 0) then
  begin
    t := theroom.tiles[ind];
    savex := t.x;
    t.x := -10000000;
    theroom.tiles[ind] := t;
    t.x := savex;
    if not (ssAlt in Shift) then
      SnapPoint(rx, ry);
    popupx := rx;
    popupy := ry;
    TileDeleteAll1Click(nil);
    ind := theroom.FindTile(curtile);
    if ind >= 0 then
      theroom.tiles[ind] := t;
    theroom.CalcExtents;
    BuildGrid;
    DrawRoom;
  end;
  curtile := -1;
end;

procedure TRoomForm.InitBackgrounds;
var
  i: Integer;
begin
  DrawBackgroundColorCheck.Checked := theroom.showcolor;
  BackgroundColor.Brush.Color := theroom.color;
  BackgroundList.Items.Clear;
  for i := 0 to 7 do
    BackgroundList.Items.Add('Background ' + IntToStr(i));
  BackgroundList.ItemIndex := 0;
  FillBackground(0);
end;

procedure TRoomForm.FillBackground(ind: Integer);
var
  bg: RBackground;
begin
  curback := ind;
  bg := theroom.backgrounds[ind];
  VisibleCheck.Checked := bg.visible;
  ForegroundCheck.Checked := bg.foreground;
  curbackind := bg.back_index;
  if curbackind < 0 then
    BackgroundName.Caption := '<no background>'
  else
    BackgroundName.Caption := Background_Name(curbackind);
  HTiledBtn.Checked := bg.htiled;
  VTiledBtn.Checked := bg.vtiled;
  StretchBtn.Checked := bg.stretch;
  XValueEdit.Value := bg.x;
  YValueEdit.Value := bg.y;
  HSpeedEdit.Value := bg.hspeed;
  VSpeedEdit.Value := bg.vspeed;
end;

procedure TRoomForm.StoreBackground;
var
  bg: RBackground;
begin
  bg.visible := VisibleCheck.Checked;
  bg.foreground := ForegroundCheck.Checked;
  bg.back_index := curbackind;
  bg.htiled := HTiledBtn.Checked;
  bg.vtiled := VTiledBtn.Checked;
  bg.stretch := StretchBtn.Checked;
  bg.x := XValueEdit.Value;
  bg.y := YValueEdit.Value;
  bg.hspeed := HSpeedEdit.Value;
  bg.vspeed := VSpeedEdit.Value;
  theroom.backgrounds[curback] := bg;
end;

procedure TRoomForm.DrawBackgroundColorCheckClick(Sender: TObject);
begin
  if DrawBackgroundColorCheck.Checked <> theroom.showcolor then
  begin
    theroom.showcolor := DrawBackgroundColorCheck.Checked;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.BackgroundColorMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ColorDialog1.Color := BackgroundColor.Brush.Color;
  if ColorDialog1.Execute then
  begin
    if ColorDialog1.Color < 0 then
      ColorDialog1.Color := clBlack;
    BackgroundColor.Brush.Color := ColorDialog1.Color;
    BackgroundColor.Repaint;
    theroom.color := ColorDialog1.Color;
    if theroom.showcolor or pref_fillroomwithbackground then
      DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.BackgroundListClick(Sender: TObject);
begin
  if BackgroundList.ItemIndex >= 0 then
    FillBackground(BackgroundList.ItemIndex);
end;

procedure TRoomForm.BackgroundListDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  lb: TListBox;
  bg: RBackground;
begin
  lb := Control as TListBox;
  lb.Canvas.FillRect(ARect);
  if theroom <> nil then
  begin
    bg := theroom.backgrounds[Index];
    if bg.visible then
      lb.Canvas.Font.Style := [fsBold]
    else
      lb.Canvas.Font.Style := [];
  end;
  lb.Canvas.TextOut(ARect.Left + 2, ARect.Top, lb.Items[Index]);
end;

procedure TRoomForm.BackgroundNameClick(Sender: TObject);
var
  res: Integer;
begin
  res := ResourceTree_ShowPopupMenu(6, 'No background');
  if (res >= -1) and (res <> curbackind) then
  begin
    if curbackind < 0 then
      VisibleCheck.Checked := True;
    curbackind := res;
    StoreBackground;
    if res >= 0 then
      BackgroundName.Caption := Background_Name(res)
    else
      BackgroundName.Caption := '<no background>';
    BackgroundList.Repaint;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.VisibleCheckClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VisibleCheck.Checked <> theroom.backgrounds[curback].visible then
  begin
    StoreBackground;
    BackgroundList.Repaint;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ForegroundCheckClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if ForegroundCheck.Checked <> theroom.backgrounds[curback].foreground then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HTiledBtnClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HTiledBtn.Checked <> theroom.backgrounds[curback].htiled then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.VTiledBtnClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VTiledBtn.Checked <> theroom.backgrounds[curback].vtiled then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.StretchBtnClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if StretchBtn.Checked <> theroom.backgrounds[curback].stretch then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.XValueEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if XValueEdit.Value <> theroom.backgrounds[curback].x then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.YValueEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if YValueEdit.Value <> theroom.backgrounds[curback].y then
  begin
    StoreBackground;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HSpeedEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HSpeedEdit.Value <> theroom.backgrounds[curback].hspeed then
  begin
    StoreBackground;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.VSpeedEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VSpeedEdit.Value <> theroom.backgrounds[curback].vspeed then
  begin
    StoreBackground;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.InitViews;
var
  i: Integer;
begin
  EnableViewsCheck.Checked := theroom.enableviews;
  ClearViewBackground.Checked := theroom.clearviewbackground;
  ViewList.Items.Clear;
  for i := 0 to 7 do
    ViewList.Items.Add('View ' + IntToStr(i));
  ViewList.ItemIndex := 0;
  FillView(0);
end;

procedure TRoomForm.FillView(ind: Integer);
var
  v: RView;
begin
  curview := ind;
  v := theroom.views[ind];
  ViewDefined.Checked := v.visible;
  XViewEdit.Value := v.view_x;
  YViewEdit.Value := v.view_y;
  WViewEdit.Value := v.view_w;
  HViewEdit.Value := v.view_h;
  XPortEdit.Value := v.port_x;
  YPortEdit.Value := v.port_y;
  WPortEdit.Value := v.port_w;
  HPortEdit.Value := v.port_h;
  HBorderEdit.Value := v.hborder;
  VBorderEdit.Value := v.vborder;
  HSpEdit.Value := v.hspeed;
  VSpEdit.Value := v.vspeed;
  curviewobj := v.obj_index;
  if curviewobj < 0 then
    ViewObjectName.Caption := '<no object>'
  else
    ViewObjectName.Caption := Object_Name(curviewobj);
end;

procedure TRoomForm.StoreView;
var
  v: RView;
begin
  v.visible := ViewDefined.Checked;
  v.view_x := XViewEdit.Value;
  v.view_y := YViewEdit.Value;
  v.view_w := WViewEdit.Value;
  v.view_h := HViewEdit.Value;
  v.port_x := XPortEdit.Value;
  v.port_y := YPortEdit.Value;
  v.port_w := WPortEdit.Value;
  v.port_h := HPortEdit.Value;
  v.hborder := HBorderEdit.Value;
  v.vborder := VBorderEdit.Value;
  v.hspeed := HSpEdit.Value;
  v.vspeed := VSpEdit.Value;
  v.obj_index := curviewobj;
  theroom.views[curview] := v;
end;

procedure TRoomForm.EnableViewsCheckClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if EnableViewsCheck.Checked <> theroom.enableviews then
  begin
    theroom.enableviews := EnableViewsCheck.Checked;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ViewListClick(Sender: TObject);
begin
  if ViewList.ItemIndex >= 0 then
    FillView(ViewList.ItemIndex);
end;

procedure TRoomForm.ViewListDrawItem(Control: TWinControl; Index: Integer;
  ARect: TRect; State: TOwnerDrawState);
var
  lb: TListBox;
  v: RView;
begin
  lb := Control as TListBox;
  lb.Canvas.FillRect(ARect);
  if theroom <> nil then
  begin
    v := theroom.views[Index];
    if v.visible then
      lb.Canvas.Font.Style := [fsBold]
    else
      lb.Canvas.Font.Style := [];
  end;
  lb.Canvas.TextOut(ARect.Left + 2, ARect.Top, lb.Items[Index]);
end;

procedure TRoomForm.ViewDefinedClick(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if ViewDefined.Checked <> theroom.views[curview].visible then
  begin
    StoreView;
    ViewList.Repaint;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.XViewEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if XViewEdit.Value <> theroom.views[curview].view_x then
  begin
    StoreView;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.YViewEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if YViewEdit.Value <> theroom.views[curview].view_y then
  begin
    StoreView;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.WViewEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if WViewEdit.Value <> theroom.views[curview].view_w then
  begin
    StoreView;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HViewEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HViewEdit.Value <> theroom.views[curview].view_h then
  begin
    StoreView;
    DrawRoom;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.XPortEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if XPortEdit.Value <> theroom.views[curview].port_x then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.YPortEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if YPortEdit.Value <> theroom.views[curview].port_y then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.WPortEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if WPortEdit.Value <> theroom.views[curview].port_w then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HPortEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HPortEdit.Value <> theroom.views[curview].port_h then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HBorderEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HBorderEdit.Value <> theroom.views[curview].hborder then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.VBorderEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VBorderEdit.Value <> theroom.views[curview].vborder then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.HSpEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if HSpEdit.Value <> theroom.views[curview].hspeed then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.VSpEditChange(Sender: TObject);
begin
  if theroom = nil then
    Exit;
  if VSpEdit.Value <> theroom.views[curview].vspeed then
  begin
    StoreView;
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

procedure TRoomForm.ViewObjectNameClick(Sender: TObject);
var
  res: Integer;
begin
  res := ResourceTree_ShowPopupMenu(1, '<no object>');
  if (res >= -1) and (res <> curviewobj) then
  begin
    curviewobj := res;
    StoreView;
    if curviewobj < 0 then
      ViewObjectName.Caption := '<no object>'
    else
      ViewObjectName.Caption := Object_Name(curviewobj);
    Room_SetChanged(roomind);
    ischanged := True;
  end;
end;

{ Spatial Grid and Rendering }

procedure TRoomForm.FreeSpatialGrid;
var
  i: Integer;
begin
  for i := 0 to Length(gridcells) - 1 do
    FreeAndNil(gridcells[i]);
  gridcells := nil;
  for i := 0 to Length(depthbuckets) - 1 do
    FreeAndNil(depthbuckets[i].items);
  depthbuckets := nil;
  renderitems := nil;
end;

procedure TRoomForm.CreateGrid;
var
  i, ew, eh: Integer;
begin
  for i := 0 to Length(gridcells) - 1 do
    FreeAndNil(gridcells[i]);
  gridcells := nil;
  if theroom = nil then
  begin
    gridw := 0;
    gridh := 0;
    Exit;
  end;

  ew := Max(1, theroom.extents.Right - theroom.extents.Left);
  eh := Max(1, theroom.extents.Bottom - theroom.extents.Top);
  gridcellw := Max(32, (ew + 255) div 256);
  gridcellh := Max(32, (eh + 255) div 256);
  gridw := Max(1, (ew + gridcellw - 1) div gridcellw);
  gridh := Max(1, (eh + gridcellh - 1) div gridcellh);
  SetLength(gridcells, gridw * gridh);
  for i := 0 to Length(gridcells) - 1 do
    gridcells[i] := nil;
end;

procedure TRoomForm.BuildGrid;
var
  i, j, cx, cy, cx1, cy1, cx2, cy2, cellidx, cnt, d, tmp: Integer;
  depths: array of Integer;
  depthcount: Integer;
  found: Boolean;
  inst: RInstance;
  tile: RTile;
  obj: CObject;
  spr: CSprite;
begin
  if theroom = nil then
    Exit;
  CreateGrid;
  theroom.SortInstances(0);
  theroom.SortTiles(0, 0);

  for i := 0 to Length(depthbuckets) - 1 do
    FreeAndNil(depthbuckets[i].items);
  depthbuckets := nil;

  cnt := theroom.instnumb + theroom.tilenumb;
  SetLength(renderitems, cnt);

  j := 0;
  for i := 0 to theroom.instnumb - 1 do
  begin
    renderitems[j].tag := 0;
    renderitems[j].bucket := -1;
    renderitems[j].instidx := i;
    renderitems[j].tileidx := -1;
    Inc(j);
  end;
  for i := 0 to theroom.tilenumb - 1 do
  begin
    renderitems[j].tag := 0;
    renderitems[j].bucket := -1;
    renderitems[j].instidx := -1;
    renderitems[j].tileidx := i;
    Inc(j);
  end;

  depths := nil;
  depthcount := 0;

  for i := 0 to cnt - 1 do
  begin
    if renderitems[i].instidx <> -1 then
    begin
      inst := theroom.instances[renderitems[i].instidx];
      obj := Object_Data(inst.obj_index);
      d := 0;
      spr := nil;
      if obj <> nil then
      begin
        d := obj.depth;
        spr := Sprite_Data(obj.sprite_index);
      end;
      if spr <> nil then
      begin
        cx1 := Floor((inst.x - spr.xorigin - theroom.extents.Left) / gridcellw);
        cy1 := Floor((inst.y - spr.yorigin - theroom.extents.Top) / gridcellh);
        cx2 := cx1 + Floor((gridcellw + spr.width - 1) / gridcellw);
        cy2 := cy1 + Floor((gridcellh + spr.height - 1) / gridcellh);
      end
      else
      begin
        cx1 := Floor((inst.x - theroom.extents.Left) / gridcellw);
        cy1 := Floor((inst.y - theroom.extents.Top) / gridcellh);
        cx2 := cx1 + 1;
        cy2 := cy1 + 1;
      end;
    end
    else
    begin
      tile := theroom.tiles[renderitems[i].tileidx];
      d := tile.depth;
      cx1 := Floor((tile.x - theroom.extents.Left) / gridcellw);
      cy1 := Floor((tile.y - theroom.extents.Top) / gridcellh);
      cx2 := cx1 + Floor((gridcellw + tile.w - 1) / gridcellw);
      cy2 := cy1 + Floor((gridcellh + tile.h - 1) / gridcellh);
    end;

    found := False;
    for j := 0 to depthcount - 1 do
      if depths[j] = d then
      begin
        found := True;
        Break;
      end;
    if not found then
    begin
      if Length(depths) <= depthcount then
        SetLength(depths, depthcount + 16);
      depths[depthcount] := d;
      Inc(depthcount);
    end;

    // Temporarily store depth in tag before bucket mapping
    renderitems[i].tag := d;

    for cy := cy1 to cy2 do
      for cx := cx1 to cx2 do
        if (cx >= 0) and (cx < gridw) and (cy >= 0) and (cy < gridh) then
        begin
          cellidx := cx + cy * gridw;
          if gridcells[cellidx] = nil then
            gridcells[cellidx] := TList.Create;
          gridcells[cellidx].Add(Pointer(PtrInt(i)));
        end;
  end;

  // Sort unique depths descending (highest depth drawn first = farthest back)
  for i := 0 to depthcount - 2 do
    for j := i + 1 to depthcount - 1 do
      if depths[j] > depths[i] then
      begin
        tmp := depths[i];
        depths[i] := depths[j];
        depths[j] := tmp;
      end;

  SetLength(depthbuckets, depthcount);
  for i := 0 to depthcount - 1 do
  begin
    depthbuckets[i].depth := depths[i];
    depthbuckets[i].items := TList.Create;
  end;

  for i := 0 to cnt - 1 do
  begin
    d := renderitems[i].tag;
    renderitems[i].tag := 0;
    renderitems[i].bucket := -1;
    for j := 0 to depthcount - 1 do
      if depthbuckets[j].depth = d then
      begin
        renderitems[i].bucket := j;
        Break;
      end;
  end;

  renderstamp := 0;
  DrawMiniMap(True);
end;

procedure TRoomForm.DrawBackgrounds(bmp: TBitmap; fore: Boolean; const r: TRect);
var
  i, xx, yy, xoff, yoff: Integer;
  bg: RBackground;
  b: CBackground;
  xscale, yscale: Double;
begin
  if (not fore) and (theroom.showcolor or pref_fillroomwithbackground) then
  begin
    bmp.Canvas.Brush.Color := theroom.color;
    bmp.Canvas.Brush.Style := bsSolid;
    bmp.Canvas.FillRect(Bounds(-r.Left, -r.Top,
      Floor(theroom.width * zoom), Floor(theroom.height * zoom)));
  end;
  for i := 0 to 7 do
  begin
    bg := theroom.backgrounds[i];
    if (bg.foreground = fore) and bg.visible and Background_Exists(bg.back_index) then
    begin
      b := Background_Data(bg.back_index);
      if (b <> nil) and (b.width > 0) and (b.height > 0) then
      begin
        xscale := zoom;
        yscale := zoom;
        if bg.stretch then
        begin
          xscale := (theroom.width / b.width) * zoom;
          yscale := (theroom.height / b.height) * zoom;
        end;
        xx := Floor(bg.x * zoom - r.Left);
        xoff := 0;
        if bg.htiled then
        begin
          xx := -r.Left;
          xoff := Abs(bg.x - b.width) mod b.width;
        end;
        yy := Floor(bg.y * zoom - r.Top);
        yoff := 0;
        if bg.vtiled then
        begin
          yy := -r.Top;
          yoff := Abs(bg.y - b.height) mod b.height;
        end;
        b.DrawTiled(bmp, xx, yy,
          Floor(theroom.width * zoom), Floor(theroom.height * zoom),
          xoff, yoff, bg.htiled, bg.vtiled, xscale, yscale, zoom);
      end;
    end;
  end;
end;

procedure TRoomForm.DrawObjects(bmp: TBitmap; const r: TRect);
var
  cx1, cy1, cx2, cy2, cx, cy, i, j, idx, cellidx, bidx: Integer;
  drawobj, drawtile: Boolean;
  inst: RInstance;
  tile: RTile;
  obj: CObject;
  spr: CSprite;
  bg: CBackground;
  defbmp: TBitmap;
  dr: TRect;
  fx, fy, fw, fh: Single;
begin
  if (gridw <= 0) or (gridh <= 0) or (Length(depthbuckets) = 0) then
    Exit;

  cx1 := Floor((r.Left / zoom - theroom.extents.Left) / gridcellw);
  cy1 := Floor((r.Top / zoom - theroom.extents.Top) / gridcellh);
  cx2 := Floor((r.Right / zoom - theroom.extents.Left + gridcellw - 1) / gridcellw);
  cy2 := Floor((r.Bottom / zoom - theroom.extents.Top + gridcellh - 1) / gridcellh);

  Inc(renderstamp);
  drawobj := showobjects or (TabPages.ActivePage = TabObjects);
  drawtile := showtiles;

  for i := 0 to Length(depthbuckets) - 1 do
    depthbuckets[i].items.Clear;

  for cy := cy1 to cy2 - 1 do
    for cx := cx1 to cx2 - 1 do
      if (cx >= 0) and (cx < gridw) and (cy >= 0) and (cy < gridh) then
      begin
        cellidx := cx + cy * gridw;
        if gridcells[cellidx] <> nil then
        begin
          for i := 0 to gridcells[cellidx].Count - 1 do
          begin
            idx := PtrInt(gridcells[cellidx][i]);
            bidx := renderitems[idx].bucket;
            if (bidx >= 0) and (bidx < Length(depthbuckets)) then
              depthbuckets[bidx].items.Add(Pointer(PtrInt(idx)));
          end;
        end;
      end;

  bmp.Canvas.Pen.Color := clRed;
  bmp.Canvas.Pen.Mode := pmCopy;
  bmp.Canvas.Pen.Width := 5;
  bmp.Canvas.Brush.Style := bsClear;

  for i := 0 to Length(depthbuckets) - 1 do
  begin
    for j := 0 to depthbuckets[i].items.Count - 1 do
    begin
      idx := PtrInt(depthbuckets[i].items[j]);
      if renderitems[idx].tag <> renderstamp then
      begin
        renderitems[idx].tag := renderstamp;
        if drawobj and (renderitems[idx].instidx <> -1) then
        begin
          inst := theroom.instances[renderitems[idx].instidx];
          obj := Object_Data(inst.obj_index);
          if (obj <> nil) and (obj.visible or showinvisible) then
          begin
            spr := Sprite_Data(obj.sprite_index);
            if spr <> nil then
            begin
              spr.Draw(bmp, Floor(inst.x * zoom - r.Left), Floor(inst.y * zoom - r.Top), 0, 0, zoom);
              if highlightcode and (inst.code <> '') then
              begin
                bmp.Canvas.Pen.Color := clRed;
                bmp.Canvas.Pen.Mode := pmCopy;
                bmp.Canvas.Pen.Width := 5;
                bmp.Canvas.Brush.Style := bsClear;
                bmp.Canvas.Rectangle(
                  Floor((inst.x - spr.xorigin) * zoom - r.Left),
                  Floor((inst.y - spr.yorigin) * zoom - r.Top),
                  Floor((inst.x - spr.xorigin + spr.width) * zoom - r.Left),
                  Floor((inst.y - spr.yorigin + spr.height) * zoom - r.Top));
              end;
            end
            else if shownosprites then
            begin
              if defaultbm32 <> nil then
              begin
                fx := inst.x * zoom - r.Left;
                fy := inst.y * zoom - r.Top;
                fw := defaultbm32.Width * zoom;
                fh := defaultbm32.Height * zoom;
                dr := Rect(Floor(fx), Floor(fy), Floor(fx + fw), Floor(fy + fh));
                if (dr.Right > dr.Left) and (dr.Bottom > dr.Top) then
                  defaultbm32.StretchPaint(bmp, dr.Left, dr.Top,
                    dr.Right - dr.Left, dr.Bottom - dr.Top, True);
                if highlightcode and (inst.code <> '') then
                begin
                  bmp.Canvas.Pen.Color := clRed;
                  bmp.Canvas.Pen.Mode := pmCopy;
                  bmp.Canvas.Pen.Width := 5;
                  bmp.Canvas.Brush.Style := bsClear;
                  bmp.Canvas.Rectangle(
                    Floor(inst.x * zoom - r.Left),
                    Floor(inst.y * zoom - r.Top),
                    Floor((inst.x + defaultbm32.Width) * zoom - r.Left),
                    Floor((inst.y + defaultbm32.Height) * zoom - r.Top));
                end;
              end
              else
              begin
                defbmp := DefaultImage.Picture.Bitmap;
                if not defbmp.Transparent then
                begin
                  defbmp.TransparentMode := tmAuto;
                  defbmp.Transparent := True;
                end;
                fx := inst.x * zoom - r.Left;
                fy := inst.y * zoom - r.Top;
                fw := defbmp.Width * zoom;
                fh := defbmp.Height * zoom;
                dr := Rect(Floor(fx), Floor(fy), Floor(fx + fw), Floor(fy + fh));
                bmp.Canvas.StretchDraw(dr, defbmp);
              end;
            end;
          end;
        end
        else if (drawtile or ((TabPages.ActivePage = TabTiles) and (depthbuckets[i].depth = curlayer))) and
                (renderitems[idx].tileidx <> -1) then
        begin
          tile := theroom.tiles[renderitems[idx].tileidx];
          bg := Background_Data(tile.back_index);
          if bg <> nil then
          begin
            bg.DrawPart(bmp, 0, 0,
              Rect(tile.xoff, tile.yoff, tile.xoff + tile.w, tile.yoff + tile.h),
              zoom, tile.x * zoom - r.Left, tile.y * zoom - r.Top);
          end;
        end;
      end;
    end;
  end;
end;

procedure TRoomForm.DrawGrid(bmp: TBitmap; const r: TRect);
var
  sx, sy, fx, fy: Single;
  isx, isy, nx, ny, ix, iy, cx, cy, rw, rh: Integer;
begin
  bmp.Canvas.Pen.Color := clWhite;
  bmp.Canvas.Pen.Mode := pmXor;
  bmp.Canvas.Pen.Width := 1;

  if theroom.isometric then
  begin
    if (Round(theroom.snapx * zoom) >= 8) and (Round(theroom.snapy * zoom) >= 8) then
    begin
      sx := theroom.snapx * zoom;
      sy := theroom.snapy * zoom;
      isx := Floor(sx);
      isy := Floor(sy);
      nx := Floor(theroom.width / theroom.snapx);
      ny := Floor(theroom.height / theroom.snapy);
      for ix := 0 to nx - 1 do
        for iy := 0 to ny - 1 do
        begin
          cx := Floor(ix * sx + sx / 2.0) - r.Left;
          cy := Floor(iy * sy + sy / 2.0) - r.Top;
          bmp.Canvas.MoveTo(cx, cy - (isy div 2));
          bmp.Canvas.LineTo(cx + (isx div 2), cy);
          bmp.Canvas.LineTo(cx, cy + (isy div 2));
          bmp.Canvas.LineTo(cx - (isx div 2), cy);
          bmp.Canvas.LineTo(cx, cy - (isy div 2));
        end;
    end;
  end
  else
  begin
    if (Round(theroom.snapx * zoom) >= 8) and (Round(theroom.snapy * zoom) >= 8) then
    begin
      sx := theroom.snapx * zoom;
      sy := theroom.snapy * zoom;
      rw := Floor(theroom.width * zoom);
      rh := Floor(theroom.height * zoom);
      fx := 0.0;
      while fx < rw do
      begin
        ix := Floor(fx) - r.Left;
        bmp.Canvas.MoveTo(ix, -r.Top);
        bmp.Canvas.LineTo(ix, rh - r.Top);
        fx := fx + sx;
      end;
      fy := 0.0;
      while fy < rh do
      begin
        iy := Round(fy) - r.Top;
        bmp.Canvas.MoveTo(-r.Left, iy);
        bmp.Canvas.LineTo(rw - r.Left, iy);
        fy := fy + sy;
      end;
    end;
  end;
end;

procedure TRoomForm.DrawViews(bmp: TBitmap; const r: TRect);
var
  i: Integer;
  v: RView;
begin
  if not theroom.enableviews then
    Exit;

  bmp.Canvas.Pen.Color := clBlack;
  bmp.Canvas.Pen.Mode := pmCopy;
  bmp.Canvas.Pen.Width := 3;
  bmp.Canvas.Brush.Style := bsClear;
  for i := 0 to 7 do
  begin
    v := theroom.views[i];
    if v.visible then
      bmp.Canvas.Rectangle(
        Round(v.view_x * zoom - r.Left),
        Round(v.view_y * zoom - r.Top),
        Round((v.view_x + v.view_w) * zoom - r.Left),
        Round((v.view_y + v.view_h) * zoom - r.Top));
  end;

  bmp.Canvas.Pen.Color := clWhite;
  bmp.Canvas.Pen.Mode := pmCopy;
  bmp.Canvas.Pen.Width := 1;
  bmp.Canvas.Brush.Style := bsClear;
  for i := 0 to 7 do
  begin
    v := theroom.views[i];
    if v.visible then
      bmp.Canvas.Rectangle(
        Round(v.view_x * zoom - r.Left),
        Round(v.view_y * zoom - r.Top),
        Round((v.view_x + v.view_w) * zoom - r.Left),
        Round((v.view_y + v.view_h) * zoom - r.Top));
  end;
end;

procedure TRoomForm.DrawPart(const r: TRect);
var
  bmp: TBitmap;
  w, h: Integer;
begin
  if (theroom = nil) or (RoomImg.Width <= 0) or (RoomImg.Height <= 0) then
    Exit;
  w := r.Right - r.Left;
  h := r.Bottom - r.Top;
  if (w <= 0) or (h <= 0) then
    Exit;

  if (backbitmap = nil) or (backbitmap.Width <> w) or (backbitmap.Height <> h) then
  begin
    FreeAndNil(backbitmap);
    backbitmap := TBitmap.Create;
    backbitmap.PixelFormat := pf32bit;
    backbitmap.Width := w;
    backbitmap.Height := h;
  end;

  bmp := TBitmap.Create;
  try
    bmp.PixelFormat := pf32bit;
    bmp.SetSize(w, h);

    if transpbitmap <> nil then
    begin
      bmp.Canvas.Changing;
      Windows.BitBlt(bmp.Canvas.Handle, 0, 0, w, h, transpbitmap.Canvas.Handle, 0, 0, SRCCOPY);
      bmp.Canvas.Changed;
    end
    else
    begin
      bmp.Canvas.Brush.Color := clBtnFace;
      bmp.Canvas.FillRect(Rect(0, 0, w, h));
    end;

    if showbackgrounds or ((TabPages.ActivePage = TabBackgrounds) and (not ForegroundCheck.Checked)) then
      DrawBackgrounds(bmp, False, r);

    DrawObjects(bmp, r);

    if showforegrounds or ((TabPages.ActivePage = TabBackgrounds) and ForegroundCheck.Checked) then
      DrawBackgrounds(bmp, True, r);

    if showgrid or theroom.isometric then
      DrawGrid(bmp, r);

    if showviews or (TabPages.ActivePage = TabViews) then
      DrawViews(bmp, r);

    if (RoomImg.Picture.Bitmap.PixelFormat <> pf24bit) or
       (RoomImg.Picture.Bitmap.Width <> RoomImg.Width) or
       (RoomImg.Picture.Bitmap.Height <> RoomImg.Height) then
    begin
      RoomImg.Picture.Bitmap.PixelFormat := pf24bit;
      RoomImg.Picture.Bitmap.SetSize(RoomImg.Width, RoomImg.Height);
    end;

    if firstdraw then
    begin
      RoomImg.Picture.Bitmap.Canvas.Brush.Color := clBlack;
      RoomImg.Picture.Bitmap.Canvas.FillRect(Rect(0, 0, RoomImg.Width, RoomImg.Height));
      firstdraw := False;
    end;
    RoomImg.Picture.Bitmap.Canvas.Changing;
    Windows.BitBlt(RoomImg.Picture.Bitmap.Canvas.Handle, 0, 0, w, h, bmp.Canvas.Handle, 0, 0, SRCCOPY);
    RoomImg.Picture.Bitmap.Canvas.Changed;
    RoomImg.Refresh;
  finally
    bmp.Free;
  end;
end;

procedure TRoomForm.DrawRoom;
begin
  if (theroom = nil) or (RoomImg.Width <= 0) or (RoomImg.Height <= 0) then
    Exit;
  DrawPart(Rect(xscroll, yscroll, xscroll + RoomImg.Width, yscroll + RoomImg.Height));
end;

procedure TRoomForm.ShowStatus(Shift: TShiftState; X, Y: Integer);
var
  rx, ry, ind: Integer;
  sObj, sId, sHint: string;
  inst: RInstance;
  tile: RTile;
begin
  rx := Round(X / zoom);
  ry := Round(Y / zoom);
  sObj := '';
  sId := '';
  sHint := '';

  if TabPages.ActivePage = TabTiles then
  begin
    ind := theroom.TopTileAt(rx, ry, curlayer);
    if ind >= 0 then
    begin
      tile := theroom.tiles[ind];
      sObj := ' tileset: ' + Background_Name(tile.back_index);
      sId := ' id: ' + IntToStr(tile.id);
      if tile.locked then
        sId := sId + ' (locked)';
    end;
  end
  else
  begin
    ind := theroom.TopInstanceAt(rx, ry);
    if ind >= 0 then
    begin
      inst := theroom.instances[ind];
      sObj := ' object: ' + Object_Name(inst.obj_index);
      sId := ' id: ' + IntToStr(inst.id);
      if inst.code <> '' then
      begin
        if showcodetooltip then
          sHint := inst.code;
        sId := sId + ' (code)';
      end;
      if inst.locked then
        sId := sId + ' (locked)';
    end;
  end;

  if not (ssAlt in Shift) then
    SnapPoint(rx, ry);

  if sHint <> '' then
  begin
    RoomImg.ShowHint := True;
    Application.HintPause := 10;
    Application.HintHidePause := 10000;
  end
  else
    RoomImg.ShowHint := False;

  if Length(sHint) > 256 then
    SetLength(sHint, 256);

  if sHint <> RoomImg.Hint then
  begin
    Application.CancelHint;
    RoomImg.Hint := sHint;
    if sHint <> '' then
      Application.ActivateHint(Mouse.CursorPos);
  end;

  if pref_advanced and (sId = '') then
    sId := 'Press C to highlight objects with creation code';

  StatusBar1.Panels[0].Text := ' x: ' + IntToStr(rx);
  StatusBar1.Panels[1].Text := ' y: ' + IntToStr(ry);
  StatusBar1.Panels[2].Text := sObj;
  StatusBar1.Panels[3].Text := sId;
end;

procedure TRoomForm.RoomImgMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  btn: TMouseButton;
  ax, ay: Integer;
begin
  if panning then
  begin
    xscroll := panscrollx + panstartx - X;
    yscroll := panscrolly + panstarty - Y;
    if theroom <> nil then
    begin
      DrawMiniMap(False);
      DrawRoom;
    end;
    Exit;
  end;

  ax := xscroll + X;
  ay := yscroll + Y;
  if ssLeft in Shift then
    btn := mbLeft
  else if ssRight in Shift then
    btn := mbRight
  else
  begin
    ShowStatus(Shift, ax, ay);
    Exit;
  end;

  if TabPages.ActivePage = TabObjects then
    ObjectMouseMove(btn, Shift, ax, ay);
  if TabPages.ActivePage = TabTiles then
    TileMouseMove(btn, Shift, ax, ay);
  ShowStatus(Shift, ax, ay);
end;

procedure TRoomForm.RoomImgMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ax, ay: Integer;
begin
  if ImagePanel.CanFocus then
    ImagePanel.SetFocus;

  if (Button = mbMiddle) or ((Button = mbLeft) and (GetKeyState(VK_SPACE) < 0)) then
  begin
    panstartx := X;
    panstarty := Y;
    panscrollx := xscroll;
    panscrolly := yscroll;
    panning := True;
    if theroom <> nil then
      DrawRoom;
    SetCapture(Handle);
    Exit;
  end;

  ax := xscroll + X;
  ay := yscroll + Y;
  if TabPages.ActivePage = TabObjects then
    ObjectMouseDown(Button, Shift, ax, ay);
  if TabPages.ActivePage = TabTiles then
    TileMouseDown(Button, Shift, ax, ay);
end;

procedure TRoomForm.RoomImgMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ax, ay: Integer;
begin
  ax := xscroll + X;
  ay := yscroll + Y;
  if ((Button = mbMiddle) or (Button = mbLeft)) and panning then
  begin
    panning := False;
    ReleaseCapture;
    Exit;
  end;

  if TabPages.ActivePage = TabObjects then
    ObjectMouseUp(Shift, Round(ax / zoom), Round(ay / zoom));
  if TabPages.ActivePage = TabTiles then
    TileMouseUp(Shift, ax, ay);
end;

procedure TRoomForm.RoomFormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if panning then
    RoomImgMouseMove(Sender, Shift,
      X - Panel4.Left - ImagePanel.Left - RoomImg.Left,
      Y - Panel4.Top - ImagePanel.Top - RoomImg.Top);
end;

procedure TRoomForm.RoomFormMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if ((Button = mbMiddle) or (Button = mbLeft)) and panning then
  begin
    panning := False;
    ReleaseCapture;
  end;
end;

procedure TRoomForm.SetSize;
var
  pw, ph, rw, rh: Integer;
begin
  pw := ImagePanel.Width;
  ph := ImagePanel.Height;
  if (pw <= 0) or (ph <= 0) then
    Exit;

  rw := pw;
  rh := ph;
  if theroom <> nil then
  begin
    if pw > Round(theroom.width * zoom) then
      rw := Round(theroom.width * zoom);
    if ph > Round(theroom.height * zoom) then
      rh := Round(theroom.height * zoom);
  end;

  firstdraw := True;
  if (RoomImg.Width <> pw) or (RoomImg.Height <> ph) or
     (RoomImg.Picture.Bitmap.Width <> pw) or (RoomImg.Picture.Bitmap.Height <> ph) or
     (RoomImg.Picture.Bitmap.PixelFormat <> pf24bit) or
     (imgw <> rw) or (imgh <> rh) then
  begin
    imgw := rw;
    imgh := rh;
    RoomImg.Width := pw;
    RoomImg.Height := ph;
    RoomImg.Picture.Bitmap.PixelFormat := pf24bit;
    RoomImg.Picture.Bitmap.SetSize(pw, ph);
  end;

  FreeAndNil(transpbitmap);
  transpbitmap := CreateTransparencyBitmap(pw, ph);
end;

procedure TRoomForm.ImagePanelResize(Sender: TObject);
begin
  if theroom <> nil then
  begin
    SetSize;
    DrawMiniMap(False);
    DrawRoom;
  end;
end;

procedure TRoomForm.ZoomAt(imgX, imgY, WheelDelta: Integer);
var
  rx, ry: Double;
begin
  rx := (imgX + xscroll) / zoom;
  ry := (imgY + yscroll) / zoom;

  if WheelDelta >= 0 then
    zoom := zoom * 1.25
  else
    zoom := zoom / 1.25;

  if zoom > 32.0 then
    zoom := 32.0;
  if zoom < 0.05 then
    zoom := 0.05;
  if (zoom > 1.0) and (zoom < 1.2) then
    zoom := 1.0;
  if (zoom < 1.0) and (zoom > 0.85) then
    zoom := 1.0;

  xscroll := Round(rx * zoom) - imgX;
  yscroll := Round(ry * zoom) - imgY;

  if not nozoomupdate then
  begin
    SetSize;
    if theroom <> nil then
    begin
      DrawMiniMap(False);
      DrawRoom;
    end;
  end;
end;

procedure TRoomForm.ZoomOutButtonClick(Sender: TObject);
begin
  ZoomAt(RoomImg.Width div 2, RoomImg.Height div 2, -120);
end;

procedure TRoomForm.ZoomInButtonClick(Sender: TObject);
begin
  ZoomAt(RoomImg.Width div 2, RoomImg.Height div 2, 120);
end;

procedure TRoomForm.NoZoomButtonClick(Sender: TObject);
begin
  xscroll := 0;
  yscroll := 0;
  zoom := 1.0;
  SetSize;
  if theroom <> nil then
  begin
    DrawMiniMap(False);
    DrawRoom;
  end;
end;

procedure TRoomForm.FormMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  screenPt, panelPt, imgPt: TPoint;
begin
  // In LCL, OnMouseWheel passes MousePos in Sender's client coordinates
  // (unlike Delphi VCL where MousePos is in screen coordinates).
  if Sender is TControl then
    screenPt := TControl(Sender).ClientToScreen(MousePos)
  else
    screenPt := MousePos;

  panelPt := ImagePanel.ScreenToClient(screenPt);
  if not PtInRect(Rect(0, 0, ImagePanel.Width, ImagePanel.Height), panelPt) then
    Exit;

  imgPt := RoomImg.ScreenToClient(screenPt);
  ZoomAt(imgPt.X, imgPt.Y, WheelDelta);
  Handled := True;
end;

procedure TRoomForm.MiniMapGoto(X, Y: Integer);
var
  rw, pw, ratio, mscale: Single;
begin
  if (theroom = nil) or (Panel2.Width <= 0) or (Panel2.Height <= 0) then
    Exit;
  rw := theroom.width;
  pw := Panel2.Width;
  if Panel2.Height < theroom.height * pw / rw then
  begin
    rw := theroom.height;
    pw := Panel2.Height;
  end;
  if pw <= 0 then
    Exit;
  ratio := rw / pw;
  mscale := 1.0 / ratio;
  xscroll := Floor(X * zoom / mscale - RoomImg.Width / 2.0);
  yscroll := Floor(Y * zoom / mscale - RoomImg.Height / 2.0);
  DrawMiniMap(False);
  DrawRoom;
end;

procedure TRoomForm.MiniMapImageMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if pref_roomminimap then
  begin
    minimapdrag := True;
    MiniMapGoto(X, Y);
  end;
end;

procedure TRoomForm.MiniMapImageMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if pref_roomminimap and minimapdrag then
    MiniMapGoto(X, Y);
end;

procedure TRoomForm.MiniMapImageMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if pref_roomminimap then
    minimapdrag := False;
end;

procedure TRoomForm.DrawMiniMap(redraw: Boolean);
var
  rw, pw, ratio, oldzoom: Single;
  bmp: TBitmap;
  r, vr: TRect;
  savedObj, savedTile: Boolean;
begin
  if (not pref_roomminimap) or (theroom = nil) then
    Exit;
  if (Panel2.Width <= 0) or (Panel2.Height <= 0) then
    Exit;

  rw := theroom.width;
  pw := Panel2.Width;
  if Panel2.Height < theroom.height * pw / rw then
  begin
    rw := theroom.height;
    pw := Panel2.Height;
  end;
  if (pw <= 0) or (rw <= 0) then
    Exit;

  ratio := rw / pw;
  oldzoom := zoom;
  zoom := 1.0 / ratio;
  try
    if (not redraw) and ((MiniMapImage.Picture.Bitmap = nil) or MiniMapImage.Picture.Bitmap.Empty) then
      redraw := True;
    if redraw then
    begin
      bmp := TBitmap.Create;
      try
        bmp.PixelFormat := pf32bit;
        bmp.SetSize(Max(1, Floor(theroom.width / ratio)), Max(1, Floor(theroom.height / ratio)));
        r := Rect(0, 0, bmp.Width, bmp.Height);
        bmp.Canvas.Brush.Color := clBtnFace;
        bmp.Canvas.Brush.Style := bsSolid;
        bmp.Canvas.FillRect(r);
        savedObj := showobjects;
        savedTile := showtiles;
        showobjects := True;
        showtiles := True;
        try
          DrawBackgrounds(bmp, False, r);
          DrawObjects(bmp, r);
          DrawBackgrounds(bmp, True, r);
        finally
          showobjects := savedObj;
          showtiles := savedTile;
        end;
        MiniMapImage.Picture.Bitmap.PixelFormat := pf24bit;
        MiniMapImage.Picture.Bitmap.SetSize(bmp.Width, bmp.Height);
        MiniMapImage.Picture.Bitmap.Canvas.Changing;
        Windows.BitBlt(MiniMapImage.Picture.Bitmap.Canvas.Handle, 0, 0, bmp.Width, bmp.Height,
          bmp.Canvas.Handle, 0, 0, SRCCOPY);
        MiniMapImage.Picture.Bitmap.Canvas.Changed;
      finally
        bmp.Free;
      end;
    end;

    vr.Left := Floor((xscroll / oldzoom) * zoom);
    vr.Top := Floor((yscroll / oldzoom) * zoom);
    vr.Right := Floor(((xscroll + RoomImg.Width) / oldzoom) * zoom);
    vr.Bottom := Floor(((yscroll + RoomImg.Height) / oldzoom) * zoom);

    if MiniMapImage.Picture.Bitmap <> nil then
    begin
      MiniMapImage.Picture.Bitmap.Canvas.Pen.Color := clWhite;
      MiniMapImage.Picture.Bitmap.Canvas.Pen.Mode := pmXor;
      MiniMapImage.Picture.Bitmap.Canvas.Pen.Width := 2;
      MiniMapImage.Picture.Bitmap.Canvas.Brush.Style := bsClear;
      if not redraw then
        MiniMapImage.Picture.Bitmap.Canvas.Rectangle(minimaprect);
      minimaprect := vr;
      MiniMapImage.Picture.Bitmap.Canvas.Rectangle(minimaprect);
      MiniMapImage.Refresh;
    end;
  finally
    zoom := oldzoom;
  end;
end;

procedure TRoomForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var
  res: Integer;
  ed: REditInfo;
begin
  if inpopup then
  begin
    CloseAction := caNone;
    Exit;
  end;

  res := mrYes;
  if ischanged and pref_warning and (ModalResult <> mrOk) then
  begin
    res := MessageDlg('Save the changes to ' + Room_Name(roomind) + '?',
      mtWarning, [mbYes, mbNo, mbCancel], 0);
    if res = mrCancel then
    begin
      CloseAction := caNone;
      Exit;
    end;
    if res = mrNo then
    begin
      theroom.Assign(origroom);
      Room_SetName(roomind, origname);
    end;
  end;

  if (res = mrYes) and ischanged and pref_removeoutside then
  begin
    if theroom.CheckOutside or theroom.CheckTileOutside then
    begin
      if MessageDlg('There are instances or tiles outside the room. Should I remove them? (You can switch this test off in the Preferences.)',
        mtWarning, [mbYes, mbNo], 0) = mrYes then
      begin
        theroom.RemoveOutside;
        theroom.RemoveTileOutside;
      end;
    end;
  end;

  CloseAction := caFree;
  FreeAndNil(origroom);
  FreeAndNil(undoroom);
  FreeAndNil(backbitmap);
  FreeAndNil(transpbitmap);
  FreeAndNil(defaultbm32);
  FreeAndNil(tilebmp);
  FreeSpatialGrid;

  Room_Properties_Closed(roomind);

  if pref_rememberroomsettings and (theroom <> nil) then
  begin
    ed := theroom.editor;
    ed.remember := True;
    ed.width := Width;
    ed.height := Height;
    ed.showgrid := showgrid;
    ed.showobjects := showobjects;
    ed.showtiles := showtiles;
    ed.showbackgrounds := showbackgrounds;
    ed.showforegrounds := showforegrounds;
    ed.showviews := showviews;
    ed.deleteunderlying := delunder;
    ed.deleteunderlyingtiles := delundertile;
    ed.tab := TabPages.ActivePageIndex;
    ed.xscroll := xscroll;
    ed.yscroll := yscroll;
    ed.maximized := (WindowState = wsMaximized);
    theroom.editor := ed;
  end;
end;

procedure TRoomForm.OKBtnClick(Sender: TObject);
begin
  ModalResult := mrOk;
  Close;
end;

procedure TRoomForm.FormActivate(Sender: TObject);
begin
  if theroom <> nil then
  begin
    SetSize;
    BuildGrid;
    DrawMiniMap(True);
    DrawRoom;

    if not Object_Exists(curobj) then
      curobj := -1;
    DrawObjectImage;
    if curobj = -1 then
      ObjectName.Caption := '<undefined>'
    else
      ObjectName.Caption := Object_Name(curobj);

    if not Background_Exists(curtileset) then
      curtileset := -1;
    CreateTileBitmap;
    DrawTileImage;
    if curtileset >= 0 then
      TileSetName.Caption := Background_Name(curtileset)
    else
      TileSetName.Caption := '<undefined>';
  end;
end;

procedure TRoomForm.TabPagesChange(Sender: TObject);
begin
  UpdateButtons;
  DrawRoom;
end;

procedure TRoomForm.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (ssCtrl in Shift) and not (ssAlt in Shift) and not (ssShift in Shift) then
  begin
    case Key of
      VK_0, VK_NUMPAD0:
        NoZoomButtonClick(Sender);
      $BD, VK_SUBTRACT:
        ZoomOutButtonClick(Sender);
      $BB, VK_ADD:
        ZoomInButtonClick(Sender);
    end;
  end
  else if (Shift = []) and pref_advanced and (Key = Ord('C')) then
  begin
    highlightcode := True;
    DrawRoom;
  end;
end;

procedure TRoomForm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #7 then
  begin
    GridBtn.Down := not GridBtn.Down;
    GridBtnClick(GridBtn);
    Key := #0;
  end;
  if Key = #26 then
  begin
    UndoBtnClick(UndoBtn);
    Key := #0;
  end;
end;

procedure TRoomForm.FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Shift = []) and (Key = Ord('C')) then
  begin
    highlightcode := False;
    DrawRoom;
  end;
end;

end.
