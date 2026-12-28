unit Path_Form;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Forms, Controls, Graphics, Dialogs, ExtCtrls,
  StdCtrls, ComCtrls, Buttons, MOcomponents,
  Path_Class;

type
  TPathForm = class(TForm)
    Panel1: TPanel;
    Label2: TLabel;
    NameEdit: TEdit;
    KindGroup: TRadioGroup;
    PointList: TListBox;
    XValue: TValueEdit;
    YValue: TValueEdit;
    Label1: TLabel;
    Label3: TLabel;
    AddBtn: TBitBtn;
    DeleteBtn: TBitBtn;
    InsertBtn: TBitBtn;
    Label4: TLabel;
    SpeedValue: TValueEdit;
    ClosedCheck: TCheckBox;
    ToolBar1: TToolBar;
    OKBtn: TToolButton;
    ToolButton1: TToolButton;
    UndoBtn: TToolButton;
    ToolButton2: TToolButton;
    ViewLeftBtn: TToolButton;
    ViewRightBtn: TToolButton;
    ViewTopBtn: TToolButton;
    ViewBottomBtn: TToolButton;
    ClearBtn: TToolButton;
    ToolButton4: TToolButton;
    ShiftBtn: TToolButton;
    RotateBtn: TToolButton;
    ScaleBtn: TToolButton;
    MirrorBtn: TToolButton;
    FlipBtn: TToolButton;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    PathImage: TImage;
    CenterBtn: TToolButton;
    ToolButton3: TToolButton;
    RoomBtn: TToolButton;
    PrecisionValue: TValueEdit;
    Label5: TLabel;
    Label6: TLabel;
    HSnapValue: TValueEdit;
    Label7: TLabel;
    VSnapValue: TValueEdit;
    ToolButton5: TToolButton;
    GridBtn: TToolButton;
    ToolButton7: TToolButton;
    ReverseBtn: TToolButton;
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure OKBtnClick(Sender: TObject);
    procedure NameEditChange(Sender: TObject);
    procedure KindGroupClick(Sender: TObject);
    procedure PathImageMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ClearBtnClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure PointListClick(Sender: TObject);
    procedure AddBtnClick(Sender: TObject);
    procedure DeleteBtnClick(Sender: TObject);
    procedure ChangeBtnClick(Sender: TObject);
    procedure InsertBtnClick(Sender: TObject);
    procedure PathImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure PathImageMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ClosedCheckClick(Sender: TObject);
    procedure UndoBtnClick(Sender: TObject);
    procedure ViewLeftBtnClick(Sender: TObject);
    procedure ViewRightBtnClick(Sender: TObject);
    procedure ViewTopBtnClick(Sender: TObject);
    procedure ViewBottomBtnClick(Sender: TObject);
    procedure ShiftBtnClick(Sender: TObject);
    procedure RotateBtnClick(Sender: TObject);
    procedure ScaleBtnClick(Sender: TObject);
    procedure MirrorBtnClick(Sender: TObject);
    procedure FlipBtnClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CenterBtnClick(Sender: TObject);
    procedure RoomBtnClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure PrecisionValueChange(Sender: TObject);
    procedure HSnapValueChange(Sender: TObject);
    procedure VSnapValueChange(Sender: TObject);
    procedure GridBtnClick(Sender: TObject);
    procedure ReverseBtnClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    thepath: CPath;
    backup: CPath;
    backupname: string;
    changed: Boolean;
    undopath: CPath;
    theindex: Integer;
    updating: Boolean;
    xoff: Integer;
    yoff: Integer;
    showgrid: Boolean;
    roomimage: TBitmap;
    inmenu: Boolean;
    procedure Undo_Save;
    procedure Undo_Restore;
    procedure FillInForm;
    procedure ShowPoint;
    procedure FillInList;
    procedure CreateRoomImage;
    procedure DrawPath;
    procedure ShowAreaData;
    function FindNearestPoint(x, y: Real): Integer;
  public
    { Public declarations }
  end;

function Path_ShowForm(ind: Integer): TPathForm;

