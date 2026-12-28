unit CodeEditor_Completion;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Forms, Controls, Graphics, StdCtrls,
  {$IFDEF WINDOWS}Windows,{$ENDIF} LCLType, LCLIntf;

type
  THelpItem = record
    kind: string;
    color: Integer;
    name: string;
    args: string;
  end;

  THelpList = class(TCustomControl)
  private
    vbar: TScrollBar;
    vislines: Integer;
    lineheight: Integer;
    selected: Integer;
    prefix: string;
    items: array of THelpItem;
    editor: TCustomControl;
    procedure ScrollChange(Sender: TObject);
    procedure HandleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HandleMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure HandleDblClick(Sender: TObject);
  protected
    procedure Resize; override;
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetCount: Integer;
    procedure AddHelpItem(const kind, name: string; color: Integer; const args: string);
    procedure CreateList(const pref: string);
    procedure ShowSelected;
  end;

  TCompletionForm = class(TForm)
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormUTF8KeyPress(Sender: TObject; var UTF8Key: TUTF8Char);
    procedure FormMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure FormResize(Sender: TObject);
  private
    helplist: THelpList;
    FUpdatingBounds: Boolean;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    procedure ShowCompletion(const str: string; x, y: Integer);
    procedure HideCompletion;
    function IsVisible: Boolean; reintroduce;
    procedure MoveUp;
    procedure MoveDown;
    function GetSelected: string;
  end;

var
  CompletionForm: TCompletionForm;

function Completion_Create(ed: TCustomControl): TCompletionForm;
function Completion_FunctionHelp(const name: string): string;

implementation

uses
  Math, Maker_Preferences, CodeEditor_Color, CodeEditor_Control,
  Extension_Main, Constant_Main, Trigger_Main, Script_Main, Sprite_Main,
  Background_Main, Sound_Main, Path_Main, Font_Main, Object_Main,
  TimeLine_Main, Room_Main;

{$R *.lfm}

var
  comp_funcs: TStringList = nil;
  comp_func_args: TStringList = nil;
  comp_consts: TStringList = nil;
  comp_vars: TStringList = nil;

procedure Completion_Init;
var
  fn, s: string;
  list: TStringList;
  i, p, len, kind: Integer;
begin
  comp_funcs := TStringList.Create;
  comp_func_args := TStringList.Create;
  comp_consts := TStringList.Create;
  comp_vars := TStringList.Create;

  list := TStringList.Create;
  try
    fn := ExtractFilePath(ParamStr(0)) + 'fnames';
    if FileExists(fn) then
      list.LoadFromFile(fn);
    for i := list.Count - 1 downto 0 do
    begin
      s := Trim(list[i]);
      list[i] := s;
      if (s = '') or (s[1] = '#') or (s[1] = '/') then
        list.Delete(i);
    end;
    list.Sort;

    for i := 0 to list.Count - 1 do
    begin
      s := list[i];
      len := Length(s);
      kind := COL_VARIABLE;

      p := Pos('#', s);
      if p > 0 then
      begin
        len := p - 1;
        kind := COL_CONSTANT;
      end
      else
      begin
        p := Pos('*', s);
        if p > 0 then
        begin
          len := p - 1;
          kind := COL_VARIABLE;
        end
        else
        begin
          p := Pos('(', s);
          if p > 0 then
          begin
            len := p - 1;
            kind := COL_FUNCTION;
          end;
        end;
      end;

      if kind = COL_CONSTANT then
        comp_consts.Add(Copy(s, 1, len))
      else if kind = COL_VARIABLE then
        comp_vars.Add(Copy(s, 1, len))
      else
      begin
        comp_funcs.Add(Copy(s, 1, len));
        comp_func_args.Add(Copy(s, len + 1, Length(s)));
      end;
    end;
  finally
    list.Free;
  end;
end;

function Completion_FunctionHelp(const name: string): string;
var
  i: Integer;
  tmp: TStringList;
  s: string;
