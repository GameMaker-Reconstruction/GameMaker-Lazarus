unit Background_Form;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  Buttons, MOcomponents,
  BM32_Bitmap, Background_Class;

type
  TBackgroundForm = class(TForm)
    Panel1: TPanel;
    OKBtn: TBitBtn;
    ScrollBox1: TScrollBox;
    BackgroundImage: TImage;
    NameEdit: TEdit;
    NameLabel: TLabel;
    WidthLabel: TLabel;
    HeightLabel: TLabel;
    FileBtn: TBitBtn;
    EditBtn: TBitBtn;
    TilePropertyGroup: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label3: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    TileHeightValue: TValueEdit;
    TileWidthValue: TValueEdit;
    TileVSepValue: TValueEdit;
    TileHSepValue: TValueEdit;
    TileYoffValue: TValueEdit;
    TileXoffValue: TValueEdit;
    TileSetCheck: TCheckBox;
    SaveBtn: TBitBtn;
    SaveBackgroundDialog: TSaveDialog;
    procedure OKBtnClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FileBtnClick(Sender: TObject);
    procedure EditBtnClick(Sender: TObject);
    procedure NameEditChange(Sender: TObject);
    procedure TileSetCheckClick(Sender: TObject);
    procedure TileWidthValueChange(Sender: TObject);
    procedure TileHeightValueChange(Sender: TObject);
    procedure TileXoffValueChange(Sender: TObject);
    procedure TileYoffValueChange(Sender: TObject);
    procedure TileHSepValueChange(Sender: TObject);
    procedure TileVSepValueChange(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
  private
    theback: CBackground;
    backupback: CBackground;
    backupname: string;
    ischanged: Boolean;
    theindex: Integer;
    procedure FillInPicture;
    procedure FillInForm;
    procedure OnBackgroundPreviewLoad(Sender: TObject; const AFileName: string;
      AMakeOpaque, ARemoveBack, ASmoothEdges: Boolean;
      out AWidth, AHeight, ASubImages: Integer;
      ADestBitmap: TBitmap; var AHandled: Boolean);
  public
    { Public declarations }
  end;

function Background_ShowForm(ind: Integer): TBackgroundForm;

implementation

uses
  Background_Main, Resource_Tree, Maker_Preferences, Maker_Form,
  ImageEditor_Form, Editor_TransparencyForm,
  Support_File, Support_PictureDialog, BM32_Color, BM32_Effect;

{$R *.lfm}

function Background_ShowForm(ind: Integer): TBackgroundForm;
begin
  Result := TBackgroundForm.Create(nil);
  with Result do
  begin
    if MainForm <> nil then
      MainForm.CorrectMDIPosition(Result);
    TileSetCheck.Visible := pref_advanced;
    TilePropertyGroup.Visible := pref_advanced;
    theback := Background_Data(ind);
    theindex := ind;
    backupback := CBackground.Create;
    backupback.Assign(theback);
    backupname := Background_Name(ind);
    ischanged := False;
    FillInForm;
    ModalResult := mrCancel;
  end;
end;

procedure TBackgroundForm.OnBackgroundPreviewLoad(Sender: TObject;
  const AFileName: string; AMakeOpaque, ARemoveBack, ASmoothEdges: Boolean;
  out AWidth, AHeight, ASubImages: Integer;
  ADestBitmap: TBitmap; var AHandled: Boolean);
var
  tmpBg: CBackground;
  checker: TBitmap32;
  bmp: TBitmap;
begin
  AHandled := False;
  AWidth := 0;
  AHeight := 0;
  ASubImages := 1;
  tmpBg := CBackground.Create;
  try
    if tmpBg.LoadFromFile(AFileName) and (tmpBg.width > 0) and (tmpBg.height > 0) then
    begin
      if AMakeOpaque then
        BM32_RemoveTransparency(tmpBg.image);
      if ARemoveBack then
        BM32_RemoveBackground(tmpBg.image, 0);
      if ASmoothEdges then
        BM32_SmoothEdges(tmpBg.image);
      AWidth := tmpBg.width;
      AHeight := tmpBg.height;
      checker := CreateTransparencyBitmap32(tmpBg.width, tmpBg.height);
      try
        checker.Draw(0, 0, tmpBg.image, bmBlend);
        bmp := checker.CreateBitmap;
        try
          ADestBitmap.Assign(bmp);
          AHandled := True;
        finally
          bmp.Free;
        end;
      finally
        checker.Free;
      end;
    end;
  finally
    tmpBg.Free;
  end;
end;

procedure TBackgroundForm.FillInPicture;
var
  checker: TBitmap32;
  bmp, picbmp: TBitmap;
  nx, ny, i, j, x, y: Integer;
begin
  if (theback.width <= 0) or (theback.height <= 0) then
  begin
    BackgroundImage.Picture.Clear;
    BackgroundImage.Visible := False;
    Exit;
  end;

  checker := CreateTransparencyBitmap32(theback.width, theback.height);
  try
    checker.Draw(0, 0, theback.image, bmBlend);
    bmp := checker.CreateBitmap;
    try
      BackgroundImage.Picture.Assign(bmp);
    finally
      bmp.Free;
    end;
  finally
    checker.Free;
  end;

  if theback.tileset and (theback.tilewidth > 2) and (theback.tileheight > 2) then
  begin
    picbmp := BackgroundImage.Picture.Bitmap;
    picbmp.Canvas.Pen.Color := clWhite;
    picbmp.Canvas.Pen.Mode := pmXor;
    picbmp.Canvas.Pen.Width := 1;
    picbmp.Canvas.Brush.Style := bsClear;
    nx := (picbmp.Width div theback.tilewidth) + 1;
    ny := (picbmp.Height div theback.tileheight) + 1;
    for i := 0 to nx do
    begin
      for j := 0 to ny do
      begin
        x := theback.tilehoff + i * (theback.tilewidth + theback.tilehsep);
        y := theback.tilevoff + j * (theback.tileheight + theback.tilevsep);
        picbmp.Canvas.Rectangle(x, y, x + theback.tilewidth, y + theback.tileheight);
      end;
    end;
  end;
  BackgroundImage.Visible := True;
end;

procedure TBackgroundForm.FillInForm;
begin
  NameEdit.Text := Background_Name(theindex);
  Caption := 'Background Properties: ' + NameEdit.Text;
  WidthLabel.Caption := 'Width: ' + IntToStr(theback.width);
  HeightLabel.Caption := 'Height: ' + IntToStr(theback.height);
  FillInPicture;
  TileSetCheck.Checked := theback.tileset;
  TileWidthValue.Value := theback.tilewidth;
  TileHeightValue.Value := theback.tileheight;
  TileXoffValue.Value := theback.tilehoff;
  TileYoffValue.Value := theback.tilevoff;
  TileHSepValue.Value := theback.tilehsep;
  TileVSepValue.Value := theback.tilevsep;
  if pref_advanced and theback.tileset then
  begin
    Panel1.Width := TilePropertyGroup.Left + TilePropertyGroup.Width + 8;
    TilePropertyGroup.Visible := True;
  end
  else
  begin
    Panel1.Width := TilePropertyGroup.Left;
    TilePropertyGroup.Visible := False;
  end;
end;

procedure TBackgroundForm.NameEditChange(Sender: TObject);
begin
  if NameEdit.Text <> Background_Name(theindex) then
  begin
    Caption := 'Background Properties: ' + NameEdit.Text;
    Background_SetName(theindex, NameEdit.Text);
    ResourceTree_Repaint;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.FileBtnClick(Sender: TObject);
var
  dlg: TMyOpenPictureDialog;
  tmpBg: CBackground;
begin
  dlg := TMyOpenPictureDialog.CreateKind(pdBackground);
  try
    dlg.OnPreviewLoad := OnBackgroundPreviewLoad;
    if (pref_backgrounddir <> '') and DirectoryExists(pref_backgrounddir) then
      dlg.InitialDir := pref_backgrounddir;
    if dlg.Execute then
    begin
      pref_backgrounddir := ExtractFilePath(dlg.FileName);
      tmpBg := CBackground.Create;
      try
        tmpBg.Assign(theback);
        if tmpBg.LoadFromFile(dlg.FileName) then
        begin
          if dlg.MakeOpaque then
            BM32_RemoveTransparency(tmpBg.image);
          if dlg.RemoveBackground then
            BM32_RemoveBackground(tmpBg.image, 0);
          if dlg.SmoothEdges then
            BM32_SmoothEdges(tmpBg.image);
          theback.Assign(tmpBg);
          Background_SetChanged(theindex);
          ischanged := True;
          FillInForm;
          Background_Icon_Changed(theindex);
        end
        else
          ShowMessage('Failed to load the file.');
      finally
        tmpBg.Free;
      end;
    end;
  finally
    dlg.Free;
  end;
end;

procedure TBackgroundForm.SaveBtnClick(Sender: TObject);
begin
  if (pref_backgrounddir <> '') and DirectoryExists(pref_backgrounddir) then
    SaveBackgroundDialog.InitialDir := pref_backgrounddir;
  if SaveBackgroundDialog.Execute then
  begin
    pref_backgrounddir := ExtractFilePath(SaveBackgroundDialog.FileName);
    if not theback.SaveToBackgroundFile(SaveBackgroundDialog.FileName) then
      ShowMessage('Failed to save the background file.');
  end;
end;

procedure TBackgroundForm.EditBtnClick(Sender: TObject);
var
  bm: TBitmap32;
  nextact: Integer;
begin
  bm := TBitmap32.Create(theback.image);
  try
    if (bm.Width = 0) and (bm.Height = 0) then
      bm.Resize(64, 64, c32Transparent);
    nextact := 0;
    if Image_Edit(bm, Background_Name(theindex), True, True, False, False, nextact) then
    begin
      theback.AssignBitmap(bm);
      Background_SetChanged(theindex);
      ischanged := True;
      FillInPicture;
      WidthLabel.Caption := 'Width: ' + IntToStr(theback.width);
      HeightLabel.Caption := 'Height: ' + IntToStr(theback.height);
      Background_Icon_Changed(theindex);
    end;
  finally
    bm.Free;
  end;
end;

procedure TBackgroundForm.TileSetCheckClick(Sender: TObject);
begin
  if TileSetCheck.Checked <> theback.tileset then
  begin
    theback.tileset := TileSetCheck.Checked;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileWidthValueChange(Sender: TObject);
begin
  if TileWidthValue.Value <> theback.tilewidth then
  begin
    theback.tilewidth := TileWidthValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileHeightValueChange(Sender: TObject);
begin
  if TileHeightValue.Value <> theback.tileheight then
  begin
    theback.tileheight := TileHeightValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileXoffValueChange(Sender: TObject);
begin
  if TileXoffValue.Value <> theback.tilehoff then
  begin
    theback.tilehoff := TileXoffValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileYoffValueChange(Sender: TObject);
begin
  if TileYoffValue.Value <> theback.tilevoff then
  begin
    theback.tilevoff := TileYoffValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileHSepValueChange(Sender: TObject);
begin
  if TileHSepValue.Value <> theback.tilehsep then
  begin
    theback.tilehsep := TileHSepValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.TileVSepValueChange(Sender: TObject);
begin
  if TileVSepValue.Value <> theback.tilevsep then
  begin
    theback.tilevsep := TileVSepValue.Value;
    FillInForm;
    Background_SetChanged(theindex);
    ischanged := True;
  end;
end;

procedure TBackgroundForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
var
  res: Integer;
begin
  if ischanged and pref_warning and (ModalResult <> mrOk) then
  begin
    res := MessageDlg(
      StringReplace('Save the changes to background \1?', '\1', Background_Name(theindex), [rfReplaceAll]),
      mtWarning, [mbYes, mbNo, mbCancel], 0);
    if res = mrCancel then
    begin
      CloseAction := caNone;
      Exit;
    end;
    if res = mrNo then
    begin
      theback.Assign(backupback);
      Background_SetName(theindex, backupname);
    end;
  end;
  CloseAction := caFree;
  backupback.Free;
  Background_Properties_Closed(theindex);
end;

procedure TBackgroundForm.OKBtnClick(Sender: TObject);
begin
  ModalResult := mrOk;
  Close;
end;

end.