implementation

uses
  LCLIntf,
  Path_Main, Room_Class, Room_Main, Maker_Preferences, Maker_Form, Maker_Images,
  Resource_Tree, Support_ValuesDialog;

{$R *.lfm}

var
  moving: Boolean = False;
  panning: Boolean = False;
  panStartX: Integer = 0;
  panStartY: Integer = 0;
  panOrigXOff: Integer = 0;
  panOrigYOff: Integer = 0;

function Path_ShowForm(ind: Integer): TPathForm;
var
  cx, cy: Real;
begin
  Result := TPathForm.Create(nil);
  Result.thepath := Path_Data(ind);
  Result.theindex := ind;
  Result.backup := CPath.Create;
  Result.backup.Assign(Result.thepath);
  Result.backupname := Path_Name(ind);
  Result.changed := False;
  Result.undopath := nil;
  Result.updating := False;
  Result.xoff := 0;
  Result.yoff := 0;
  Result.thepath.Center(cx, cy);
  if (cx < 0) or (cy < 0) or (cx > Result.PathImage.Width) or (cy > Result.PathImage.Height) then
  begin
    Result.xoff := Round(cx - Result.PathImage.Width / 2);
    Result.yoff := Round(cy - Result.PathImage.Height / 2);
  end;
  Result.roomimage := nil;
  Result.CreateRoomImage;
  Result.showgrid := True;
  Result.GridBtn.Down := True;
  Result.FillInForm;
  if MainForm <> nil then
    MainForm.CorrectMDIPosition(Result);
  Result.ModalResult := mrCancel;
  Result.inmenu := False;
end;

procedure TPathForm.Undo_Save;
begin
  if undopath = nil then
    undopath := CPath.Create;
  if thepath <> nil then
    undopath.Assign(thepath);
end;

procedure TPathForm.Undo_Restore;
var
  tmp: CPath;
begin
  if (undopath <> nil) and (thepath <> nil) then
  begin
    tmp := CPath.Create;
    tmp.Assign(thepath);
    thepath.Assign(undopath);
    undopath.Free;
    undopath := tmp;
  end;
end;

procedure TPathForm.FillInForm;
begin
  updating := True;
  NameEdit.Text := Path_Name(theindex);
  Caption := 'Path Properties: ' + NameEdit.Text;
  KindGroup.ItemIndex := thepath.kind;
  ClosedCheck.Checked := thepath.closed;
  PrecisionValue.Value := thepath.precision;
  HSnapValue.Value := thepath.snapx;
  VSnapValue.Value := thepath.snapy;
  updating := False;
  FillInList;
  FormResize(Self);
end;

procedure TPathForm.ShowPoint;
begin
  if PointList.ItemIndex >= 0 then
  begin
    updating := True;
    XValue.Value := Round(thepath.points[PointList.ItemIndex].x);
    YValue.Value := Round(thepath.points[PointList.ItemIndex].y);
    SpeedValue.Value := Round(thepath.points[PointList.ItemIndex].sp);
    updating := False;
  end;
end;

procedure TPathForm.FillInList;
var
  ind, i: Integer;
  s: string;
begin
  ind := PointList.ItemIndex;
  PointList.Items.Clear;
  for i := 0 to thepath.numb - 1 do
  begin
    s := '(' + IntToStr(Round(thepath.points[i].x)) + ',' +
      IntToStr(Round(thepath.points[i].y)) + ') ';
    while Length(s) < 12 do
      s := s + ' ';
    s := s + 'sp: ' + IntToStr(Round(thepath.points[i].sp));
    PointList.Items.Add(s);
  end;
  if ind > thepath.numb - 1 then
    ind := thepath.numb - 1;
  PointList.ItemIndex := ind;
  ShowPoint;
end;

procedure TPathForm.CreateRoomImage;
var
  rm: CRoom;