begin
  Result := '';
  if comp_funcs <> nil then
  begin
    for i := 0 to comp_funcs.Count - 1 do
      if comp_funcs[i] = name then
      begin
        Result := comp_funcs[i] + comp_func_args[i];
        Exit;
      end;
  end;
  if Extension_Function_Exists(name) then
  begin
    tmp := TStringList.Create;
    try
      Extension_HelpLines(name, tmp);
      for i := 0 to tmp.Count - 1 do
      begin
        s := tmp[i];
        if (s = name) or (Pos(name + '(', s) = 1) then
        begin
          Result := s;
          Exit;
        end;
      end;
    finally
      tmp.Free;
    end;
  end;
end;

function Completion_Create(ed: TCustomControl): TCompletionForm;
begin
  Result := TCompletionForm.Create(ed);
  if Result.helplist <> nil then
    Result.helplist.editor := ed;
end;

{ THelpList }

constructor THelpList.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if AOwner is TWinControl then
    Parent := TWinControl(AOwner);
  Align := alClient;
  DoubleBuffered := True;
  lineheight := 14;
  vislines := 6;
  selected := 0;
  prefix := '';

  vbar := TScrollBar.Create(Self);
  vbar.Parent := Self;
  vbar.Kind := sbVertical;
  vbar.Align := alRight;
  vbar.OnChange := ScrollChange;

  OnMouseDown := HandleMouseDown;
  OnMouseMove := HandleMouseMove;
  OnDblClick := HandleDblClick;
end;

destructor THelpList.Destroy;
begin
  SetLength(items, 0);
  inherited Destroy;
end;

function THelpList.GetCount: Integer;
begin
  Result := Length(items);
end;

procedure THelpList.ScrollChange(Sender: TObject);
begin
  Refresh;
end;

procedure THelpList.HandleMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  idx: Integer;
begin
  if ssLeft in Shift then
  begin
    if lineheight <= 0 then
      Exit;
    idx := vbar.Position + (Y - 2) div lineheight;
    selected := idx;
    if selected >= GetCount then
      selected := GetCount - 1;
    if selected < 0 then
      selected := 0;
    Refresh;
  end;
end;

procedure THelpList.HandleMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  idx: Integer;
begin
  if ssLeft in Shift then
  begin
    if lineheight <= 0 then
      Exit;
    idx := vbar.Position + (Y - 2) div lineheight;
    selected := idx;
    if selected >= GetCount then
      selected := GetCount - 1;
    if selected < 0 then
      selected := 0;
    ShowSelected;
    Refresh;
  end;
end;

procedure THelpList.HandleDblClick(Sender: TObject);
var
  pt: TPoint;
  idx: Integer;
begin
  if lineheight <= 0 then
    Exit;
  pt := ScreenToClient(Mouse.CursorPos);
  idx := vbar.Position + (pt.Y - 2) div lineheight;
  selected := idx;
  if selected >= GetCount then
    selected := GetCount - 1;
  if selected < 0 then
    selected := 0;
  Refresh;
  if editor is TEditor then
    TEditor(editor).ReplaceCompletion;
end;

procedure THelpList.Resize;
var
  cnt, maxpos: Integer;
begin
  inherited Resize;
  if HandleAllocated then
    lineheight := Canvas.TextHeight('H') + 1
  else
    lineheight := 14;
  if lineheight < 1 then
    lineheight := 14;
  vislines := Height div lineheight;
  if vislines < 1 then
    vislines := 1;

  cnt := GetCount;
  vbar.Visible := cnt > vislines;
  if vbar.Visible then
  begin
    maxpos := cnt - vislines;
    if maxpos < 0 then
      maxpos := 0;
    if vbar.Position > maxpos then
      vbar.Position := maxpos;
    vbar.Min := 0;
    vbar.Max := cnt - 1;
    vbar.LargeChange := vislines;
    vbar.PageSize := vislines;
  end
  else
    vbar.Position := 0;
end;

procedure THelpList.Paint;
var
  i, firstIdx, lastIdx, y, argX: Integer;
  textCol: TColor;