begin
  if Room_Exists(thepath.backroom) then
    StatusBar1.Panels[3].Text := 'Room: ' + Room_Name(thepath.backroom)
  else
    StatusBar1.Panels[3].Text := '';
  if roomimage <> nil then
    roomimage.Free;
  roomimage := nil;
  if (thepath.backroom >= 0) and Room_Exists(thepath.backroom) then
  begin
    rm := Room_Data(thepath.backroom);
    if (rm <> nil) and (PathImage.Width > 0) and (PathImage.Height > 0) then
    begin
      roomimage := TBitmap.Create;
      roomimage.PixelFormat := pf32bit;
      roomimage.Width := PathImage.Width;
      roomimage.Height := PathImage.Height;
      rm.Draw(roomimage.Canvas, xoff, yoff);
    end;
  end;
end;

procedure TPathForm.DrawPath;
var
  n, i, xx, yy: Integer;
  can: TCanvas;
begin
  if (PathImage.Width <= 0) or (PathImage.Height <= 0) then
    Exit;

  n := Round(thepath.length / 4);
  can := PathImage.Picture.Bitmap.Canvas;
  can.Brush.Color := clWhite;
  can.Brush.Style := bsSolid;
  can.FillRect(Rect(0, 0, PathImage.Width, PathImage.Height));
  if roomimage <> nil then
    can.Draw(0, 0, roomimage);

  can.Pen.Color := clWhite;
  can.Pen.Width := 1;
  can.Pen.Style := psSolid;
  can.Pen.Mode := pmXor;
  if showgrid then
  begin
    if thepath.snapx >= 4 then
    begin
      for i := (xoff div thepath.snapx) to ((xoff + PathImage.Width) div thepath.snapx) do
      begin
        can.MoveTo(i * thepath.snapx - xoff, 0);
        can.LineTo(i * thepath.snapx - xoff, PathImage.Height);
      end;
    end;
    if thepath.snapy >= 4 then
    begin
      for i := (yoff div thepath.snapy) to ((yoff + PathImage.Height) div thepath.snapy) do
      begin
        can.MoveTo(0, i * thepath.snapy - yoff);
        can.LineTo(PathImage.Width, i * thepath.snapy - yoff);
      end;
    end;
  end;

  can.Pen.Mode := pmCopy;
  can.Pen.Color := clBlack;
  can.Pen.Width := 3;
  can.MoveTo(Round(thepath.XPosition(0) - xoff), Round(thepath.YPosition(0) - yoff));
  for i := 1 to n do
    can.LineTo(Round(thepath.XPosition(i / n) - xoff), Round(thepath.YPosition(i / n) - yoff));

  can.Pen.Color := clYellow;
  can.Pen.Width := 1;
  can.MoveTo(Round(thepath.XPosition(0) - xoff), Round(thepath.YPosition(0) - yoff));
  for i := 1 to n do
    can.LineTo(Round(thepath.XPosition(i / n) - xoff), Round(thepath.YPosition(i / n) - yoff));

  can.Pen.Color := clBlack;
  can.Brush.Color := clBlue;
  for i := 0 to thepath.numb - 1 do
  begin
    xx := Round(thepath.points[i].x - xoff);
    yy := Round(thepath.points[i].y - yoff);
    can.Ellipse(xx - 4, yy - 4, xx + 4, yy + 4);
  end;

  can.Brush.Color := clGreen;
  xx := Round(thepath.XPosition(0) - xoff);
  yy := Round(thepath.YPosition(0) - yoff);
  can.Rectangle(xx - 4, yy - 4, xx + 4, yy + 4);

  can.Brush.Color := clRed;
  if PointList.ItemIndex >= 0 then
  begin
    xx := Round(thepath.points[PointList.ItemIndex].x - xoff);
    yy := Round(thepath.points[PointList.ItemIndex].y - yoff);
    can.Ellipse(xx - 4, yy - 4, xx + 4, yy + 4);
  end;

  PathImage.Refresh;
end;

procedure TPathForm.ShowAreaData;
begin
  StatusBar1.Panels[2].Text := 'Area: (' + IntToStr(xoff) + ',' + IntToStr(yoff) +
    ')->(' + IntToStr(xoff + PathImage.Width) + ',' + IntToStr(yoff + PathImage.Height) + ')';
end;

procedure TPathForm.OKBtnClick(Sender: TObject);
begin
  ModalResult := mrOk;
  Close;
end;

procedure TPathForm.UndoBtnClick(Sender: TObject);
begin
  Undo_Restore;
  FillInForm;
end;

procedure TPathForm.ClearBtnClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to clear the entire path?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    Undo_Save;
    thepath.Clear;
    FillInList;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.ReverseBtnClick(Sender: TObject);
begin
  Undo_Save;
  thepath.Reverse;
  FillInList;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.ShiftBtnClick(Sender: TObject);
var
  dx, dy: Integer;
begin
  dx := 0;
  dy := 0;
  if Query2Values('Shift the path', 'horizontal:', dx, 'vertical:', dy) then
  begin
    Undo_Save;
    thepath.Shift(dx, dy);
    FillInList;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.MirrorBtnClick(Sender: TObject);
begin
  Undo_Save;
  thepath.Mirror;
  FillInList;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.FlipBtnClick(Sender: TObject);
begin
  Undo_Save;
  thepath.Flip;
  FillInList;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.RotateBtnClick(Sender: TObject);
var
  ang: Integer;
begin
  ang := 0;
  if Query1Value('Rotate the path', 'angle:', ang) then
  begin
    Undo_Save;
    thepath.Rotate(ang);
    FillInList;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.ScaleBtnClick(Sender: TObject);
var
  sx, sy: Integer;
begin
  sx := 100;
  sy := 100;
  if Query2Values('Scale the path', 'horizontal:', sx, 'vertical:', sy) then
  begin
    Undo_Save;
    thepath.Scale(sx / 100, sy / 100);
    FillInList;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.ViewLeftBtnClick(Sender: TObject);
begin
  xoff := xoff - PathImage.Width div 4;
  CreateRoomImage;
  DrawPath;
  ShowAreaData;
end;

procedure TPathForm.ViewRightBtnClick(Sender: TObject);
begin
  xoff := xoff + PathImage.Width div 4;
  CreateRoomImage;
  DrawPath;
  ShowAreaData;
end;

procedure TPathForm.ViewTopBtnClick(Sender: TObject);
begin
  yoff := yoff - PathImage.Height div 4;
  CreateRoomImage;
  DrawPath;
  ShowAreaData;
end;

procedure TPathForm.ViewBottomBtnClick(Sender: TObject);
begin
  yoff := yoff + PathImage.Height div 4;
  CreateRoomImage;
  DrawPath;
  ShowAreaData;
end;

procedure TPathForm.CenterBtnClick(Sender: TObject);
var
  cx, cy: Real;
begin
  if thepath.numb <> 0 then
  begin
    thepath.Center(cx, cy);
    xoff := Round(cx - PathImage.Width / 2);
    yoff := Round(cy - PathImage.Height / 2);
  end
  else
  begin
    xoff := 0;
    yoff := 0;
  end;
  CreateRoomImage;
  DrawPath;
  ShowAreaData;
end;

procedure TPathForm.HSnapValueChange(Sender: TObject);
begin
  if updating then
    Exit;
  if HSnapValue.Value <> thepath.snapx then
  begin
    thepath.snapx := HSnapValue.Value;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.VSnapValueChange(Sender: TObject);
begin
  if updating then
    Exit;
  if VSnapValue.Value <> thepath.snapy then
  begin
    thepath.snapy := VSnapValue.Value;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.GridBtnClick(Sender: TObject);
begin
  showgrid := GridBtn.Down;
  DrawPath;
end;

procedure TPathForm.RoomBtnClick(Sender: TObject);
var
  res: Integer;
begin
  inmenu := True;
  res := ResourceTree_ShowPopupMenu(4, 'No Room');
  inmenu := False;
  if res <> -100 then
  begin
    thepath.backroom := res;
    CreateRoomImage;
    DrawPath;
  end;
end;