begin
  Canvas.Brush.Style := bsSolid;
  Canvas.Brush.Color := clBtnFace;
  Canvas.FillRect(ClientRect);

  Canvas.Pen.Color := clBtnShadow;
  Canvas.Brush.Style := bsClear;
  Canvas.Rectangle(0, 0, ClientWidth, ClientHeight);

  if GetCount = 0 then
    Exit;
  if lineheight <= 0 then
    lineheight := 14;

  firstIdx := vbar.Position;
  lastIdx := GetCount - 1;
  if lastIdx > firstIdx + vislines then
    lastIdx := firstIdx + vislines;

  for i := firstIdx to lastIdx do
  begin
    y := 2 + (i - firstIdx) * lineheight;
    if i = selected then
    begin
      Canvas.Brush.Style := bsSolid;
      Canvas.Brush.Color := clNavy;
      Canvas.FillRect(Classes.Rect(1, y, ClientWidth - 1, y + lineheight));
      textCol := clWhite;
    end
    else
      textCol := clBlack;

    Canvas.Brush.Style := bsClear;
    Canvas.Font.Style := [];
    if i = selected then
      Canvas.Font.Color := clWhite
    else
      Canvas.Font.Color := Color_GetColor(items[i].color);
    Canvas.TextOut(4, y, items[i].kind);

    Canvas.Font.Style := [fsBold];
    Canvas.Font.Color := textCol;
    Canvas.TextOut(72, y, items[i].name);

    argX := 76 + Canvas.TextWidth(items[i].name);
    Canvas.Font.Style := [];
    Canvas.Font.Color := textCol;
    Canvas.TextOut(argX, y, items[i].args);
  end;
end;

procedure THelpList.AddHelpItem(const kind, name: string; color: Integer;
  const args: string);
var
  n: Integer;
begin
  n := Length(items);
  SetLength(items, n + 1);
  items[n].kind := kind;
  items[n].color := color;
  items[n].name := name;
  items[n].args := args;
end;

procedure THelpList.CreateList(const pref: string);
var
  i, p: Integer;
  tmp: TStringList;
  s, nm: string;