procedure TPathForm.NameEditChange(Sender: TObject);
begin
  if Path_Name(theindex) <> NameEdit.Text then
  begin
    Caption := 'Path Properties: ' + NameEdit.Text;
    Path_SetName(theindex, NameEdit.Text);
    ResourceTree_Repaint;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.PointListClick(Sender: TObject);
begin
  ShowPoint;
  DrawPath;
end;

procedure TPathForm.AddBtnClick(Sender: TObject);
begin
  Undo_Save;
  thepath.AddPoint(XValue.Value, YValue.Value, SpeedValue.Value);
  FillInList;
  PointList.ItemIndex := thepath.numb - 1;
  ShowPoint;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.InsertBtnClick(Sender: TObject);
begin
  if PointList.ItemIndex < 0 then
    Exit;
  Undo_Save;
  thepath.InsertPoint(PointList.ItemIndex, XValue.Value, YValue.Value, SpeedValue.Value);
  FillInList;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.DeleteBtnClick(Sender: TObject);
begin
  if PointList.ItemIndex < 0 then
    Exit;
  Undo_Save;
  thepath.DeletePoint(PointList.ItemIndex);
  FillInList;
  DrawPath;
  Path_SetChanged(theindex);
  changed := True;
end;

procedure TPathForm.ChangeBtnClick(Sender: TObject);
begin
  if updating then
    Exit;
  if PointList.ItemIndex < 0 then
    Exit;
  if XValue.Value >= 100000 then
    XValue.Value := 99999;
  if YValue.Value >= 100000 then
    YValue.Value := 99999;
  if (XValue.Value <> Round(thepath.points[PointList.ItemIndex].x)) or
     (YValue.Value <> Round(thepath.points[PointList.ItemIndex].y)) or
     (SpeedValue.Value <> Round(thepath.points[PointList.ItemIndex].sp)) then
  begin
    Undo_Save;
    thepath.ChangePoint(PointList.ItemIndex, XValue.Value, YValue.Value, SpeedValue.Value);
    FillInList;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.PrecisionValueChange(Sender: TObject);
begin
  if updating then
    Exit;
  if PointList.ItemIndex < 0 then
    Exit;
  if PrecisionValue.Value <> thepath.precision then
  begin
    Undo_Save;
    thepath.precision := PrecisionValue.Value;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.KindGroupClick(Sender: TObject);
begin
  if KindGroup.ItemIndex <> thepath.kind then
  begin
    Undo_Save;
    thepath.kind := KindGroup.ItemIndex;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.ClosedCheckClick(Sender: TObject);
begin
  if ClosedCheck.Checked <> thepath.closed then
  begin
    Undo_Save;
    thepath.closed := ClosedCheck.Checked;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

function TPathForm.FindNearestPoint(x, y: Real): Integer;
var
  i: Integer;
  best, d: Real;
begin
  Result := -1;
  best := 100000000;
  for i := 0 to thepath.numb - 1 do
  begin
    d := Sqr(x - thepath.points[i].x) + Sqr(y - thepath.points[i].y);
    if (d < best) and (d < 100) then
    begin
      best := d;
      Result := i;
    end;
  end;
end;

procedure TPathForm.PathImageMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  xx, yy, ind: Integer;
  sp: Real;
begin
  xx := X + xoff;
  yy := Y + yoff;
  if not (ssAlt in Shift) then
  begin
    if thepath.snapx > 0 then
      xx := Round(xx / thepath.snapx) * thepath.snapx;
    if thepath.snapy > 0 then
      yy := Round(yy / thepath.snapy) * thepath.snapy;
  end;

  case Button of
    mbLeft:
      begin
        if ssShift in Shift then
        begin
          ind := FindNearestPoint(X + xoff, Y + yoff);
          if ind < 0 then
            Exit;
          Undo_Save;
          thepath.InsertPoint(ind, xx, yy, thepath.points[ind].sp);
        end
        else
        begin
          Undo_Save;
          ind := FindNearestPoint(X + xoff, Y + yoff);
          if ind < 0 then
          begin
            ind := thepath.numb;
            if ind <> 0 then
              sp := thepath.points[ind - 1].sp
            else
              sp := 100;
            thepath.AddPoint(xx, yy, sp);
          end;
        end;
        FillInList;
        PointList.ItemIndex := ind;
        ShowPoint;
        DrawPath;
        moving := True;
        Path_SetChanged(theindex);
        changed := True;
      end;

    mbRight:
      begin
        ind := FindNearestPoint(X + xoff, Y + yoff);
        if ind < 0 then
          Exit;
        Undo_Save;
        thepath.DeletePoint(ind);
        FillInList;
        DrawPath;
        Path_SetChanged(theindex);
        changed := True;
      end;

    mbMiddle:
      begin
        panStartX := X;
        panStartY := Y;
        panOrigXOff := xoff;
        panOrigYOff := yoff;
        panning := True;
        CreateRoomImage;
        DrawPath;
        ShowAreaData;
        SetCapture(Handle);
      end;
  end;