begin
  SetLength(items, 0);
  tmp := TStringList.Create;
  try
    // Built-in functions
    if comp_funcs <> nil then
      for i := 0 to comp_funcs.Count - 1 do
        if Pos(pref, comp_funcs[i]) = 1 then
          AddHelpItem('function', comp_funcs[i], COL_FUNCTION, comp_func_args[i]);

    // Extension functions
    tmp.Clear;
    Extension_HelpLines(pref, tmp);
    tmp.Sort;
    for i := 0 to tmp.Count - 1 do
    begin
      s := tmp[i];
      if Pos(pref, s) = 1 then
      begin
        p := Pos('(', s);
        if p > 0 then
          AddHelpItem('function (ext)', Copy(s, 1, p - 1), COL_FUNCTION, Copy(s, p, Length(s)))
        else
          AddHelpItem('function (ext)', s, COL_FUNCTION, '');
      end;
    end;

    // Built-in variables
    if comp_vars <> nil then
      for i := 0 to comp_vars.Count - 1 do
        if Pos(pref, comp_vars[i]) = 1 then
          AddHelpItem('variable', comp_vars[i], COL_VARIABLE, '');

    // Built-in constants
    if comp_consts <> nil then
      for i := 0 to comp_consts.Count - 1 do
        if Pos(pref, comp_consts[i]) = 1 then
          AddHelpItem('constant', comp_consts[i], COL_CONSTANT, '');

    // Extension constants
    tmp.Clear;
    Extension_Constant_Names(tmp);
    tmp.Sort;
    for i := 0 to tmp.Count - 1 do
      if Pos(pref, tmp[i]) = 1 then
        AddHelpItem('constant (ext)', tmp[i], COL_CONSTANT, '');

    // User-defined constants (Constant_Main)
    for i := 0 to Constant_Main.const_numb - 1 do
      if Pos(pref, Constant_Main.const_name[i]) = 1 then
        AddHelpItem('constant (own)', Constant_Main.const_name[i], COL_CONSTANT, '');

    // Triggers
    for i := 0 to Trigger_Number - 1 do
      if Trigger_Exists(i) then
      begin
        nm := Trigger_Constant(i);
        if nm = '' then
          nm := Trigger_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('trigger', nm, COL_CONSTANT, '');
      end;

    // Scripts
    for i := 0 to Script_Number - 1 do
      if Script_Exists(i) then
      begin
        nm := Script_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('script', nm, COL_SCRIPT, '(...)');
      end;

    // Sprites
    for i := 0 to Sprite_Number - 1 do
      if Sprite_Exists(i) then
      begin
        nm := Sprite_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('sprite', nm, COL_RESOURCE, '');
      end;

    // Backgrounds
    for i := 0 to Background_Number - 1 do
      if Background_Exists(i) then
      begin
        nm := Background_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('background', nm, COL_RESOURCE, '');
      end;

    // Sounds
    for i := 0 to Sound_Number - 1 do
      if Sound_Exists(i) then
      begin
        nm := Sound_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('sound', nm, COL_RESOURCE, '');
      end;

    // Paths
    for i := 0 to Path_Number - 1 do
      if Path_Exists(i) then
      begin
        nm := Path_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('path', nm, COL_RESOURCE, '');
      end;

    // Fonts
    for i := 0 to Font_Number - 1 do
      if Font_Exists(i) then
      begin
        nm := Font_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('font', nm, COL_RESOURCE, '');
      end;

    // Objects
    for i := 0 to Object_Number - 1 do
      if Object_Exists(i) then
      begin
        nm := Object_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('object', nm, COL_RESOURCE, '');
      end;

    // Time lines
    for i := 0 to TimeLine_Number - 1 do
      if TimeLine_Exists(i) then
      begin
        nm := TimeLine_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('time line', nm, COL_RESOURCE, '');
      end;

    // Rooms
    for i := 0 to Room_Number - 1 do
      if Room_Exists(i) then
      begin
        nm := Room_Name(i);
        if Pos(pref, nm) = 1 then
          AddHelpItem('room', nm, COL_RESOURCE, '');
      end;
  finally
    tmp.Free;
  end;

  vbar.Position := 0;
  selected := 0;
  Resize;
  Refresh;
end;

procedure THelpList.ShowSelected;
var
  pos: Integer;
begin
  pos := vbar.Position;
  if selected < pos then
    vbar.Position := selected
  else if selected >= pos + vislines then
    vbar.Position := Max(0, selected - vislines + 1);
end;

{ TCompletionForm }

procedure TCompletionForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  {$IFDEF WINDOWS}
  Params.Style := (Params.Style and (not WS_CAPTION)) or WS_POPUP;
  Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW or WS_EX_NOACTIVATE;
  Params.WindowClass.style := Params.WindowClass.style or CS_DROPSHADOW;
  {$ENDIF}
end;

procedure TCompletionForm.FormCreate(Sender: TObject);
begin
  BorderStyle := bsNone;
  FUpdatingBounds := False;
  OnUTF8KeyPress := FormUTF8KeyPress;
  helplist := THelpList.Create(Self);
end;

procedure TCompletionForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (helplist <> nil) and (helplist.editor is TEditor) then
    TEditor(helplist.editor).HandleKeyDown(helplist.editor, Key, Shift);
  Key := 0;
end;

procedure TCompletionForm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (helplist <> nil) and (helplist.editor is TEditor) then
    TEditor(helplist.editor).HandleKeyPress(helplist.editor, Key);
  Key := #0;
end;

procedure TCompletionForm.FormUTF8KeyPress(Sender: TObject;
  var UTF8Key: TUTF8Char);
begin
  if (helplist <> nil) and (helplist.editor is TEditor) then
    TEditor(helplist.editor).HandleUTF8KeyPress(helplist.editor, UTF8Key);
  UTF8Key := '';
end;

procedure TCompletionForm.FormMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
var
  newPos: Integer;
begin
  if (helplist <> nil) and helplist.vbar.Visible then
  begin
    newPos := helplist.vbar.Position + 3;
    if newPos > helplist.GetCount - helplist.vislines then
      newPos := helplist.GetCount - helplist.vislines;
    if newPos < 0 then
      newPos := 0;
    helplist.vbar.Position := newPos;
    Handled := True;
  end;
end;

procedure TCompletionForm.FormMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
var
  newPos: Integer;
begin
  if (helplist <> nil) and helplist.vbar.Visible then
  begin
    newPos := helplist.vbar.Position - 3;
    if newPos < 0 then
      newPos := 0;
    helplist.vbar.Position := newPos;
    Handled := True;
  end;
end;

procedure TCompletionForm.FormResize(Sender: TObject);
begin
  if FUpdatingBounds then
    Exit;
  if Width >= 250 then
    pref_complwidth := Width;
  if Height >= 90 then
    pref_complheight := Height;
end;

procedure TCompletionForm.ShowCompletion(const str: string; x, y: Integer);
var
  w, h, px, py: Integer;
  listChanged, boundsChanged, wasVisible: Boolean;
begin
  if helplist = nil then
    Exit;
  listChanged := helplist.prefix <> str;
  if listChanged then
  begin
    helplist.prefix := str;
    helplist.CreateList(str);
  end;

  if (helplist.GetCount = 0) or
     ((helplist.GetCount = 1) and (helplist.items[0].name = str)) then
  begin
    Hide;
    Exit;
  end;

  w := pref_complwidth;
  if w < 250 then w := 410;
  h := pref_complheight;
  if h < 90 then h := 110;

  px := x;
  if px < 0 then px := 0;
  if px + w > Screen.DesktopWidth then
    px := Screen.DesktopWidth - w;
  if px < 0 then px := 0;

  py := y;
  if py < 0 then py := 0;
  if py + h > Screen.DesktopHeight then
    py := py - 20 - h;
  if py < 0 then py := 0;

  wasVisible := Visible;
  boundsChanged := (Left <> px) or (Top <> py) or (Width <> w) or (Height <> h);
  if (not wasVisible) or boundsChanged then
  begin
    FUpdatingBounds := True;
    try
      SetBounds(px, py, w, h);
      if not wasVisible then
        Visible := True;
      {$IFDEF WINDOWS}
      if HandleAllocated then
      begin
        Windows.EnableWindow(Handle, True);
        Windows.SetWindowPos(Handle, HWND_TOPMOST, px, py, w, h,
          SWP_NOACTIVATE or SWP_SHOWWINDOW);
      end;
      {$ENDIF}
    finally
      FUpdatingBounds := False;
    end;
    helplist.Resize;
    helplist.Refresh;
    if (not wasVisible) and (helplist.editor <> nil) and
       helplist.editor.CanFocus and (not helplist.editor.Focused) then
      helplist.editor.SetFocus;
  end
  else if listChanged then
  begin
    helplist.Resize;
    helplist.Refresh;
  end;
end;

procedure TCompletionForm.HideCompletion;
begin
  if helplist <> nil then
  begin
    helplist.prefix := '';
    SetLength(helplist.items, 0);
  end;
  Hide;
end;

function TCompletionForm.IsVisible: Boolean;
begin
  Result := Visible;
end;

procedure TCompletionForm.MoveUp;
begin
  if helplist = nil then
    Exit;
  if helplist.selected > 0 then
    Dec(helplist.selected);
  helplist.ShowSelected;
  helplist.Refresh;
end;

procedure TCompletionForm.MoveDown;
begin
  if helplist = nil then
    Exit;
  if helplist.selected < helplist.GetCount - 1 then
    Inc(helplist.selected);
  helplist.ShowSelected;
  helplist.Refresh;
end;

function TCompletionForm.GetSelected: string;
begin
  Result := '';
  if (helplist <> nil) and (helplist.selected >= 0) and
     (helplist.selected < Length(helplist.items)) then
    Result := helplist.items[helplist.selected].name;
end;

initialization
  Completion_Init;

finalization
  FreeAndNil(comp_funcs);
  FreeAndNil(comp_func_args);
  FreeAndNil(comp_consts);
  FreeAndNil(comp_vars);

end.