end;

procedure TPathForm.PathImageMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  xx, yy: Integer;
begin
  if panning then
  begin
    xoff := panOrigXOff + panStartX - X;
    yoff := panOrigYOff + panStartY - Y;
    CreateRoomImage;
    DrawPath;
    ShowAreaData;
    Exit;
  end;

  xx := X + xoff;
  yy := Y + yoff;
  if not (ssAlt in Shift) then
  begin
    if thepath.snapx > 0 then
      xx := Round(xx / thepath.snapx) * thepath.snapx;
    if thepath.snapy > 0 then
      yy := Round(yy / thepath.snapy) * thepath.snapy;
  end;
  StatusBar1.Panels[0].Text := 'x: ' + IntToStr(xx);
  StatusBar1.Panels[1].Text := 'y: ' + IntToStr(yy);
  if moving and (PointList.ItemIndex >= 0) then
  begin
    thepath.ChangePoint(PointList.ItemIndex, xx, yy, thepath.points[PointList.ItemIndex].sp);
    ShowPoint;
    DrawPath;
    Path_SetChanged(theindex);
    changed := True;
  end;
end;

procedure TPathForm.PathImageMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbMiddle then
  begin
    panning := False;
    ReleaseCapture;
  end
  else
  begin
    FillInList;
    moving := False;
  end;
end;

procedure TPathForm.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if panning then
    PathImageMouseMove(Sender, Shift, X - Panel1.Width, Y - ToolBar1.Height);
end;

procedure TPathForm.FormMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  if panning then
    PathImageMouseUp(Sender, Button, Shift, X - Panel1.Width, Y - ToolBar1.Height);
end;

procedure TPathForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var
  res: Integer;
begin
  if inmenu then
  begin
    CloseAction := caNone;
    Exit;
  end;
  if changed and pref_warning and (ModalResult <> mrOk) then
  begin
    res := MessageDlg('Save the changes to ' + Path_Name(theindex) + '?',
      mtWarning, [mbYes, mbNo, mbCancel], 0);
    if res = mrCancel then
    begin
      CloseAction := caNone;
      Exit;
    end;
    if res = mrNo then
    begin
      thepath.Assign(backup);
      Path_SetName(theindex, backupname);
    end;
  end;
  CloseAction := caFree;
  backup.Free;
  backup := nil;
  undopath.Free;
  undopath := nil;
  roomimage.Free;
  roomimage := nil;
  Path_Properties_Closed(theindex);
end;

procedure TPathForm.FormResize(Sender: TObject);
begin
  if thepath <> nil then
  begin
    if (PathImage.Width > 0) and (PathImage.Height > 0) then
    begin
      PathImage.Picture.Bitmap.Width := PathImage.Width;
      PathImage.Picture.Bitmap.Height := PathImage.Height;
      CreateRoomImage;
      DrawPath;
      ShowAreaData;
    end;
  end;
end;

procedure TPathForm.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TPathForm.FormActivate(Sender: TObject);
begin
  if thepath <> nil then
  begin
    CreateRoomImage;
    DrawPath;
  end;
end;

procedure TPathForm.FormCreate(Sender: TObject);
begin
  Constraints.MinHeight := Height;
  Constraints.MinWidth := Width;
end;

end.
