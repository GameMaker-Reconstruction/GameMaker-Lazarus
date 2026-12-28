unit CodeEditor_Control;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Types, Controls, Graphics, Forms, StdCtrls, ExtCtrls,
  ComCtrls, Buttons, Menus, Dialogs, Clipbrd, Printers, PrintersDlgs,
  {$IFDEF WINDOWS}Windows,{$ENDIF} LCLType, LCLIntf, LMessages,
  CodeEditor_Color, CodeEditor_Completion, CodeEditor_Snippets;

type
  TUndo = class(TObject)
  public
    kind: Integer;
    lines: array of UnicodeString;
    firstline: Integer;
    lastline: Integer;
    rfirstline: Integer;
    rlastline: Integer;
    topline: Integer;
    leftcol: Integer;
    curline: Integer;
    curcol: Integer;
    selline: Integer;
    selcol: Integer;
  end;

  TEditor = class(TCustomControl)
  private
    hbar: TScrollBar;
    vbar: TScrollBar;
    carettimer: TTimer;
    statusbar: TStatusBar;
    opendlg: TOpenDialog;
    savedlg: TSaveDialog;
    printdlg: TPrintDialog;
    errpanel: TPanel;
    errbtn: TSpeedButton;
    popup: TPopupMenu;
    miCut: TMenuItem;
    miCopy: TMenuItem;
    miPaste: TMenuItem;
    miDelete: TMenuItem;
    miLineNumbers: TMenuItem;
    miColorCoding: TMenuItem;
    miCompletion: TMenuItem;
    miUndo: TMenuItem;
    miRedo: TMenuItem;
    miShowResource: TMenuItem;
    miSnippets: TMenuItem;
    snippetmenu: TPopupMenu;

    FOnChange: TNotifyEvent;
    FIsCode: Boolean;
    FOverwrite: Boolean;
    FCaretVisible: Boolean;
    FUpdatingScroll: Boolean;
    FMouseMode: Integer; // -1 none, 1 selecting, 2 clicked-in-sel, 3 dragging-sel

    lines: TCodeLines;
    charw: Integer;
    lineh: Integer;
    vislines: Integer;
    viscols: Integer;
    curline: Integer;
    curcol: Integer;
    topline: Integer;
    leftcol: Integer;
    selline: Integer;
    selcol: Integer;

    unmatchedBracket: Boolean;
    matchline: Integer;
    matchcol: Integer;

    helpBefore: string;
    helpCurrent: string;
    helpAfter: string;

    searchStr: UnicodeString;
    searchCase: Boolean;
    searchWhole: Boolean;

    undolist: array of TUndo;
    undomax: Integer;
    undopos: Integer;
    undolast: Integer;
    canundo_flag: Boolean;
    canredo_flag: Boolean;

    errline: Integer;
    errcol: Integer;
    FModified: Boolean;

    compform: TCompletionForm;
    compchecktimer: TTimer;
    compdelaytimer: TTimer;
    compForced: Boolean;
    compPending: Boolean;

    // Run-batching state for DrawLine
    runActive: Boolean;
    runX: Integer;
    runY: Integer;
    runBgMode: Integer;
    runColorIdx: Integer;
    runUseColor: Boolean;
    runWidthCells: Integer;
    runText: string;

    {$IFDEF WINDOWS}
    FLastImeX: Integer;
    FLastImeY: Integer;
    FLastImeFontSize: Integer;
    {$ENDIF}

    procedure DoChanged;
    function GetLineCount: Integer;
    procedure InitLines;
    procedure SetLineText(idx: Integer; const s: UnicodeString);
    procedure InsertLine(idx: Integer; const s: UnicodeString);
    function GetLineText(idx: Integer): UnicodeString;
    procedure SetAllText(const s: string);
    function GetAllText: string;
    function ColToVisualCol(ln, col: Integer): Integer;
    function PixelXToCol(ln, X: Integer; allowNegative: Boolean): Integer;

    procedure CreateErrorBar;
    procedure FixBottomAlignOrder;
    procedure CheckSyntax;
    procedure ErrBtnClick(Sender: TObject);

    procedure CreateStatusBar;
    procedure UpdateStatusBar;
    procedure StatusBarDrawPanel(StatusBar: TStatusBar; Panel: TStatusPanel;
      const Rect: TRect);

    procedure CreateScrollBars;
    procedure UpdateScrollBars;
    procedure VBarChange(Sender: TObject);
    procedure HBarChange(Sender: TObject);

    procedure CreatePopupMenu;
    function AddPopupItem(imgIdx: Integer; const cap: string; sc: TShortCut;
      evt: TNotifyEvent): TMenuItem;
    procedure PopupMenuPopup(Sender: TObject);
    procedure PopUndoClick(Sender: TObject);
    procedure PopRedoClick(Sender: TObject);
    procedure PopCutClick(Sender: TObject);
    procedure PopCopyClick(Sender: TObject);
    procedure PopPasteClick(Sender: TObject);
    procedure PopDeleteClick(Sender: TObject);
    procedure PopSelectAllClick(Sender: TObject);
    procedure PopIndentClick(Sender: TObject);
    procedure PopUnindentClick(Sender: TObject);
    procedure PopDecFontClick(Sender: TObject);
    procedure PopIncFontClick(Sender: TObject);
    procedure PopLineNumbersClick(Sender: TObject);
    procedure PopColorCodingClick(Sender: TObject);
    procedure PopCompletionClick(Sender: TObject);
    procedure PopShowResourceClick(Sender: TObject);

    procedure InitSnippets;
    procedure SnippetItemClick(Sender: TObject);

    procedure InitCompletion;
    procedure ResetCompletionTimer;
    procedure ShowCompletionNow(forced: Boolean);
    procedure HideCompletionNow;
    procedure CompCheckTimerTick(Sender: TObject);
    procedure CompDelayTimerTick(Sender: TObject);

    function CreateUndoItem(kind, firstln, lastln, rfirstln, rlastln: Integer): TUndo;
    procedure FreeUndoItem(var u: TUndo);
    procedure ApplyUndoItem(u: TUndo);
    procedure UndoInit;
    procedure UndoClear;
    procedure UndoPush(kind, firstln, lastln, rfirstln, rlastln: Integer);
    procedure DoUndo;
    procedure DoRedo;

    procedure EnsureCursorVisible;
    procedure ClearSelection;
    function IsInSelection(ln, col: Integer): Boolean;
    procedure GetLineSelection(ln: Integer; var c1, c2: Integer);
    procedure DeleteSelectedRange;
    procedure CopySelectionToList(list: TStringList);
    procedure InsertListAt(list: TStringList; ln, col: Integer);

    procedure UpdateFindAll;
    procedure UpdateFindRange(firstln, lastln: Integer);
    procedure UpdateFindLine(ln: Integer);
    function InternalFindFirst: Boolean;
    function InternalFindLast: Boolean;
    function InternalFindPrev: Boolean;
    function InternalFindNext: Boolean;
    procedure ReplaceCurrentMatch(const repl: UnicodeString);

    procedure FindMatchingBracket;
    procedure UpdateFunctionHelp;
    procedure UpdateFontMetrics;

    procedure FlushRun;
    procedure EmitChar(x, y, bgMode: Integer; const ci: TCharInfo);
    procedure DrawLine(ln: Integer);
    procedure DrawCaret;
    procedure CaretTimerTick(Sender: TObject);

    procedure PrintLine(x, y, ln: Integer);
    procedure DoPrint(const title: string);

    procedure InsertTab;
    procedure InsertUnicodeText(const txt: UnicodeString);

    procedure HandleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HandleMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure HandleMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure HandleMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure HandleMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure HandleDblClick(Sender: TObject);

    procedure WMGetDlgCode(var Msg: TLMNoParams); message LM_GETDLGCODE;
    {$IFDEF WINDOWS}
    procedure UpdateIMEPosition(force: Boolean);
    procedure WMImeStartComposition(var Msg: TLMessage); message WM_IME_STARTCOMPOSITION;
    {$ENDIF}
  protected
    procedure Resize; override;
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure SetText(const s: string);
    function GetText: string;
    procedure LoadFromFile;
    procedure SaveToFile;
    procedure PrintCode(const title: string);

    function HasSelection: Boolean;
    procedure CutToClipboard;
    procedure CopyToClipboard;
    function ClipboardCanPaste: Boolean;
    procedure PasteFromClipboard;
    procedure SelectAll;
    procedure DeleteSelection;
    procedure IndentSelection;
    procedure UnindentSelection;

    function CanUndo: Boolean;
    function CanRedo: Boolean;
    procedure Undo;
    procedure Redo;

    procedure SetSearch(const str: string; caseSens, wholeWord: Boolean);
    function FindFirst: Boolean;
    function FindLast: Boolean;
    function FindPrevious: Boolean;
    function FindNext: Boolean;
    function ReplaceFirst(const repl: string): Boolean;
    function ReplaceLast(const repl: string): Boolean;
    function ReplacePrevious(const repl: string): Boolean;
    function ReplaceNext(const repl: string): Boolean;
    function ReplaceAll(const repl: string): Boolean;

    procedure RefreshEditor;
    procedure GotoPosition(line, col: Integer);
    procedure ReplaceCompletion;
    procedure HandleKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure HandleKeyPress(Sender: TObject; var Key: Char);
    procedure HandleUTF8KeyPress(Sender: TObject; var UTF8Key: TUTF8Char);

    property IsCode: Boolean read FIsCode write FIsCode;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property LineCount: Integer read GetLineCount;
    property CursorLine: Integer read curline;
    property CursorCol: Integer read curcol;
  end;

implementation

uses
  Math, {$IFDEF WINDOWS}Imm,{$ENDIF} Maker_Preferences, Maker_Images, Code_Check,
  Script_Main, Object_Main, Sprite_Main, Sound_Main, Background_Main,
  Path_Main, Font_Main, TimeLine_Main, Room_Main;

function IsValidUTF8(const s: string): Boolean;
var
  i, len: Integer;
  b, b2, b3, b4: Byte;
begin
  Result := True;
  len := Length(s);
  i := 1;
  while i <= len do
  begin
    b := Byte(s[i]);
    if b < $80 then
      Inc(i)
    else if (b >= $C2) and (b <= $DF) then
    begin
      if (i + 1 > len) or ((Byte(s[i + 1]) and $C0) <> $80) then
        Exit(False);
      Inc(i, 2);
    end
    else if (b >= $E0) and (b <= $EF) then
    begin
      if i + 2 > len then
        Exit(False);
      b2 := Byte(s[i + 1]);
      b3 := Byte(s[i + 2]);
      if ((b2 and $C0) <> $80) or ((b3 and $C0) <> $80) then
        Exit(False);
      if (b = $E0) and (b2 < $A0) then
        Exit(False);
      if (b = $ED) and (b2 >= $A0) then
        Exit(False);
      Inc(i, 3);
    end
    else if (b >= $F0) and (b <= $F4) then
    begin
      if i + 3 > len then
        Exit(False);
      b2 := Byte(s[i + 1]);
      b3 := Byte(s[i + 2]);
      b4 := Byte(s[i + 3]);
      if ((b2 and $C0) <> $80) or ((b3 and $C0) <> $80) or ((b4 and $C0) <> $80) then
        Exit(False);
      if (b = $F0) and (b2 < $90) then
        Exit(False);
      if (b = $F4) and (b2 > $8F) then
        Exit(False);
      Inc(i, 4);
    end
    else
      Exit(False);
  end;
end;

function DecodeToUnicode(const s: string): UnicodeString;
{$IFDEF WINDOWS}
var
  n: Integer;
{$ENDIF}
begin
  if s = '' then
  begin
    Result := '';
    Exit;
  end;
  if IsValidUTF8(s) then
  begin
    Result := UTF8Decode(s);
    Exit;
  end;
  {$IFDEF WINDOWS}
  n := MultiByteToWideChar(CP_ACP, 0, PAnsiChar(s), Length(s), nil, 0);
  if n > 0 then
  begin
    SetLength(Result, n);
    MultiByteToWideChar(CP_ACP, 0, PAnsiChar(s), Length(s), PWideChar(Result), n);
    Exit;
  end;
  {$ENDIF}
  Result := UTF8Decode(s);
end;

function SpacesU(n: Integer): UnicodeString;
var
  i: Integer;
begin
  if n <= 0 then
    Result := ''
  else
  begin
    SetLength(Result, n);
    for i := 1 to n do
      Result[i] := ' ';
  end;
end;

function ExpandTabsU(const s: UnicodeString; tabSize: Integer): UnicodeString;
var
  i, len, tabCount, dst, k: Integer;
begin
  len := Length(s);
  if len = 0 then
  begin
    Result := '';
    Exit;
  end;
  if tabSize < 1 then
    tabSize := 1;
  tabCount := 0;
  for i := 1 to len do
    if s[i] = #9 then
      Inc(tabCount);
  if tabCount = 0 then
  begin
    Result := s;
    Exit;
  end;
  SetLength(Result, len + tabCount * (tabSize - 1));
  dst := 1;
  for i := 1 to len do
  begin
    if s[i] = #9 then
    begin
      for k := 1 to tabSize do
      begin
        Result[dst] := ' ';
        Inc(dst);
      end;
    end
    else
    begin
      Result[dst] := s[i];
      Inc(dst);
    end;
  end;
end;

function Utf8BytePosToCharCol(const line: UnicodeString; bytePos1Based: Integer): Integer;
var
  i, len, byteAcc, b: Integer;
  c: Word;
begin
  if bytePos1Based <= 1 then
    Exit(0);
  len := Length(line);
  byteAcc := 0;
  for i := 1 to len do
  begin
    c := Ord(line[i]);
    if c < $80 then
      b := 1
    else if c < $800 then
      b := 2
    else if (c >= $D800) and (c <= $DFFF) then
      b := 2
    else
      b := 3;
    if byteAcc + b >= bytePos1Based then
      Exit(i - 1);
    Inc(byteAcc, b);
  end;
  Result := len;
end;

function IsWideChar(ch: WideChar): Boolean;
var
  c: Word;
begin
  c := Ord(ch);
  if c < $1100 then
    Exit(False);
  Result :=
    ((c >= $1100) and (c <= $115F)) or
    (c = $2329) or (c = $232A) or
    ((c >= $2E80) and (c <= $303E)) or
    ((c >= $3041) and (c <= $33FF)) or
    ((c >= $3400) and (c <= $4DBF)) or
    ((c >= $4E00) and (c <= $9FFF)) or
    ((c >= $A000) and (c <= $A4CF)) or
    ((c >= $A960) and (c <= $A97C)) or
    ((c >= $AC00) and (c <= $D7A3)) or
    ((c >= $F900) and (c <= $FAFF)) or
    ((c >= $FE10) and (c <= $FE19)) or
    ((c >= $FE30) and (c <= $FE6F)) or
    ((c >= $FF01) and (c <= $FF60)) or
    ((c >= $FFE0) and (c <= $FFE6));
end;

function CharCellWidth(ch: WideChar): Integer;
begin
  if IsWideChar(ch) then
    Result := 2
  else
    Result := 1;
end;

function IsIdentChar(c: WideChar): Boolean;
begin
  Result := ((c >= 'a') and (c <= 'z')) or
            ((c >= 'A') and (c <= 'Z')) or
            ((c >= '0') and (c <= '9')) or
            (c = '_');
end;

function LeadingSpaces(const s: UnicodeString): Integer;
var
  i, len: Integer;
begin
  len := Length(s);
  i := 1;
  while (i <= len) and (s[i] = ' ') do
    Inc(i);
  Result := i - 1;
end;

function WordStart(const s: UnicodeString; col: Integer): Integer;
var
  p: Integer;
begin
  p := col;
  if p > Length(s) then
    p := Length(s);
  while (p > 0) and IsIdentChar(s[p]) do
    Dec(p);
  Result := p;
end;

function WordEnd(const s: UnicodeString; col: Integer): Integer;
var
  p, len: Integer;
begin
  len := Length(s);
  p := col;
  if p < 0 then
    p := 0;
  while (p < len) and IsIdentChar(s[p + 1]) do
    Inc(p);
  Result := p;
end;

function PrevWord(const s: UnicodeString; col: Integer): Integer;
var
  p: Integer;
begin
  p := col;
  if p > Length(s) then
    p := Length(s);
  while (p > 0) and (not IsIdentChar(s[p])) do
    Dec(p);
  while (p > 0) and IsIdentChar(s[p]) do
    Dec(p);
  Result := p;
end;

function NextWord(const s: UnicodeString; col: Integer): Integer;
var
  p, len: Integer;
begin
  len := Length(s);
  p := col;
  if p < 0 then
    p := 0;
  while (p < len) and IsIdentChar(s[p + 1]) do
    Inc(p);
  while (p < len) and (not IsIdentChar(s[p + 1])) do
    Inc(p);
  Result := p;
end;

function FindForward(const line, pattern: UnicodeString; startCol: Integer;
  wholeWord, caseSensitive: Boolean): Integer;
var
  sLine, sPat: UnicodeString;
  p, lenLine, lenPat, idx: Integer;
  ok: Boolean;
begin
  Result := -1;
  lenPat := Length(pattern);
  lenLine := Length(line);
  if (lenPat = 0) or (startCol >= lenLine) then
    Exit;
  if startCol < 0 then
    startCol := 0;

  if caseSensitive then
  begin
    sLine := line;
    sPat := pattern;
  end
  else
  begin
    sLine := WideLowerCase(line);
    sPat := WideLowerCase(pattern);
  end;

  idx := startCol + 1;
  while idx <= lenLine - lenPat + 1 do
  begin
    p := Pos(sPat, Copy(sLine, idx, lenLine - idx + 1));
    if p = 0 then
      Exit;
    idx := idx + p - 1;
    ok := True;
    if wholeWord then
    begin
      if (idx > 1) and IsIdentChar(sLine[idx - 1]) then
        ok := False;
      if (idx + lenPat <= lenLine) and IsIdentChar(sLine[idx + lenPat]) then
        ok := False;
    end;
    if ok then
    begin
      Result := idx - 1;
      Exit;
    end;
    Inc(idx);
  end;
end;

function FindBackward(const line, pattern: UnicodeString; startCol: Integer;
  wholeWord, caseSensitive: Boolean): Integer;
var
  sLine, sPat: UnicodeString;
  i, lenLine, lenPat: Integer;
  ok: Boolean;
begin
  Result := -1;
  lenPat := Length(pattern);
  lenLine := Length(line);
  if (lenPat = 0) or (lenLine < lenPat) then
    Exit;
  if startCol > lenLine - lenPat then
    startCol := lenLine - lenPat;
  if startCol < 0 then
    Exit;

  if caseSensitive then
  begin
    sLine := line;
    sPat := pattern;
  end
  else
  begin
    sLine := WideLowerCase(line);
    sPat := WideLowerCase(pattern);
  end;

  for i := startCol + 1 downto 1 do
  begin
    if Copy(sLine, i, lenPat) = sPat then
    begin
      ok := True;
      if wholeWord then
      begin
        if (i > 1) and IsIdentChar(sLine[i - 1]) then
          ok := False;
        if (i + lenPat <= lenLine) and IsIdentChar(sLine[i + lenPat]) then
          ok := False;
      end;
      if ok then
      begin
        Result := i - 1;
        Exit;
      end;
    end;
  end;
end;

function KeyDownState(vk: Integer): Boolean;
begin
  Result := (GetKeyState(vk) and $80) = $80;
end;

{ TEditor }

constructor TEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  if AOwner is TWinControl then
    Parent := TWinControl(AOwner);
  Align := alClient;
  DoubleBuffered := True;
  TabStop := True;
  Cursor := crIBeam;

  FIsCode := True;
  FOverwrite := False;
  FCaretVisible := False;
  FUpdatingScroll := False;
  FMouseMode := -1;

  searchStr := '';
  searchCase := True;
  searchWhole := False;

  errline := -1;
  errcol := 0;
  FModified := False;
  matchline := -1;
  matchcol := -1;
  unmatchedBracket := False;
  compForced := False;
  compPending := False;

  charw := 8;
  lineh := 16;
  vislines := 20;
  viscols := 80;
  {$IFDEF WINDOWS}
  FLastImeX := -1;
  FLastImeY := -1;
  FLastImeFontSize := -1;
  {$ENDIF}

  OnKeyDown := HandleKeyDown;
  OnKeyPress := HandleKeyPress;
  OnUTF8KeyPress := HandleUTF8KeyPress;
  OnMouseDown := HandleMouseDown;
  OnMouseMove := HandleMouseMove;
  OnMouseUp := HandleMouseUp;
  OnMouseWheelUp := HandleMouseWheelUp;
  OnMouseWheelDown := HandleMouseWheelDown;
  OnDblClick := HandleDblClick;

  CreateStatusBar;
  CreateErrorBar;
  CreateScrollBars;
  FixBottomAlignOrder;
  CreatePopupMenu;
  InitCompletion;
  InitSnippets;

  carettimer := TTimer.Create(Self);
  carettimer.Interval := 500;
  carettimer.OnTimer := CaretTimerTick;

  opendlg := TOpenDialog.Create(Self);
  opendlg.DefaultExt := 'txt';
  opendlg.Filter := 'Text Files (*.txt)|*.txt|All Files|*.*';
  opendlg.Options := opendlg.Options + [ofFileMustExist];
  opendlg.Title := 'Load Code from a Text File';

  savedlg := TSaveDialog.Create(Self);
  savedlg.DefaultExt := 'txt';
  savedlg.Filter := 'Text Files (*.txt)|*.txt|All Files|*.*';
  savedlg.Options := savedlg.Options + [ofOverwritePrompt];
  savedlg.Title := 'Save Code to a Text File';

  printdlg := TPrintDialog.Create(Self);

  InitLines;
  UndoInit;
end;

destructor TEditor.Destroy;
begin
  if compform <> nil then
    compform.HideCompletion;
  UndoClear;
  SetLength(lines, 0);
  SetLength(undolist, 0);
  inherited Destroy;
end;

procedure TEditor.WMGetDlgCode(var Msg: TLMNoParams);
begin
  Msg.Result := DLGC_WANTARROWS or DLGC_WANTTAB or DLGC_WANTALLKEYS;
end;

procedure TEditor.DoChanged;
begin
  FModified := True;
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

function TEditor.GetLineCount: Integer;
begin
  Result := Length(lines);
end;

procedure TEditor.InitLines;
begin
  SetLength(lines, 1);
  SetLineText(0, '');
  curline := 0;
  curcol := 0;
  topline := 0;
  leftcol := 0;
  selline := 0;
  selcol := 0;
end;

procedure TEditor.SetLineText(idx: Integer; const s: UnicodeString);
var
  i, len: Integer;
begin
  if (idx < 0) or (idx >= Length(lines)) then
    Exit;
  lines[idx].str := s;
  len := Length(s);
  SetLength(lines[idx].chars, len);
  for i := 0 to len - 1 do
  begin
    lines[idx].chars[i].ch := s[i + 1];
    lines[idx].chars[i].color := COL_NORMAL;
    lines[idx].chars[i].found := False;
  end;
  lines[idx].marked := False;
end;

procedure TEditor.InsertLine(idx: Integer; const s: UnicodeString);
var
  i, n: Integer;
begin
  n := Length(lines);
  if idx < 0 then idx := 0;
  if idx > n then idx := n;
  SetLength(lines, n + 1);
  for i := n downto idx + 1 do
    lines[i] := lines[i - 1];
  lines[idx].str := '';
  lines[idx].chars := nil;
  lines[idx].endstate := 0;
  lines[idx].marked := False;
  SetLineText(idx, s);
end;

function TEditor.GetLineText(idx: Integer): UnicodeString;
begin
  if (idx >= 0) and (idx < Length(lines)) then
    Result := lines[idx].str
  else
    Result := '';
end;

procedure TEditor.SetAllText(const s: string);
var
  sl: TStringList;
  i, len: Integer;
begin
  sl := TStringList.Create;
  try
    sl.Text := s;
    len := Length(s);
    if (len > 0) and ((s[len] = #10) or (s[len] = #13)) then
      sl.Add('');
    if sl.Count = 0 then
      sl.Add('');
    SetLength(lines, sl.Count);
    for i := 0 to sl.Count - 1 do
    begin
      lines[i].endstate := 0;
      SetLineText(i, ExpandTabsU(DecodeToUnicode(sl[i]), Max(1, pref_indentvalue)));
    end;
  finally
    sl.Free;
  end;
  curline := 0;
  curcol := 0;
  topline := 0;
  leftcol := 0;
  selline := 0;
  selcol := 0;
end;

function TEditor.GetAllText: string;
var
  i, n: Integer;
  sb: TStringList;
begin
  n := Length(lines);
  if n = 0 then
  begin
    Result := '';
    Exit;
  end;
  sb := TStringList.Create;
  try
    for i := 0 to n - 1 do
      sb.Add(UTF8Encode(lines[i].str));
    Result := sb.Text;
    // Strip trailing LineEnding added by TStringList.Text
    if (Length(Result) >= Length(LineEnding)) and
       (Copy(Result, Length(Result) - Length(LineEnding) + 1, Length(LineEnding)) = LineEnding) then
      Delete(Result, Length(Result) - Length(LineEnding) + 1, Length(LineEnding));
  finally
    sb.Free;
  end;
end;

function TEditor.ColToVisualCol(ln, col: Integer): Integer;
var
  i, n, limit: Integer;
begin
  if col <= 0 then
    Exit(0);
  if (ln < 0) or (ln >= Length(lines)) then
    Exit(col);
  n := Length(lines[ln].chars);
  limit := Min(col, n);
  Result := 0;
  for i := 0 to limit - 1 do
    Inc(Result, CharCellWidth(lines[ln].chars[i].ch));
  if col > n then
    Inc(Result, col - n);
end;

function TEditor.PixelXToCol(ln, X: Integer; allowNegative: Boolean): Integer;
var
  gutterW, targetPx, accPx, i, n, cw: Integer;
begin
  if pref_showlinenumbers then
    gutterW := 5 * charw
  else
    gutterW := 0;
  if allowNegative and (X < gutterW) then
    Exit(-1);
  targetPx := leftcol * charw + (X - gutterW);
  if targetPx <= 0 then
    Exit(0);
  if (ln < 0) or (ln >= Length(lines)) then
    Exit(0);
  n := Length(lines[ln].chars);
  accPx := 0;
  for i := 0 to n - 1 do
  begin
    cw := CharCellWidth(lines[ln].chars[i].ch) * charw;
    if targetPx < accPx + (cw div 2) then
      Exit(i);
    Inc(accPx, cw);
  end;
  if pref_cursorline then
    Result := n + (targetPx - accPx + charw div 2) div Max(1, charw)
  else
    Result := n;
end;

{ Error bar }

procedure TEditor.CreateErrorBar;
begin
  errpanel := TPanel.Create(Self);
  errpanel.Parent := Self;
  errpanel.Height := 22;
  errpanel.BevelOuter := bvNone;
  errpanel.Align := alBottom;
  errpanel.Visible := False;

  errbtn := TSpeedButton.Create(Self);
  errbtn.Parent := errpanel;
  errbtn.Align := alClient;
  errbtn.Flat := True;
  errbtn.Layout := blGlyphLeft;
  errbtn.Alignment := taLeftJustify;
  errbtn.Margin := 6;
  errbtn.Spacing := 4;
  errbtn.Caption := '';
  errbtn.OnClick := ErrBtnClick;
  if (ImagesForm <> nil) and (ImagesForm.ToolbarImages <> nil) and
     (ImagesForm.ToolbarImages.Count > 116) then
    ImagesForm.ToolbarImages.GetBitmap(116, errbtn.Glyph);
end;

procedure TEditor.FixBottomAlignOrder;
begin
  { Ensure bottom-aligned controls always stack top-to-bottom as:
    hbar (directly below code viewport) -> errpanel -> statusbar (bottom-most). }
  if hbar <> nil then
    hbar.Top := 0;
  if errpanel <> nil then
    errpanel.Top := 5000;
  if statusbar <> nil then
    statusbar.Top := 10000;
  ReAlign;
end;

procedure TEditor.CheckSyntax;
var
  i: Integer;
begin
  errline := -1;
  errcol := 0;
  for i := 0 to High(lines) do
    lines[i].marked := False;

  if not (pref_checkcode and FIsCode) then
  begin
    errpanel.Visible := False;
    Exit;
  end;

  if Code_Syntax_Check_Program(GetAllText) then
  begin
    errbtn.Caption := '';
    errpanel.Visible := False;
  end
  else
  begin
    errline := code_error_line - 1;
    if errline < 0 then
      errline := 0;
    if errline >= Length(lines) then
    begin
      errline := Length(lines) - 1;
      errcol := Length(lines[errline].chars);
    end
    else
      errcol := Utf8BytePosToCharCol(lines[errline].str, code_error_position);
    if (errline > 0) and (errcol < LeadingSpaces(lines[errline].str)) then
    begin
      Dec(errline);
      errcol := Length(lines[errline].chars);
    end;
    if errcol < 0 then
      errcol := 0;
    if (errline >= 0) and (errline < Length(lines)) then
      lines[errline].marked := True;
    errbtn.Caption := ' ERROR at line ' + IntToStr(errline + 1) +
      ' pos ' + IntToStr(errcol + 1) + ': ' + code_error_description;
    if not errpanel.Visible then
    begin
      errpanel.Visible := True;
      FixBottomAlignOrder;
    end;
  end;
end;

procedure TEditor.ErrBtnClick(Sender: TObject);
begin
  if errline >= 0 then
  begin
    curline := errline;
    curcol := errcol;
    selline := curline;
    selcol := curcol;
    EnsureCursorVisible;
    if CanFocus then
      SetFocus;
    Refresh;
  end;
end;

{ StatusBar }

procedure TEditor.CreateStatusBar;
var
  p: TStatusPanel;
begin
  statusbar := TStatusBar.Create(Self);
  statusbar.Parent := Self;
  statusbar.Align := alBottom;
  statusbar.SimplePanel := False;

  p := statusbar.Panels.Add;
  p.Width := 80;
  p.Style := psOwnerDraw;

  p := statusbar.Panels.Add;
  p.Width := 38;
  p.Alignment := taCenter;
  p.Style := psOwnerDraw;

  p := statusbar.Panels.Add;
  p.Width := 62;
  p.Style := psOwnerDraw;

  p := statusbar.Panels.Add;
  p.Width := 46;
  p.Style := psOwnerDraw;

  p := statusbar.Panels.Add;
  p.Width := 200;
  p.Style := psOwnerDraw;

  statusbar.OnDrawPanel := StatusBarDrawPanel;
end;

procedure TEditor.UpdateStatusBar;
begin
  if statusbar = nil then
    Exit;
  statusbar.Panels[0].Text := Format('%4d/%d: %3d', [curline + 1, Length(lines), curcol + 1]);
  if FOverwrite then
    statusbar.Panels[1].Text := 'OVR'
  else
    statusbar.Panels[1].Text := 'INS';
  if FModified then
    statusbar.Panels[2].Text := 'Modified'
  else
    statusbar.Panels[2].Text := '';
  statusbar.Panels[3].Text := Format('%d pt', [pref_fontsize]);
  statusbar.Panels[4].Text := 'functionhelp';
  statusbar.Invalidate;
end;

procedure TEditor.StatusBarDrawPanel(StatusBar: TStatusBar;
  Panel: TStatusPanel; const Rect: TRect);
var
  x: Integer;
begin
  StatusBar.Canvas.Brush.Style := bsSolid;
  StatusBar.Canvas.Brush.Color := clBtnFace;
  StatusBar.Canvas.FillRect(Rect);
  StatusBar.Canvas.Brush.Style := bsClear;
  StatusBar.Canvas.Font.Color := clWindowText;
  StatusBar.Canvas.Font.Style := [];

  if Panel.Index = 4 then
  begin
    x := Rect.Left + 4;
    StatusBar.Canvas.TextOut(x, Rect.Top + 1, helpBefore);
    Inc(x, StatusBar.Canvas.TextWidth(helpBefore));
    StatusBar.Canvas.Font.Style := [fsBold];
    StatusBar.Canvas.TextOut(x, Rect.Top + 1, helpCurrent);
    Inc(x, StatusBar.Canvas.TextWidth(helpCurrent));
    StatusBar.Canvas.Font.Style := [];
    StatusBar.Canvas.TextOut(x, Rect.Top + 1, helpAfter);
  end
  else
    StatusBar.Canvas.TextOut(Rect.Left + 4, Rect.Top + 1, Panel.Text);
end;

{ ScrollBars }

procedure TEditor.CreateScrollBars;
begin
  FUpdatingScroll := True;
  vbar := TScrollBar.Create(Self);
  vbar.Parent := Self;
  vbar.Kind := sbVertical;
  vbar.Align := alRight;
  vbar.OnChange := VBarChange;

  hbar := TScrollBar.Create(Self);
  hbar.Parent := Self;
  hbar.Kind := sbHorizontal;
  hbar.Align := alBottom;
  hbar.OnChange := HBarChange;
  FUpdatingScroll := False;
end;

procedure TEditor.UpdateScrollBars;
var
  n, ps: Integer;
begin
  FUpdatingScroll := True;
  try
    n := Length(lines);
    vbar.Visible := (topline > 0) or (n > vislines);
    if vbar.Visible then
    begin
      vbar.Min := 0;
      vbar.Max := Max(0, n - 1);
      ps := Min(Max(1, vislines), Max(1, n));
      vbar.PageSize := ps;
      vbar.LargeChange := ps;
      vbar.SmallChange := 1;
      vbar.Position := Min(Max(0, topline), vbar.Max);
    end;
    hbar.Min := 0;
    hbar.Max := 1000;
    hbar.PageSize := Max(1, viscols);
    hbar.LargeChange := Max(1, viscols);
    hbar.SmallChange := 1;
    hbar.Position := Min(Max(0, leftcol), 1000);
  finally
    FUpdatingScroll := False;
  end;
end;

procedure TEditor.VBarChange(Sender: TObject);
begin
  if FUpdatingScroll then
    Exit;
  if vbar.Position <> topline then
  begin
    topline := vbar.Position;
    Refresh;
    if CanFocus then
      SetFocus;
  end;
end;

procedure TEditor.HBarChange(Sender: TObject);
begin
  if FUpdatingScroll then
    Exit;
  if hbar.Position <> leftcol then
  begin
    leftcol := hbar.Position;
    Refresh;
    if CanFocus then
      SetFocus;
  end;
end;

{ Popup menu }

function TEditor.AddPopupItem(imgIdx: Integer; const cap: string;
  sc: TShortCut; evt: TNotifyEvent): TMenuItem;
begin
  Result := TMenuItem.Create(popup);
  Result.Caption := cap;
  Result.OnClick := evt;
  Result.ShortCut := sc;
  Result.ImageIndex := imgIdx;
  popup.Items.Add(Result);
end;

procedure TEditor.CreatePopupMenu;
begin
  popup := TPopupMenu.Create(Self);
  if (ImagesForm <> nil) and (ImagesForm.ToolbarImages <> nil) then
    popup.Images := ImagesForm.ToolbarImages;
  popup.OnPopup := PopupMenuPopup;

  miUndo := AddPopupItem(4, 'Undo', ShortCut(Ord('Z'), [ssCtrl]), PopUndoClick);
  miRedo := AddPopupItem(60, 'Redo', ShortCut(Ord('Z'), [ssCtrl, ssShift]), PopRedoClick);
  AddPopupItem(-1, '-', 0, nil);
  miCut := AddPopupItem(5, 'Cut', ShortCut(Ord('X'), [ssCtrl]), PopCutClick);
  miCopy := AddPopupItem(6, 'Copy', ShortCut(Ord('C'), [ssCtrl]), PopCopyClick);
  miPaste := AddPopupItem(7, 'Paste', ShortCut(Ord('V'), [ssCtrl]), PopPasteClick);
  miDelete := AddPopupItem(65, 'Delete', ShortCut(Ord('D'), [ssCtrl]), PopDeleteClick);
  AddPopupItem(-1, 'Select All', ShortCut(Ord('A'), [ssCtrl]), PopSelectAllClick);
  AddPopupItem(-1, '-', 0, nil);
  AddPopupItem(97, 'Indent Selected Lines', ShortCut(Ord('I'), [ssCtrl]), PopIndentClick);
  AddPopupItem(96, 'Unindent Selected Lines', ShortCut(Ord('I'), [ssCtrl, ssShift]), PopUnindentClick);
  AddPopupItem(-1, '-', 0, nil);
  miSnippets := AddPopupItem(-1, 'Code Snippets', 0, nil);
  AddPopupItem(-1, '-', 0, nil);
  AddPopupItem(-1, 'Decrease Font Size', ShortCut(VK_F7, []), PopDecFontClick);
  AddPopupItem(-1, 'Increase Font Size', ShortCut(VK_F8, []), PopIncFontClick);
  AddPopupItem(-1, '-', 0, nil);
  miLineNumbers := AddPopupItem(-1, 'Show Line Numbers', ShortCut(VK_F9, []), PopLineNumbersClick);
  miLineNumbers.Checked := pref_showlinenumbers;
  miColorCoding := AddPopupItem(-1, 'Use Color Coding', ShortCut(VK_F10, []), PopColorCodingClick);
  miColorCoding.Checked := pref_colorcode;
  miCompletion := AddPopupItem(-1, 'Show Completion Options', ShortCut(VK_F11, []), PopCompletionClick);
  miCompletion.Checked := pref_autocompletion;
  AddPopupItem(-1, '-', 0, nil);
  miShowResource := AddPopupItem(-1, 'Show Resource...', ShortCut(VK_F12, []), PopShowResourceClick);

  PopupMenu := popup;
end;

procedure TEditor.PopupMenuPopup(Sender: TObject);
var
  col: Integer;
  showRes: Boolean;
begin
  miUndo.Enabled := CanUndo;
  miRedo.Enabled := CanRedo;
  miCut.Enabled := HasSelection;
  miCopy.Enabled := HasSelection;
  miPaste.Enabled := ClipboardCanPaste;
  miDelete.Enabled := HasSelection;
  miSnippets.Visible := Snippet_Available and pref_snippets;
  miColorCoding.Visible := FIsCode;
  miLineNumbers.Checked := pref_showlinenumbers;
  miColorCoding.Checked := pref_colorcode;
  miCompletion.Checked := pref_autocompletion;

  showRes := False;
  if (curline >= 0) and (curline < Length(lines)) and
     (curcol >= 0) and (curcol < Length(lines[curline].chars)) then
  begin
    col := lines[curline].chars[curcol].color;
    if (col = COL_RESOURCE) or (col = COL_SCRIPT) then
      showRes := True;
  end;
  miShowResource.Visible := showRes;
end;

procedure TEditor.PopUndoClick(Sender: TObject);
begin
  Undo;
end;

procedure TEditor.PopRedoClick(Sender: TObject);
begin
  Redo;
end;

procedure TEditor.PopCutClick(Sender: TObject);
begin
  CutToClipboard;
end;

procedure TEditor.PopCopyClick(Sender: TObject);
begin
  CopyToClipboard;
end;

procedure TEditor.PopPasteClick(Sender: TObject);
begin
  PasteFromClipboard;
end;

procedure TEditor.PopDeleteClick(Sender: TObject);
begin
  DeleteSelection;
end;

procedure TEditor.PopSelectAllClick(Sender: TObject);
begin
  SelectAll;
end;

procedure TEditor.PopIndentClick(Sender: TObject);
begin
  IndentSelection;
end;

procedure TEditor.PopUnindentClick(Sender: TObject);
begin
  UnindentSelection;
end;

procedure TEditor.PopDecFontClick(Sender: TObject);
begin
  if pref_fontsize > 7 then
  begin
    Dec(pref_fontsize);
    EnsureCursorVisible;
    Refresh;
  end;
end;

procedure TEditor.PopIncFontClick(Sender: TObject);
begin
  if pref_fontsize < 32 then
  begin
    Inc(pref_fontsize);
    EnsureCursorVisible;
    Refresh;
  end;
end;

procedure TEditor.PopLineNumbersClick(Sender: TObject);
begin
  pref_showlinenumbers := not pref_showlinenumbers;
  miLineNumbers.Checked := pref_showlinenumbers;
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.PopColorCodingClick(Sender: TObject);
begin
  if FIsCode then
  begin
    pref_colorcode := not pref_colorcode;
    miColorCoding.Checked := pref_colorcode;
    Refresh;
  end;
end;

procedure TEditor.PopCompletionClick(Sender: TObject);
begin
  pref_autocompletion := not pref_autocompletion;
  miCompletion.Checked := pref_autocompletion;
end;

procedure TEditor.PopShowResourceClick(Sender: TObject);
var
  s: UnicodeString;
  w: string;
  p1, p2, id: Integer;
begin
  s := GetLineText(curline);
  p1 := WordStart(s, curcol);
  p2 := WordEnd(s, curcol);
  if p1 >= p2 then
    Exit;
  w := UTF8Encode(Copy(s, p1 + 1, p2 - p1));
  id := Script_Find(w);
  if id >= 0 then begin Script_EditProperties(id); Exit; end;
  id := Object_Find(w);
  if id >= 0 then begin Object_EditProperties(id); Exit; end;
  id := Sprite_Find(w);
  if id >= 0 then begin Sprite_EditProperties(id); Exit; end;
  id := Sound_Find(w);
  if id >= 0 then begin Sound_EditProperties(id); Exit; end;
  id := Background_Find(w);
  if id >= 0 then begin Background_EditProperties(id); Exit; end;
  id := Path_Find(w);
  if id >= 0 then begin Path_EditProperties(id); Exit; end;
  id := Font_Find(w);
  if id >= 0 then begin Font_EditProperties(id); Exit; end;
  id := TimeLine_Find(w);
  if id >= 0 then begin TimeLine_EditProperties(id); Exit; end;
  id := Room_Find(w);
  if id >= 0 then begin Room_EditProperties(id); Exit; end;
end;

{ Snippets }

procedure TEditor.InitSnippets;
var
  i: Integer;
  sub: TMenuItem;
begin
  if not Snippet_Available then
    Exit;
  snippetmenu := Snippet_CreateMenu(Self, SnippetItemClick);
  if (snippetmenu <> nil) and (miSnippets <> nil) then
  begin
    for i := 0 to snippetmenu.Items.Count - 1 do
    begin
      sub := TMenuItem.Create(miSnippets);
      sub.Caption := snippetmenu.Items[i].Caption;
      sub.Tag := snippetmenu.Items[i].Tag;
      sub.OnClick := SnippetItemClick;
      miSnippets.Add(sub);
    end;
  end;
end;

procedure TEditor.SnippetItemClick(Sender: TObject);
var
  idx, i, selend, selstart, selln: Integer;
  lineStr, pre, post, firstU: UnicodeString;
  sl: TStringList;
begin
  if not (Sender is TMenuItem) then
    Exit;
  if not Snippet_Available then
    Exit;

  UndoPush(4, 0, 100000, 0, 100000);
  idx := TMenuItem(Sender).Tag;
  DeleteSelectedRange;

  lineStr := GetLineText(curline);
  pre := Copy(lineStr, 1, curcol);
  if Length(pre) < curcol then
    pre := pre + SpacesU(curcol - Length(pre));
  post := Copy(lineStr, curcol + 1, Length(lineStr));

  sl := TStringList.Create;
  try
    Snippet_Get(idx, sl, curcol, selend, selstart, selln);
    if sl.Count > 0 then
    begin
      if selln = 0 then
      begin
        Inc(selstart, Length(pre));
        Inc(selend, Length(pre));
      end;
      firstU := pre + DecodeToUnicode(sl[0]);
      if sl.Count = 1 then
        SetLineText(curline, firstU + post)
      else
      begin
        SetLineText(curline, firstU);
        for i := 1 to sl.Count - 2 do
          InsertLine(curline + i, DecodeToUnicode(sl[i]));
        InsertLine(curline + sl.Count - 1, DecodeToUnicode(sl[sl.Count - 1]) + post);
      end;
      curline := curline + selln;
      curcol := selstart;
      selline := curline;
      selcol := selend;
    end;
  finally
    sl.Free;
  end;

  Color_All(lines);
  UpdateFindAll;
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

{ Completion }

procedure TEditor.InitCompletion;
begin
  compform := Completion_Create(Self);

  compchecktimer := TTimer.Create(Self);
  compchecktimer.Interval := 50;
  compchecktimer.OnTimer := CompCheckTimerTick;
  compchecktimer.Enabled := True;

  compdelaytimer := TTimer.Create(Self);
  compdelaytimer.Interval := Max(1, pref_compldelay);
  compdelaytimer.OnTimer := CompDelayTimerTick;
  compdelaytimer.Enabled := False;
end;

procedure TEditor.ResetCompletionTimer;
begin
  if compdelaytimer = nil then
    Exit;
  compdelaytimer.Enabled := False;
  compdelaytimer.Interval := Max(1, pref_compldelay);
  if pref_autocompletion and FIsCode then
    compdelaytimer.Enabled := True;
end;

procedure TEditor.ShowCompletionNow(forced: Boolean);
var
  s: UnicodeString;
  w: string;
  p1, p2, xOffset: Integer;
  pt: TPoint;
begin
  if (compform = nil) or (not FIsCode) then
    Exit;
  if not (compform.IsVisible or forced or pref_autocompletion) then
    Exit;

  if HasSelection then
  begin
    compform.HideCompletion;
    Exit;
  end;

  s := GetLineText(curline);
  p1 := WordStart(s, curcol);
  p2 := WordEnd(s, curcol);
  if (p2 <= p1 + 1) and (not forced) then
  begin
    compform.HideCompletion;
    Exit;
  end;
  if (p1 >= 0) and (p1 < Length(lines[curline].chars)) and
     (lines[curline].chars[p1].color in [COL_COMMENT, COL_VALUE]) then
  begin
    compform.HideCompletion;
    Exit;
  end;

  w := UTF8Encode(Copy(s, p1 + 1, curcol - p1));
  if (w = '') and (not forced) then
  begin
    compform.HideCompletion;
    Exit;
  end;

  xOffset := (ColToVisualCol(curline, p1) - leftcol) * charw;
  if pref_showlinenumbers then
    Inc(xOffset, 5 * charw);
  pt := ClientToScreen(Classes.Point(xOffset, (curline - topline + 1) * lineh));
  compform.ShowCompletion(w, pt.X, pt.Y);
end;

procedure TEditor.HideCompletionNow;
begin
  compForced := False;
  compPending := False;
  if compform <> nil then
    compform.HideCompletion;
end;

procedure TEditor.CompCheckTimerTick(Sender: TObject);
begin
  if compform = nil then
    Exit;
  if (not Focused) and (not compform.Focused) and (not compform.Active) then
  begin
    if compform.IsVisible then
      HideCompletionNow;
    Exit;
  end;
  if (not pref_autocompletion) and (not compForced) and compform.IsVisible then
    HideCompletionNow
  else if compform.IsVisible and (not compPending) then
    ShowCompletionNow(compForced);
end;

procedure TEditor.CompDelayTimerTick(Sender: TObject);
begin
  compdelaytimer.Enabled := False;
  if compform = nil then
    Exit;
  if (not Focused) and (not compform.Focused) then
  begin
    HideCompletionNow;
    Exit;
  end;
  if compPending and pref_autocompletion then
  begin
    compPending := False;
    ShowCompletionNow(False);
  end;
end;

procedure TEditor.ReplaceCompletion;
var
  s, selU: UnicodeString;
  sel: string;
  p1, p2: Integer;
begin
  if compform = nil then
    Exit;
  sel := compform.GetSelected;
  HideCompletionNow;
  if sel = '' then
    Exit;

  selU := DecodeToUnicode(sel);
  UndoPush(4, curline, curline, curline, curline);
  s := GetLineText(curline);
  p1 := WordStart(s, curcol);
  p2 := WordEnd(s, curcol);
  s := Copy(s, 1, p1) + selU + Copy(s, p2 + 1, Length(s));
  SetLineText(curline, s);
  Color_Lines(lines, curline, curline);
  UpdateFindLine(curline);
  DoChanged;
  curcol := p1 + Length(selU);
  ClearSelection;
  EnsureCursorVisible;
  if CanFocus then
    SetFocus;
  Refresh;
end;

{ Undo / Redo }

function TEditor.CreateUndoItem(kind, firstln, lastln, rfirstln, rlastln: Integer): TUndo;
var
  i, cnt: Integer;
begin
  Result := TUndo.Create;
  Result.kind := kind;
  if firstln < 0 then firstln := 0;
  if lastln > High(lines) then lastln := High(lines);
  Result.firstline := firstln;
  Result.lastline := lastln;
  Result.rfirstline := rfirstln;
  Result.rlastline := rlastln;
  Result.topline := topline;
  Result.leftcol := leftcol;
  Result.curline := curline;
  Result.curcol := curcol;
  Result.selline := selline;
  Result.selcol := selcol;

  cnt := lastln - firstln + 1;
  if cnt < 0 then cnt := 0;
  SetLength(Result.lines, cnt);
  for i := 0 to cnt - 1 do
    Result.lines[i] := lines[firstln + i].str;
end;

procedure TEditor.FreeUndoItem(var u: TUndo);
begin
  if u <> nil then
  begin
    SetLength(u.lines, 0);
    FreeAndNil(u);
  end;
end;

procedure TEditor.ApplyUndoItem(u: TUndo);
var
  rf, rl, f, l, i, oldLen, delCnt, insCnt, newLen: Integer;
begin
  if u = nil then
    Exit;
  rf := Max(0, u.rfirstline);
  rl := Min(High(lines), u.rlastline);
  f := u.firstline;
  l := u.lastline;

  if rl >= rf then
  begin
    delCnt := rl - rf + 1;
    oldLen := Length(lines);
    for i := rl + 1 to oldLen - 1 do
      lines[i - delCnt] := lines[i];
    SetLength(lines, oldLen - delCnt);
  end;

  insCnt := l - f + 1;
  if insCnt > 0 then
  begin
    oldLen := Length(lines);
    newLen := oldLen + insCnt;
    SetLength(lines, newLen);
    for i := newLen - 1 downto f + insCnt do
      lines[i] := lines[i - insCnt];
    for i := f to l do
    begin
      lines[i].str := '';
      lines[i].chars := nil;
      lines[i].endstate := 0;
      lines[i].marked := False;
      SetLineText(i, u.lines[i - f]);
    end;
  end;

  if Length(lines) = 0 then
    InitLines;

  topline := u.topline;
  leftcol := u.leftcol;
  curline := Min(Max(0, u.curline), High(lines));
  curcol := Max(0, u.curcol);
  selline := Min(Max(0, u.selline), High(lines));
  selcol := Max(0, u.selcol);

  DoChanged;
  if l >= f then
  begin
    Color_Lines(lines, Max(0, f), Min(High(lines), l));
    UpdateFindRange(Max(0, f), Min(High(lines), l));
  end;
  Refresh;
end;

procedure TEditor.UndoInit;
var
  i: Integer;
begin
  undomax := Max(10, pref_undovalue);
  SetLength(undolist, undomax + 1);
  for i := 0 to undomax do
    undolist[i] := nil;
  undopos := 0;
  undolast := -1;
  canundo_flag := False;
  canredo_flag := False;
end;

procedure TEditor.UndoClear;
var
  i: Integer;
begin
  for i := 0 to High(undolist) do
    FreeUndoItem(undolist[i]);
  UndoInit;
end;

procedure TEditor.UndoPush(kind, firstln, lastln, rfirstln, rlastln: Integer);
var
  i: Integer;
begin
  if undomax <= 0 then
    Exit;
  if pref_groupundo and (undopos = 0) and (undolast >= 0) and (kind <> 4) and
     (undolist[0] <> nil) and (undolist[0].kind = kind) then
    Exit;

  if undopos > 0 then
  begin
    for i := 0 to undopos - 1 do
      FreeUndoItem(undolist[i]);
    for i := undopos to undomax do
      undolist[i - undopos] := undolist[i];
    for i := undomax - undopos + 1 to undomax do
      undolist[i] := nil;
    Dec(undolast, undopos);
    undopos := 0;
  end;

  FreeUndoItem(undolist[undomax]);
  for i := undomax downto 1 do
    undolist[i] := undolist[i - 1];
  undolist[0] := CreateUndoItem(kind, firstln, lastln, rfirstln, rlastln);
  if undolast < undomax then
    Inc(undolast);
  canundo_flag := True;
  canredo_flag := False;
end;

procedure TEditor.DoUndo;
var
  cur, rev: TUndo;
begin
  if not canundo_flag then
    Exit;
  cur := undolist[undopos];
  if cur = nil then
    Exit;
  rev := CreateUndoItem(4, cur.rfirstline, cur.rlastline, cur.firstline, cur.lastline);
  ApplyUndoItem(cur);
  FreeUndoItem(undolist[undopos]);
  undolist[undopos] := rev;
  Inc(undopos);
  canundo_flag := undopos <= undolast;
  canredo_flag := True;
end;

procedure TEditor.DoRedo;
var
  cur, rev: TUndo;
begin
  if not canredo_flag then
    Exit;
  Dec(undopos);
  cur := undolist[undopos];
  if cur = nil then
    Exit;
  rev := CreateUndoItem(4, cur.rfirstline, cur.rlastline, cur.firstline, cur.lastline);
  ApplyUndoItem(cur);
  FreeUndoItem(undolist[undopos]);
  undolist[undopos] := rev;
  canundo_flag := True;
  canredo_flag := undopos > 0;
end;

{ Selection & viewport helpers }

procedure TEditor.EnsureCursorVisible;
var
  vcol, cw: Integer;
begin
  if curline < topline then
    topline := curline;
  if (vislines > 0) and (curline >= topline + vislines) then
    topline := curline - vislines + 1;
  if topline < 0 then
    topline := 0;

  vcol := ColToVisualCol(curline, curcol);
  cw := 1;
  if (curline >= 0) and (curline < Length(lines)) and
     (curcol >= 0) and (curcol < Length(lines[curline].chars)) then
    cw := CharCellWidth(lines[curline].chars[curcol].ch);

  if vcol < leftcol then
    leftcol := vcol;
  if (viscols > 0) and (vcol + cw - 1 >= leftcol + viscols) then
    leftcol := vcol + cw - viscols;
  if leftcol < 0 then
    leftcol := 0;
end;

function TEditor.HasSelection: Boolean;
begin
  Result := (selline <> curline) or (selcol <> curcol);
end;

procedure TEditor.ClearSelection;
begin
  selline := curline;
  selcol := curcol;
end;

procedure TEditor.GetLineSelection(ln: Integer; var c1, c2: Integer);
var
  l1, l2: Integer;
begin
  l1 := Min(curline, selline);
  l2 := Max(curline, selline);
  if (ln < l1) or (ln > l2) then
  begin
    c1 := 0;
    c2 := -2;
  end
  else if l1 = l2 then
  begin
    c1 := Min(curcol, selcol);
    c2 := Max(curcol, selcol) - 1;
  end
  else if ln = l1 then
  begin
    if l1 = curline then c1 := curcol else c1 := selcol;
    c2 := 100000;
  end
  else if ln = l2 then
  begin
    c1 := 0;
    if l2 = curline then c2 := curcol - 1 else c2 := selcol - 1;
  end
  else
  begin
    c1 := 0;
    c2 := 100000;
  end;
end;

function TEditor.IsInSelection(ln, col: Integer): Boolean;
var
  c1, c2: Integer;
begin
  Result := False;
  if not HasSelection then
    Exit;
  GetLineSelection(ln, c1, c2);
  Result := (c2 >= c1) and (col >= c1) and (col <= c2 + 1);
end;

procedure TEditor.DeleteSelectedRange;
var
  l1, c1, l2, c2, i, delCnt, oldLen: Integer;
  s1, s2: UnicodeString;
begin
  if not HasSelection then
    Exit;
  if (curline < selline) or ((curline = selline) and (curcol <= selcol)) then
  begin
    l1 := curline; c1 := curcol;
    l2 := selline; c2 := selcol;
  end
  else
  begin
    l1 := selline; c1 := selcol;
    l2 := curline; c2 := curcol;
  end;

  curline := l1; curcol := c1;
  selline := l1; selcol := c1;

  if l1 = l2 then
  begin
    s1 := GetLineText(l1);
    SetLineText(l1, Copy(s1, 1, c1) + Copy(s1, c2 + 1, Length(s1)));
  end
  else
  begin
    s1 := GetLineText(l1);
    if Length(s1) < c1 then
      s1 := s1 + SpacesU(c1 - Length(s1));
    s2 := GetLineText(l2);
    SetLineText(l1, Copy(s1, 1, c1) + Copy(s2, c2 + 1, Length(s2)));
    delCnt := l2 - l1;
    oldLen := Length(lines);
    for i := l2 + 1 to oldLen - 1 do
      lines[i - delCnt] := lines[i];
    SetLength(lines, oldLen - delCnt);
  end;
end;

procedure TEditor.CopySelectionToList(list: TStringList);
var
  l1, c1, l2, c2, i: Integer;
begin
  list.Clear;
  if not HasSelection then
    Exit;
  if (curline < selline) or ((curline = selline) and (curcol <= selcol)) then
  begin
    l1 := curline; c1 := curcol;
    l2 := selline; c2 := selcol;
  end
  else
  begin
    l1 := selline; c1 := selcol;
    l2 := curline; c2 := curcol;
  end;

  if l1 = l2 then
  begin
    list.Add(UTF8Encode(Copy(GetLineText(l1), c1 + 1, c2 - c1)));
    if c2 > Length(lines[l1].chars) then
      list.Add('');
  end
  else
  begin
    list.Add(UTF8Encode(Copy(GetLineText(l1), c1 + 1, Length(GetLineText(l1)))));
    for i := l1 + 1 to l2 - 1 do
      list.Add(UTF8Encode(GetLineText(i)));
    list.Add(UTF8Encode(Copy(GetLineText(l2), 1, c2)));
    if c2 > Length(lines[l2].chars) then
      list.Add('');
  end;
end;

procedure TEditor.InsertListAt(list: TStringList; ln, col: Integer);
var
  i: Integer;
  lineStr, firstStr, lastItemU, lastStr: UnicodeString;
begin
  curline := ln;
  curcol := col;
  ClearSelection;
  if list.Count = 0 then
    Exit;

  lineStr := GetLineText(ln);
  firstStr := Copy(lineStr, 1, col) + DecodeToUnicode(list[0]);

  if list.Count = 1 then
  begin
    selcol := Length(firstStr);
    selline := ln;
    SetLineText(ln, firstStr + Copy(lineStr, col + 1, Length(lineStr)));
  end
  else
  begin
    lastItemU := DecodeToUnicode(list[list.Count - 1]);
    lastStr := lastItemU + Copy(lineStr, col + 1, Length(lineStr));
    selcol := Length(lastItemU);
    selline := ln + list.Count - 1;
    SetLineText(ln, firstStr);
    for i := 1 to list.Count - 2 do
      InsertLine(ln + i, DecodeToUnicode(list[i]));
    InsertLine(ln + list.Count - 1, lastStr);
  end;
end;

{ Find & Replace }

procedure TEditor.UpdateFindLine(ln: Integer);
var
  i, p, len: Integer;
begin
  if (ln < 0) or (ln >= Length(lines)) then
    Exit;
  for i := 0 to High(lines[ln].chars) do
    lines[ln].chars[i].found := False;

  if (searchStr <> '') and pref_showfind then
  begin
    len := Length(searchStr);
    p := -1;
    repeat
      p := FindForward(lines[ln].str, searchStr, p + 1, searchWhole, searchCase);
      if p >= 0 then
        for i := 0 to len - 1 do
          if p + i < Length(lines[ln].chars) then
            lines[ln].chars[p + i].found := True;
    until p < 0;
  end;
end;

procedure TEditor.UpdateFindRange(firstln, lastln: Integer);
var
  i: Integer;
begin
  if firstln < 0 then firstln := 0;
  if lastln > High(lines) then lastln := High(lines);
  for i := firstln to lastln do
    UpdateFindLine(i);
end;

procedure TEditor.UpdateFindAll;
begin
  UpdateFindRange(0, High(lines));
end;

function TEditor.InternalFindFirst: Boolean;
var
  i, p: Integer;
begin
  Result := False;
  if searchStr = '' then
    Exit;
  for i := 0 to High(lines) do
  begin
    p := FindForward(lines[i].str, searchStr, 0, searchWhole, searchCase);
    if p >= 0 then
    begin
      curline := i;
      curcol := p;
      selline := i;
      selcol := p + Length(searchStr);
      Result := True;
      Exit;
    end;
  end;
end;

function TEditor.InternalFindLast: Boolean;
var
  i, p: Integer;
begin
  Result := False;
  if searchStr = '' then
    Exit;
  for i := High(lines) downto 0 do
  begin
    p := FindBackward(lines[i].str, searchStr, Length(lines[i].str) - 1, searchWhole, searchCase);
    if p >= 0 then
    begin
      curline := i;
      curcol := p;
      selline := i;
      selcol := p + Length(searchStr);
      Result := True;
      Exit;
    end;
  end;
end;

function TEditor.InternalFindPrev: Boolean;
var
  i, p: Integer;
begin
  Result := False;
  if searchStr = '' then
    Exit;
  for i := curline downto 0 do
  begin
    if i = curline then
      p := FindBackward(lines[i].str, searchStr, curcol - 1, searchWhole, searchCase)
    else
      p := FindBackward(lines[i].str, searchStr, Length(lines[i].str) - 1, searchWhole, searchCase);
    if p >= 0 then
    begin
      curline := i;
      curcol := p;
      selline := i;
      selcol := p + Length(searchStr);
      Result := True;
      Exit;
    end;
  end;
end;

function TEditor.InternalFindNext: Boolean;
var
  i, p: Integer;
begin
  Result := False;
  if searchStr = '' then
    Exit;
  for i := curline to High(lines) do
  begin
    if i = curline then
      p := FindForward(lines[i].str, searchStr, curcol + 1, searchWhole, searchCase)
    else
      p := FindForward(lines[i].str, searchStr, 0, searchWhole, searchCase);
    if p >= 0 then
    begin
      curline := i;
      curcol := p;
      selline := i;
      selcol := p + Length(searchStr);
      Result := True;
      Exit;
    end;
  end;
end;

procedure TEditor.ReplaceCurrentMatch(const repl: UnicodeString);
var
  s: UnicodeString;
begin
  s := GetLineText(curline);
  s := Copy(s, 1, curcol) + repl + Copy(s, selcol + 1, Length(s));
  SetLineText(curline, s);
  Color_Lines(lines, curline, curline);
  UpdateFindLine(curline);
  selcol := curcol + Length(repl);
end;

{ Bracket matching & Function help }

procedure TEditor.FindMatchingBracket;
var
  ch, target: WideChar;
  back: Boolean;
  depth, ln, col: Integer;
begin
  matchline := -1;
  matchcol := -1;
  unmatchedBracket := False;
  if not (pref_showmatching and FIsCode) then
    Exit;
  if (curline < 0) or (curline >= Length(lines)) then
    Exit;
  if (curcol < 0) or (curcol >= Length(lines[curline].chars)) then
    Exit;

  ch := lines[curline].chars[curcol].ch;
  if (ch <> '(') and (ch <> ')') and (ch <> '[') and
     (ch <> ']') and (ch <> '{') and (ch <> '}') then
    Exit;
  if lines[curline].chars[curcol].color in [COL_COMMENT, COL_VALUE] then
    Exit;

  back := False;
  if ch = '(' then begin target := ')'; back := False; end
  else if ch = '[' then begin target := ']'; back := False; end
  else if ch = '{' then begin target := '}'; back := False; end
  else if ch = ')' then begin target := '('; back := True; end
  else if ch = ']' then begin target := '['; back := True; end
  else if ch = '}' then begin target := '{'; back := True; end
  else
    Exit;

  unmatchedBracket := True;
  depth := 1;
  ln := curline;
  col := curcol;

  while True do
  begin
    if not back then
    begin
      Inc(col);
      while col >= Length(lines[ln].chars) do
      begin
        if ln >= High(lines) then
          Exit;
        Inc(ln);
        col := 0;
      end;
    end
    else
    begin
      Dec(col);
      while col < 0 do
      begin
        if ln <= 0 then
          Exit;
        Dec(ln);
        col := Length(lines[ln].chars) - 1;
      end;
    end;

    if not (lines[ln].chars[col].color in [COL_COMMENT, COL_VALUE]) then
    begin
      if lines[ln].chars[col].ch = ch then
        Inc(depth)
      else if lines[ln].chars[col].ch = target then
        Dec(depth);
      if depth = 0 then
      begin
        matchline := ln;
        matchcol := col;
        unmatchedBracket := False;
        Exit;
      end;
    end;
  end;
end;

procedure TEditor.UpdateFunctionHelp;
var
  ln, col, p1, p2, depth, argIdx, curArg, idx: Integer;
  s, wU: UnicodeString;
  w, sig: string;
  c: WideChar;
begin
  helpBefore := '';
  helpCurrent := '';
  helpAfter := '';
  if not (pref_argumenthelp and FIsCode) then
    Exit;
  if (curline < 0) or (curline >= Length(lines)) then
    Exit;

  ln := curline;
  col := Min(curcol, Length(lines[ln].chars));

  // Check if cursor is directly on a function name
  if Length(lines[ln].chars) > 0 then
  begin
    s := GetLineText(ln);
    p1 := WordStart(s, col);
    p2 := WordEnd(s, col);
    w := UTF8Encode(Copy(s, p1 + 1, p2 - p1));
    if (w <> '') and (p1 < Length(lines[ln].chars)) and
       (not (lines[ln].chars[p1].color in [COL_COMMENT, COL_VALUE])) then
    begin
      sig := Completion_FunctionHelp(w);
      if sig <> '' then
      begin
        helpBefore := sig;
        Exit;
      end;
    end;
  end;

  // Otherwise scan backward for enclosing '('
  depth := 0;
  while True do
  begin
    Dec(col);
    while col < 0 do
    begin
      if ln <= 0 then
        Exit;
      Dec(ln);
      col := Length(lines[ln].chars) - 1;
    end;

    if not (lines[ln].chars[col].color in [COL_COMMENT, COL_VALUE]) then
    begin
      c := lines[ln].chars[col].ch;
      if c = ';' then
        Exit;
      if c = ')' then
        Inc(depth)
      else if c = '(' then
      begin
        Dec(depth);
        if depth < 0 then
        begin
          s := GetLineText(ln);
          p1 := PrevWord(s, col);
          wU := Trim(Copy(s, p1 + 1, col - p1));
          if (wU <> '') and IsIdentChar(wU[Length(wU)]) then
          begin
            w := UTF8Encode(wU);
            sig := Completion_FunctionHelp(w);
            if sig <> '' then
            begin
              // Count commas from '(' to cursor
              depth := 0;
              argIdx := 0;
              while True do
              begin
                Inc(col);
                if (ln > curline) or ((ln = curline) and (col >= curcol)) then
                  Break;
                while (ln < Length(lines)) and (col >= Length(lines[ln].chars)) do
                begin
                  Inc(ln);
                  col := 0;
                end;
                if (ln >= Length(lines)) or (ln > curline) or
                   ((ln = curline) and (col >= curcol)) then
                  Break;
                if not (lines[ln].chars[col].color in [COL_COMMENT, COL_VALUE]) then
                begin
                  c := lines[ln].chars[col].ch;
                  if (c = ')') or (c = ']') then Inc(depth)
                  else if (c = '(') or (c = '[') then Dec(depth)
                  else if (c = ',') and (depth = 0) then Inc(argIdx);
                end;
              end;

              // Split sig into helpBefore, helpCurrent, helpAfter
              curArg := -1;
              idx := 0;
              while idx < Length(sig) do
              begin
                Inc(idx);
                helpBefore := helpBefore + sig[idx];
                if (sig[idx] = '(') or (sig[idx] = ',') then
                begin
                  Inc(curArg);
                  if curArg = argIdx then
                    Break;
                end;
              end;
              while idx < Length(sig) do
              begin
                Inc(idx);
                if (sig[idx] = ',') or (sig[idx] = ')') then
                begin
                  Dec(idx);
                  Break;
                end;
                helpCurrent := helpCurrent + sig[idx];
              end;
              if idx < Length(sig) then
                helpAfter := Copy(sig, idx + 1, Length(sig));
            end;
          end;
          Exit;
        end;
      end;
    end;
  end;
end;

{ Drawing }

procedure TEditor.UpdateFontMetrics;
var
  availH, availW: Integer;
begin
  if pref_fontname <> '' then
    Canvas.Font.Name := pref_fontname
  else
    Canvas.Font.Name := 'Courier New';
  if pref_fontsize >= 6 then
    Canvas.Font.Size := pref_fontsize
  else
    Canvas.Font.Size := 10;
  Canvas.Font.Style := [];

  lineh := Canvas.TextHeight('W') + 1;
  if lineh < 8 then lineh := 14;
  charw := Canvas.TextWidth('W');
  if charw < 4 then charw := 8;

  availH := ClientHeight;
  if (statusbar <> nil) and statusbar.Visible then Dec(availH, statusbar.Height);
  if (errpanel <> nil) and errpanel.Visible then Dec(availH, errpanel.Height);
  if (hbar <> nil) and hbar.Visible then Dec(availH, hbar.Height);

  availW := ClientWidth;
  if (vbar <> nil) and vbar.Visible then Dec(availW, vbar.Width);

  vislines := Max(1, availH div lineh);
  viscols := Max(1, availW div charw);
  if pref_showlinenumbers then
    viscols := Max(1, viscols - 5);
end;

procedure TEditor.Resize;
begin
  inherited Resize;
  if HandleAllocated then
    UpdateFontMetrics;
end;

procedure TEditor.FlushRun;
begin
  if (not runActive) or (runText = '') then
  begin
    runActive := False;
    runText := '';
    runWidthCells := 0;
    Exit;
  end;

  if runBgMode > 1 then
  begin
    Canvas.Brush.Style := bsSolid;
    case runBgMode of
      2: Canvas.Brush.Color := $C0FFC0; // matching bracket
      3: Canvas.Brush.Color := $C0C0FF; // unmatched bracket
      4: Canvas.Brush.Color := $80FFFF; // find highlight
    end;
    Canvas.FillRect(Bounds(runX, runY, runWidthCells * charw, lineh));
  end;

  Canvas.Brush.Style := bsClear;
  Canvas.Font.Color := pref_codecolors[0];
  Canvas.Font.Style := [];

  if runUseColor and FIsCode then
  begin
    Canvas.Font.Color := Color_GetColor(runColorIdx);
    if pref_codeeditorbold and (runColorIdx = COL_KEYWORD) then
      Canvas.Font.Style := [fsBold];
    if runColorIdx = COL_COMMENT then
      Canvas.Font.Style := [fsItalic];
  end;

  if runBgMode = 1 then
    Canvas.Font.Color := clWhite;

  Canvas.TextOut(runX, runY, runText);

  runActive := False;
  runBgMode := -9999;
  runText := '';
  runWidthCells := 0;
end;

procedure TEditor.EmitChar(x, y, bgMode: Integer; const ci: TCharInfo);
var
  w: Integer;
  chUtf8: string;
begin
  w := CharCellWidth(ci.ch);
  if Ord(ci.ch) < 128 then
    chUtf8 := AnsiChar(ci.ch)
  else
    chUtf8 := UTF8Encode(UnicodeString(ci.ch));

  if w > 1 then
  begin
    // Draw each wide character individually at its exact cell column so
    // fallback CJK glyph metrics never drift subsequent characters.
    FlushRun;
    runActive := True;
    runX := x;
    runY := y;
    runBgMode := bgMode;
    runColorIdx := ci.color;
    runUseColor := pref_colorcode;
    runWidthCells := w;
    runText := chUtf8;
    FlushRun;
  end
  else if runActive and (bgMode = runBgMode) and (ci.color = runColorIdx) and
     (pref_colorcode = runUseColor) then
  begin
    runText := runText + chUtf8;
    Inc(runWidthCells);
  end
  else
  begin
    FlushRun;
    runActive := True;
    runX := x;
    runY := y;
    runBgMode := bgMode;
    runColorIdx := ci.color;
    runUseColor := pref_colorcode;
    runWidthCells := 1;
    runText := chUtf8;
  end;
end;

procedure TEditor.DrawLine(ln: Integer);
var
  y, s1, s2, vs1, vs2, gutterW, c, vcol, cw, maxVCol, x, bgMode: Integer;
  numStr: string;
begin
  y := (ln - topline) * lineh;
  if (y < 0) or (y > ClientHeight) then
    Exit;

  GetLineSelection(ln, s1, s2);
  if pref_showlinenumbers then
    gutterW := 5 * charw
  else
    gutterW := 0;

  // Fill line background
  Canvas.Brush.Style := bsSolid;
  if (ln = curline) and (not HasSelection) then
    Canvas.Brush.Color := pref_codecolors[10]
  else
    Canvas.Brush.Color := pref_codecolors[9];
  Canvas.FillRect(Bounds(gutterW, y, ClientWidth - gutterW, lineh));

  // Selection highlight rect (in visual cell units)
  if s2 >= s1 then
  begin
    vs1 := ColToVisualCol(ln, s1);
    if s2 >= 100000 then
      vs2 := leftcol + viscols + 2
    else
      vs2 := ColToVisualCol(ln, s2 + 1);
    if vs1 < leftcol then vs1 := leftcol;
    if vs2 > leftcol + viscols + 2 then vs2 := leftcol + viscols + 2;
    if vs2 > vs1 then
    begin
      Canvas.Brush.Style := bsSolid;
      Canvas.Brush.Color := pref_codecolors[11];
      Canvas.FillRect(Bounds(gutterW + (vs1 - leftcol) * charw, y,
        (vs2 - vs1) * charw, lineh));
    end;
  end;

  // Render visible characters with run batching (before gutter so any
  // wide character straddling leftcol is cleanly clipped by the gutter)
  if (ln >= 0) and (ln < Length(lines)) then
  begin
    runActive := False;
    runText := '';
    runWidthCells := 0;
    vcol := 0;
    maxVCol := leftcol + viscols + 1;
    for c := 0 to High(lines[ln].chars) do
    begin
      cw := CharCellWidth(lines[ln].chars[c].ch);
      if vcol > maxVCol then
        Break;
      if vcol + cw > leftcol then
      begin
        x := gutterW + (vcol - leftcol) * charw;
        if ((ln = matchline) and (c = matchcol)) or
           ((ln = curline) and (c = curcol) and (matchline >= 0)) then
          bgMode := 2
        else if (ln = curline) and (c = curcol) and unmatchedBracket then
          bgMode := 3
        else if (c >= s1) and (c <= s2) then
          bgMode := 1
        else if lines[ln].chars[c].found then
          bgMode := 4
        else
          bgMode := 0;
        EmitChar(x, y, bgMode, lines[ln].chars[c]);
      end;
      Inc(vcol, cw);
    end;
    FlushRun;
  end;

  // Line number gutter
  if pref_showlinenumbers then
  begin
    Canvas.Brush.Style := bsSolid;
    Canvas.Brush.Color := $F4F4F4;
    Canvas.FillRect(Bounds(0, y, gutterW - 2, lineh));

    if (ln >= 0) and (ln < Length(lines)) and lines[ln].marked then
    begin
      Canvas.Brush.Color := clRed;
      Canvas.FillRect(Bounds(0, y, gutterW - 3, lineh));
    end;

    Canvas.Pen.Color := 11167334;
    Canvas.Pen.Mode := pmCopy;
    Canvas.MoveTo(gutterW - 3, y);
    Canvas.LineTo(gutterW - 3, y + lineh);

    if (ln >= 0) and (ln < Length(lines)) then
    begin
      Canvas.Brush.Style := bsClear;
      if lines[ln].marked then
      begin
        Canvas.Font.Color := clSilver;
        Canvas.Font.Style := [];
      end
      else if ln = curline then
      begin
        Canvas.Font.Color := clBlack;
        Canvas.Font.Style := [fsBold];
      end
      else
      begin
        Canvas.Font.Color := clGray;
        Canvas.Font.Style := [];
      end;
      numStr := Format('%4d', [ln + 1]);
      Canvas.TextOut(0, y, numStr);
      Canvas.Font.Style := [];
    end;
  end;
end;

procedure TEditor.DrawCaret;
var
  y, x, w, i, minX, vcol: Integer;
begin
  if not (FCaretVisible or Focused or ((compform <> nil) and compform.Focused)) then
    Exit;
  y := (curline - topline) * lineh;
  vcol := ColToVisualCol(curline, curcol);
  x := (vcol - leftcol) * charw - 1;
  minX := -1;
  if pref_showlinenumbers then
  begin
    Inc(x, 5 * charw);
    minX := 5 * charw - 1;
  end;
  if x < minX then
    Exit;

  w := 2;
  if FOverwrite then
  begin
    Inc(x);
    if (curline >= 0) and (curline < Length(lines)) and
       (curcol >= 0) and (curcol < Length(lines[curline].chars)) then
      w := CharCellWidth(lines[curline].chars[curcol].ch) * charw
    else
      w := charw;
  end;

  Canvas.Pen.Color := clWhite;
  Canvas.Pen.Mode := pmXor;
  for i := 0 to w - 1 do
  begin
    Canvas.MoveTo(x + i, y);
    Canvas.LineTo(x + i, y + lineh);
  end;
  Canvas.Pen.Mode := pmCopy;
  FCaretVisible := not FCaretVisible;
end;

{$IFDEF WINDOWS}
procedure TEditor.UpdateIMEPosition(force: Boolean);
var
  imc: HIMC;
  cf: COMPOSITIONFORM;
  lf: LOGFONTW;
  vcol, x, y, fsize: Integer;
  fn: UnicodeString;
begin
  if not HandleAllocated then
    Exit;
  vcol := ColToVisualCol(curline, curcol);
  x := (vcol - leftcol) * charw;
  if pref_showlinenumbers then
    Inc(x, 5 * charw);
  y := (curline - topline) * lineh;
  if x < 0 then x := 0;
  if y < 0 then y := 0;
  fsize := Max(6, pref_fontsize);

  if (not force) and (x = FLastImeX) and (y = FLastImeY) and (fsize = FLastImeFontSize) then
    Exit;

  imc := ImmGetContext(Handle);
  if imc = 0 then
    Exit;
  try
    FLastImeX := x;
    FLastImeY := y;
    FLastImeFontSize := fsize;

    FillChar(cf, SizeOf(cf), 0);
    cf.dwStyle := CFS_POINT;
    cf.ptCurrentPos.x := x;
    cf.ptCurrentPos.y := y;
    ImmSetCompositionWindow(imc, @cf);

    FillChar(lf, SizeOf(lf), 0);
    lf.lfHeight := -MulDiv(fsize, Screen.PixelsPerInch, 72);
    lf.lfCharSet := DEFAULT_CHARSET;
    if pref_fontname <> '' then
      fn := DecodeToUnicode(pref_fontname)
    else
      fn := 'Courier New';
    if Length(fn) >= LF_FACESIZE then
      SetLength(fn, LF_FACESIZE - 1);
    if Length(fn) > 0 then
      Move(fn[1], lf.lfFaceName[0], Length(fn) * SizeOf(WideChar));
    ImmSetCompositionFontW(imc, @lf);
  finally
    ImmReleaseContext(Handle, imc);
  end;
end;

procedure TEditor.WMImeStartComposition(var Msg: TLMessage);
begin
  UpdateIMEPosition(True);
  Msg.Result := 0;
end;
{$ENDIF}

procedure TEditor.CaretTimerTick(Sender: TObject);
begin
  if (not HasSelection) and HandleAllocated then
    DrawCaret;
  carettimer.Interval := 500;
end;

procedure TEditor.Paint;
var
  ln: Integer;
begin
  carettimer.Enabled := False;
  CheckSyntax;
  FindMatchingBracket;
  UpdateFunctionHelp;
  UpdateFontMetrics;
  UpdateScrollBars;
  UpdateStatusBar;

  for ln := topline to topline + vislines do
    DrawLine(ln);

  FCaretVisible := False;
  if not HasSelection then
    DrawCaret;
  {$IFDEF WINDOWS}
  if Focused then
    UpdateIMEPosition(False);
  {$ENDIF}
  carettimer.Interval := 1000;
  carettimer.Enabled := True;
end;

{ Printing }

procedure TEditor.PrintLine(x, y, ln: Integer);
var
  chH, chW, lineStep, c, cx: Integer;
  numStr: string;
begin
  Printer.Canvas.Font.Style := [];
  chH := Printer.Canvas.TextHeight('W');
  lineStep := Round(chH * 1.1);
  chW := Printer.Canvas.TextWidth('W');

  if pref_showlinenumbers then
  begin
    Printer.Canvas.Pen.Color := 11167334;
    Printer.Canvas.Pen.Width := Max(1, Round(chW * 0.1));
    Printer.Canvas.MoveTo(x + Round(chW * 4.5), y);
    Printer.Canvas.LineTo(x + Round(chW * 4.5), y + lineStep);
    Printer.Canvas.Font.Color := clGray;
    Printer.Canvas.Font.Style := [];
    numStr := Format('%4d', [ln + 1]);
    Printer.Canvas.TextOut(x, y, numStr);
    Inc(x, 5 * chW);
  end;

  if (ln < 0) or (ln >= Length(lines)) then
    Exit;

  cx := x;
  for c := 0 to High(lines[ln].chars) do
  begin
    if pref_colorcode and FIsCode then
    begin
      Printer.Canvas.Font.Color := Color_GetColor(lines[ln].chars[c].color);
      if pref_codeeditorbold and (lines[ln].chars[c].color = COL_KEYWORD) then
        Printer.Canvas.Font.Style := [fsBold]
      else if lines[ln].chars[c].color = COL_COMMENT then
        Printer.Canvas.Font.Style := [fsItalic]
      else
        Printer.Canvas.Font.Style := [];
    end
    else
    begin
      Printer.Canvas.Font.Color := clBlack;
      Printer.Canvas.Font.Style := [];
    end;
    Printer.Canvas.TextOut(cx, y, UTF8Encode(UnicodeString(lines[ln].chars[c].ch)));
    Inc(cx, CharCellWidth(lines[ln].chars[c].ch) * chW);
  end;
end;

procedure TEditor.DoPrint(const title: string);
var
  chH, lineStep, margin, linesPerPage, pageCount, page, i, y: Integer;
  firstLn, lastLn: Integer;
  header: string;
begin
  Printer.Title := 'Game Maker Code';
  Printer.BeginDoc;
  try
    Printer.Canvas.Font.Name := pref_fontname;
    Printer.Canvas.Font.Size := pref_fontsize;
    Printer.Canvas.Font.Style := [];
    chH := Printer.Canvas.TextHeight('W');
    lineStep := Max(1, Round(chH * 1.1));
    margin := Printer.PageWidth div 20;
    linesPerPage := Max(1, (Printer.PageHeight - 2 * margin) div lineStep - 2);
    pageCount := (Max(1, Length(lines)) - 1) div linesPerPage + 1;

    for page := 1 to pageCount do
    begin
      Printer.Canvas.Font.Color := clBlack;
      Printer.Canvas.Font.Style := [fsBold];
      header := Format('%s   (%s)   Page %d of %d',
        [title, DateTimeToStr(Now), page, pageCount]);
      Printer.Canvas.TextOut(margin, margin, header);

      y := margin + 2 * lineStep;
      firstLn := (page - 1) * linesPerPage;
      lastLn := Min(High(lines), page * linesPerPage - 1);
      for i := firstLn to lastLn do
      begin
        PrintLine(margin, y, i);
        Inc(y, lineStep);
      end;

      if page < pageCount then
        Printer.NewPage;
    end;
  finally
    Printer.EndDoc;
  end;
end;

{ Editing: Tabs, Keyboard, Mouse }

procedure TEditor.InsertTab;
var
  spaces, prevLn, i: Integer;
  s, prevStr: UnicodeString;
begin
  spaces := Max(1, pref_indentvalue) - (curcol mod Max(1, pref_indentvalue));
  if pref_smarttabs and (curline > 0) then
  begin
    prevLn := curline - 1;
    prevStr := TrimRight(GetLineText(prevLn));
    while (Length(prevStr) <= curcol) and (prevLn > 0) do
    begin
      Dec(prevLn);
      prevStr := TrimRight(GetLineText(prevLn));
    end;
    if Length(prevStr) > curcol then
    begin
      i := curcol + 1;
      while (i < Length(prevStr)) and not ((prevStr[i] = ' ') and (prevStr[i + 1] <> ' ')) do
        Inc(i);
      if i > curcol then
        spaces := i - curcol;
    end;
  end;

  s := GetLineText(curline);
  if Length(s) < curcol then
    s := s + SpacesU(curcol - Length(s));
  Insert(SpacesU(spaces), s, curcol + 1);
  SetLineText(curline, s);
  Inc(curcol, spaces);
  ClearSelection;
  Color_Lines(lines, curline, curline);
  UpdateFindLine(curline);
  DoChanged;
end;

procedure TEditor.HandleKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  s, prevStr, tail: UnicodeString;
  ind, prevLn, p: Integer;
begin
  // Ignore AltGr (Ctrl+Alt)
  if (ssCtrl in Shift) and (ssAlt in Shift) then
    Exit;

  case Key of
    VK_BACK:
      begin
        compPending := True;
        if compform.IsVisible then
          ShowCompletionNow(compForced);
        if HasSelection then
        begin
          UndoPush(4, 0, 100000, 0, 100000);
          DeleteSelectedRange;
          Color_All(lines);
          UpdateFindAll;
        end
        else if (curcol = 0) and (curline > 0) then
        begin
          UndoPush(4, curline - 1, curline - 1, curline - 1, curline);
          selline := curline - 1;
          selcol := Length(lines[curline - 1].chars);
          DeleteSelectedRange;
          Color_Lines(lines, curline, curline);
          UpdateFindLine(curline);
        end
        else if curcol > 0 then
        begin
          UndoPush(2, curline, curline, curline, curline);
          s := GetLineText(curline);
          if ssCtrl in Shift then
          begin
            p := WordStart(s, curcol - 1);
            selcol := Min(curcol - 1, p);
          end
          else
            selcol := curcol - 1;

          ind := LeadingSpaces(s);
          if (not (ssCtrl in Shift)) and pref_automaticindent and (ind = curcol) then
          begin
            prevLn := curline - 1;
            while prevLn >= 0 do
            begin
              prevStr := GetLineText(prevLn);
              if LeadingSpaces(prevStr) < ind then
              begin
                selcol := LeadingSpaces(prevStr);
                Break;
              end;
              Dec(prevLn);
            end;
          end;
          DeleteSelectedRange;
          Color_Lines(lines, curline, curline);
          UpdateFindLine(curline);
        end;
        DoChanged;
        ResetCompletionTimer;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_TAB:
      begin
        compPending := False;
        if HasSelection then
        begin
          if ssShift in Shift then
            UnindentSelection
          else
            IndentSelection;
        end
        else
        begin
          if ssShift in Shift then
            UnindentSelection
          else
          begin
            UndoPush(3, curline, curline, curline, curline);
            InsertTab;
            EnsureCursorVisible;
            Refresh;
          end;
        end;
      end;

    VK_RETURN:
      begin
        if compform.IsVisible then
        begin
          ReplaceCompletion;
          Exit;
        end;
        if HasSelection then
        begin
          UndoPush(4, 0, 100000, 0, 100000);
          DeleteSelectedRange;
          ClearSelection;
          Color_All(lines);
          UpdateFindAll;
        end;
        UndoPush(4, curline, curline + 1, curline, curline);
        ind := 0;
        if pref_automaticindent then
        begin
          prevLn := curline;
          prevStr := GetLineText(prevLn);
          while (Trim(prevStr) = '') and (prevLn > 0) do
          begin
            Dec(prevLn);
            prevStr := GetLineText(prevLn);
          end;
          ind := LeadingSpaces(prevStr);
        end;
        s := GetLineText(curline);
        tail := Copy(s, curcol + 1, Length(s));
        SetLineText(curline, Copy(s, 1, curcol));
        InsertLine(curline + 1, SpacesU(ind) + tail);
        Inc(curline);
        curcol := ind;
        ClearSelection;
        Color_Lines(lines, curline - 1, curline);
        UpdateFindRange(curline - 1, curline);
        DoChanged;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_ESCAPE:
      begin
        HideCompletionNow;
        ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_SPACE:
      begin
        if ssCtrl in Shift then
        begin
          compForced := True;
          ShowCompletionNow(True);
          Exit;
        end;
      end;

    VK_PRIOR: // PageUp
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curline := topline
        else
        begin
          curline := Max(0, curline - vislines);
          topline := Max(0, topline - vislines);
        end;
        if not pref_cursorline then
          curcol := Min(curcol, Length(lines[curline].chars));
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_NEXT: // PageDown
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curline := Min(High(lines), topline + vislines - 1)
        else
        begin
          topline := Max(0, Min(Length(lines) - vislines, topline + vislines));
          curline := Min(High(lines), curline + vislines);
        end;
        if not pref_cursorline then
          curcol := Min(curcol, Length(lines[curline].chars));
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_END:
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curline := High(lines);
        curcol := Length(lines[curline].chars);
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_HOME:
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curline := 0;
        curcol := 0;
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_LEFT:
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curcol := PrevWord(GetLineText(curline), curcol)
        else if curcol > 0 then
          Dec(curcol)
        else if (not pref_cursorline) and (curline > 0) then
        begin
          Dec(curline);
          curcol := Length(lines[curline].chars);
        end;
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_RIGHT:
      begin
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if ssCtrl in Shift then
          curcol := NextWord(GetLineText(curline), curcol)
        else if pref_cursorline or (curcol < Length(lines[curline].chars)) then
          Inc(curcol)
        else if curline < High(lines) then
        begin
          Inc(curline);
          curcol := 0;
        end;
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_UP:
      begin
        if compform.IsVisible then
        begin
          compform.MoveUp;
          Exit;
        end;
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if curline > 0 then
          Dec(curline);
        if not pref_cursorline then
          curcol := Min(curcol, Length(lines[curline].chars));
        if ssCtrl in Shift then
          topline := Max(0, topline - 1);
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_DOWN:
      begin
        if compform.IsVisible then
        begin
          compform.MoveDown;
          Exit;
        end;
        if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
        if curline < High(lines) then
          Inc(curline);
        if not pref_cursorline then
          curcol := Min(curcol, Length(lines[curline].chars));
        if ssCtrl in Shift then
          topline := Max(0, Min(Length(lines) - vislines, topline + 1));
        if not (ssShift in Shift) then ClearSelection;
        EnsureCursorVisible;
        Refresh;
      end;

    VK_INSERT:
      begin
        FOverwrite := not FOverwrite;
        Refresh;
      end;

    VK_DELETE:
      begin
        if HasSelection then
        begin
          UndoPush(4, 0, 100000, 0, 100000);
          DeleteSelectedRange;
          Color_All(lines);
          UpdateFindAll;
        end
        else if (curcol < Length(lines[curline].chars)) or (curline >= High(lines)) then
        begin
          UndoPush(2, curline, curline, curline, curline);
          selline := curline;
          if ssCtrl in Shift then
          begin
            p := WordEnd(GetLineText(curline), curcol);
            selcol := Max(curcol + 1, p);
          end
          else
            selcol := curcol + 1;
          DeleteSelectedRange;
          Color_Lines(lines, curline, curline);
          UpdateFindLine(curline);
        end
        else
        begin
          UndoPush(4, curline, curline, curline, curline + 1);
          selline := curline + 1;
          selcol := 0;
          DeleteSelectedRange;
          Color_Lines(lines, curline, curline);
          UpdateFindLine(curline);
        end;
        DoChanged;
        EnsureCursorVisible;
        Refresh;
      end;

    Ord('A'): if ssCtrl in Shift then SelectAll;
    Ord('C'): if ssCtrl in Shift then CopyToClipboard;
    Ord('D'): if ssCtrl in Shift then DeleteSelection;
    Ord('I'):
      begin
        if (ssCtrl in Shift) and (ssShift in Shift) then UnindentSelection
        else if ssCtrl in Shift then IndentSelection;
      end;
    Ord('V'): if ssCtrl in Shift then PasteFromClipboard;
    Ord('X'): if ssCtrl in Shift then CutToClipboard;
    Ord('Z'):
      begin
        if (ssCtrl in Shift) and (ssShift in Shift) then Redo
        else if ssCtrl in Shift then Undo;
      end;
    Ord('Y'): if ssCtrl in Shift then Redo;
    VK_F7:  PopDecFontClick(Self);
    VK_F8:  PopIncFontClick(Self);
    VK_F9:  PopLineNumbersClick(Self);
    VK_F10: PopColorCodingClick(Self);
    VK_F11: PopCompletionClick(Self);
    VK_F12: PopShowResourceClick(Self);
  end;
end;

procedure TEditor.InsertUnicodeText(const txt: UnicodeString);
var
  hadSel: Boolean;
  s: UnicodeString;
begin
  if txt = '' then
    Exit;

  hadSel := HasSelection;
  if hadSel then
  begin
    UndoPush(4, 0, 100000, 0, 100000);
    DeleteSelectedRange;
    Color_All(lines);
    UpdateFindAll;
  end
  else
    UndoPush(3, curline, curline, curline, curline);

  s := GetLineText(curline);
  if Length(s) < curcol then
    s := s + SpacesU(curcol - Length(s));

  if (not hadSel) and FOverwrite and (curcol < Length(s)) and (Length(txt) = 1) then
    s[curcol + 1] := txt[1]
  else
    Insert(txt, s, curcol + 1);

  SetLineText(curline, s);
  Color_Lines(lines, curline, curline);
  UpdateFindLine(curline);
  DoChanged;
  Inc(curcol, Length(txt));
  ClearSelection;
  EnsureCursorVisible;
  if (Length(txt) = 1) and IsIdentChar(txt[1]) then
  begin
    compPending := True;
    ResetCompletionTimer;
  end
  else
    HideCompletionNow;
  {$IFDEF WINDOWS}
  UpdateIMEPosition(False);
  {$ENDIF}
  Refresh;
end;

procedure TEditor.HandleUTF8KeyPress(Sender: TObject; var UTF8Key: TUTF8Char);
var
  u: UnicodeString;
begin
  if (UTF8Key = ' ') and KeyDownState(VK_CONTROL) then
  begin
    compForced := True;
    ShowCompletionNow(True);
    UTF8Key := '';
    Exit;
  end;

  u := UTF8Decode(UTF8Key);
  if (Length(u) >= 1) and (u[1] >= #32) and (u[1] <> #127) then
  begin
    InsertUnicodeText(u);
    UTF8Key := '';
  end;
end;

procedure TEditor.HandleKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = ' ') and KeyDownState(VK_CONTROL) then
  begin
    compForced := True;
    ShowCompletionNow(True);
    Key := #0;
    Exit;
  end;

  if (Key >= #32) and (Key <> #127) then
  begin
    InsertUnicodeText(UnicodeString(WideChar(Ord(Key))));
    Key := #0;
  end;
end;

procedure TEditor.HandleMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ln, col: Integer;
  sl: TStringList;
begin
  if CanFocus then
    SetFocus;
  if (ssDouble in Shift) or (Button <> mbLeft) then
    Exit;

  ln := topline + Y div Max(1, lineh);
  if ln < 0 then ln := 0;
  if ln >= Length(lines) then ln := High(lines);

  col := PixelXToCol(ln, X, False);

  FMouseMode := -1;
  if IsInSelection(ln, col) then
  begin
    UndoPush(4, 0, 100000, 0, 100000);
    if ssCtrl in Shift then
    begin
      sl := TStringList.Create;
      try
        CopySelectionToList(sl);
        ClearSelection;
        InsertListAt(sl, ln, col);
      finally
        sl.Free;
      end;
      Color_All(lines);
      UpdateFindAll;
      DoChanged;
      EnsureCursorVisible;
      Refresh;
    end;
    FMouseMode := 2;
    Cursor := crDrag;
  end
  else
  begin
    if ssShift in Shift then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
    curline := ln;
    curcol := col;
    if not (ssShift in Shift) then
      ClearSelection;
    FMouseMode := 1;
    Cursor := crIBeam;
    HideCompletionNow;
    Refresh;
  end;
end;

procedure TEditor.HandleMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
var
  ln, col: Integer;
  sl: TStringList;
begin
  ln := topline + Y div Max(1, lineh);
  if ln < 0 then ln := 0;
  if ln >= Length(lines) then ln := High(lines);

  col := PixelXToCol(ln, X, False);

  if FMouseMode = 1 then
  begin
    if (ln <> curline) or (col <> curcol) then
    begin
      UndoPush(1, 0, -1, 0, -1);
      curline := ln;
      curcol := col;
      EnsureCursorVisible;
      Refresh;
    end;
  end
  else if FMouseMode < 2 then
  begin
    if IsInSelection(ln, col) then
      Cursor := crDrag
    else
      Cursor := crIBeam;
  end
  else
  begin
    col := Min(col, Length(lines[ln].chars));
    if not IsInSelection(ln, col) then
    begin
      FMouseMode := 3;
      sl := TStringList.Create;
      try
        CopySelectionToList(sl);
        DeleteSelectedRange;
        if ln > High(lines) then ln := High(lines);
        col := Min(col, Length(lines[ln].chars));
        InsertListAt(sl, ln, col);
      finally
        sl.Free;
      end;
      Color_All(lines);
      UpdateFindAll;
      DoChanged;
      EnsureCursorVisible;
      Refresh;
    end;
  end;
end;

procedure TEditor.HandleMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ln, col: Integer;
begin
  if FMouseMode = 2 then
  begin
    UndoPush(0, 0, -1, 0, -1);
    ln := topline + Y div Max(1, lineh);
    if ln < 0 then ln := 0;
    if ln >= Length(lines) then ln := High(lines);
    col := PixelXToCol(ln, X, False);
    curline := ln;
    curcol := col;
    ClearSelection;
    Refresh;
  end;
  FMouseMode := -1;
  Cursor := crIBeam;
end;

procedure TEditor.HandleMouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
  if KeyDownState(VK_SHIFT) then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
  Handled := True;
  if KeyDownState(VK_CONTROL) then
  begin
    if curline > 0 then
      Dec(curline);
    if not KeyDownState(VK_SHIFT) then
      ClearSelection;
    EnsureCursorVisible;
  end
  else
    topline := Max(0, topline - 4);
  Refresh;
end;

procedure TEditor.HandleMouseWheelDown(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
  if KeyDownState(VK_SHIFT) then UndoPush(1, 0, -1, 0, -1) else UndoPush(0, 0, -1, 0, -1);
  Handled := True;
  if KeyDownState(VK_CONTROL) then
  begin
    if curline < High(lines) then
      Inc(curline);
    if not KeyDownState(VK_SHIFT) then
      ClearSelection;
    EnsureCursorVisible;
  end
  else
    topline := Max(0, Min(Length(lines) - vislines, topline + 4));
  Refresh;
end;

procedure TEditor.HandleDblClick(Sender: TObject);
var
  pt: TPoint;
  ln, col: Integer;
  s: UnicodeString;
begin
  UndoPush(1, 0, -1, 0, -1);
  if CanFocus then
    SetFocus;
  pt := ScreenToClient(Mouse.CursorPos);
  ln := topline + pt.Y div Max(1, lineh);
  if ln < 0 then ln := 0;
  if ln >= Length(lines) then ln := High(lines);
  col := PixelXToCol(ln, pt.X, True);

  curline := ln;
  curcol := Max(0, col);
  ClearSelection;

  if col >= 0 then
  begin
    s := GetLineText(curline);
    selcol := WordStart(s, col);
    curcol := WordEnd(s, col);
  end
  else
  begin
    // Clicked in gutter: select entire line
    curcol := 0;
    selcol := 0;
    if curline = High(lines) then
      selcol := Length(lines[curline].chars)
    else
      selline := curline + 1;
  end;
  Refresh;
end;

{ Public API }

procedure TEditor.SetText(const s: string);
begin
  UndoClear;
  errline := -1;
  errcol := 0;
  FModified := False;
  SetAllText(s);
  Color_All(lines);
  UpdateFindAll;
  Refresh;
end;

function TEditor.GetText: string;
begin
  Result := GetAllText;
end;

procedure TEditor.LoadFromFile;
var
  sl: TStringList;
  i: Integer;
begin
  if not opendlg.Execute then
    Exit;
  UndoPush(4, 0, 100000, 0, 100000);
  InitLines;
  sl := TStringList.Create;
  try
    sl.LoadFromFile(opendlg.FileName);
    if sl.Count = 0 then
      sl.Add('');
    SetLength(lines, sl.Count);
    for i := 0 to sl.Count - 1 do
    begin
      lines[i].endstate := 0;
      SetLineText(i, ExpandTabsU(DecodeToUnicode(sl[i]), Max(1, pref_indentvalue)));
    end;
  finally
    sl.Free;
  end;
  Color_All(lines);
  UpdateFindAll;
  DoChanged;
  Refresh;
end;

procedure TEditor.SaveToFile;
var
  sl: TStringList;
  i: Integer;
begin
  if not savedlg.Execute then
    Exit;
  sl := TStringList.Create;
  try
    for i := 0 to High(lines) do
      sl.Add(UTF8Encode(lines[i].str));
    sl.SaveToFile(savedlg.FileName);
  finally
    sl.Free;
  end;
end;

procedure TEditor.PrintCode(const title: string);
begin
  if printdlg.Execute then
    DoPrint(title);
end;

procedure TEditor.CutToClipboard;
begin
  if not HasSelection then
    Exit;
  UndoPush(4, 0, 100000, 0, 100000);
  CopyToClipboard;
  DeleteSelectedRange;
  Color_All(lines);
  UpdateFindAll;
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.CopyToClipboard;
var
  l1, c1, l2, c2, i: Integer;
  res: UnicodeString;
begin
  if not HasSelection then
    Exit;
  if (curline < selline) or ((curline = selline) and (curcol <= selcol)) then
  begin
    l1 := curline; c1 := curcol;
    l2 := selline; c2 := selcol;
  end
  else
  begin
    l1 := selline; c1 := selcol;
    l2 := curline; c2 := curcol;
  end;

  if l1 = l2 then
  begin
    res := Copy(GetLineText(l1), c1 + 1, c2 - c1);
    if c2 > Length(lines[l1].chars) then
      res := res + #13#10;
  end
  else
  begin
    res := Copy(GetLineText(l1), c1 + 1, Length(GetLineText(l1))) + #13#10;
    for i := l1 + 1 to l2 - 1 do
      res := res + GetLineText(i) + #13#10;
    res := res + Copy(GetLineText(l2), 1, c2);
    if c2 > Length(lines[l2].chars) then
      res := res + #13#10;
  end;

  Clipboard.AsText := UTF8Encode(res);
end;

function TEditor.ClipboardCanPaste: Boolean;
begin
  Result := Clipboard.HasFormat(CF_TEXT) or Clipboard.HasFormat(CF_UNICODETEXT);
end;

procedure TEditor.PasteFromClipboard;
var
  clipTxt: string;
  lineStr, pre, post, firstU, lastU: UnicodeString;
  sl: TStringList;
  i, len, tabSize: Integer;
begin
  if not ClipboardCanPaste then
    Exit;

  UndoPush(4, 0, 100000, 0, 100000);
  if HasSelection then
    DeleteSelectedRange;

  lineStr := GetLineText(curline);
  pre := Copy(lineStr, 1, curcol);
  if Length(pre) < curcol then
    pre := pre + SpacesU(curcol - Length(pre));
  post := Copy(lineStr, curcol + 1, Length(lineStr));

  clipTxt := Clipboard.AsText;
  tabSize := Max(1, pref_indentvalue);
  sl := TStringList.Create;
  try
    sl.Text := clipTxt;
    len := Length(clipTxt);
    if (len > 0) and ((clipTxt[len] = #10) or (clipTxt[len] = #13)) then
      sl.Add('');
    if sl.Count = 0 then
      sl.Add('');

    firstU := pre + ExpandTabsU(DecodeToUnicode(sl[0]), tabSize);
    if sl.Count = 1 then
    begin
      curcol := Length(firstU);
      SetLineText(curline, firstU + post);
    end
    else
    begin
      SetLineText(curline, firstU);
      for i := 1 to sl.Count - 2 do
      begin
        InsertLine(curline + 1, ExpandTabsU(DecodeToUnicode(sl[i]), tabSize));
        Inc(curline);
      end;
      lastU := ExpandTabsU(DecodeToUnicode(sl[sl.Count - 1]), tabSize);
      curcol := Length(lastU);
      InsertLine(curline + 1, lastU + post);
      Inc(curline);
    end;
  finally
    sl.Free;
  end;

  ClearSelection;
  Color_All(lines);
  UpdateFindAll;
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.SelectAll;
begin
  UndoPush(1, 0, -1, 0, -1);
  selline := 0;
  selcol := 0;
  curline := High(lines);
  curcol := Length(lines[curline].chars);
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.DeleteSelection;
begin
  if not HasSelection then
    Exit;
  UndoPush(4, 0, 100000, 0, 100000);
  DeleteSelectedRange;
  Color_All(lines);
  UpdateFindAll;
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.IndentSelection;
var
  l1, l2, maxCol, i, ind: Integer;
begin
  l1 := Min(curline, selline);
  l2 := Max(curline, selline);
  maxCol := Max(curcol, selcol);
  if (l2 > l1) and (maxCol = 0) then
    Dec(l2);

  ind := Max(1, pref_indentvalue);
  UndoPush(4, l1, l2, l1, l2);
  for i := l1 to l2 do
    SetLineText(i, SpacesU(ind) + GetLineText(i));
  if selcol > 0 then Inc(selcol, ind);
  if curcol > 0 then Inc(curcol, ind);
  Color_Lines(lines, l1, l2);
  UpdateFindRange(l1, l2);
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

procedure TEditor.UnindentSelection;
var
  l1, l2, maxCol, i, minSp, sp: Integer;
  s: UnicodeString;
begin
  l1 := Min(curline, selline);
  l2 := Max(curline, selline);
  maxCol := Max(curcol, selcol);
  if (l2 > l1) and (maxCol = 0) then
    Dec(l2);

  UndoPush(4, l1, l2, l1, l2);
  minSp := Max(1, pref_indentvalue);
  for i := l1 to l2 do
  begin
    s := GetLineText(i);
    sp := LeadingSpaces(s);
    if (sp < minSp) and (Trim(s) <> '') then
      minSp := sp;
  end;
  if minSp <= 0 then
    Exit;

  for i := l1 to l2 do
  begin
    s := GetLineText(i);
    if LeadingSpaces(s) >= minSp then
      SetLineText(i, Copy(s, minSp + 1, Length(s)))
    else
      SetLineText(i, TrimLeft(s));
  end;
  selcol := Max(0, selcol - minSp);
  curcol := Max(0, curcol - minSp);
  Color_Lines(lines, l1, l2);
  UpdateFindRange(l1, l2);
  DoChanged;
  EnsureCursorVisible;
  Refresh;
end;

function TEditor.CanUndo: Boolean;
begin
  Result := canundo_flag;
end;

function TEditor.CanRedo: Boolean;
begin
  Result := canredo_flag;
end;

procedure TEditor.Undo;
begin
  DoUndo;
end;

procedure TEditor.Redo;
begin
  DoRedo;
end;

procedure TEditor.SetSearch(const str: string; caseSens, wholeWord: Boolean);
var
  strU: UnicodeString;
begin
  strU := DecodeToUnicode(str);
  if (strU <> searchStr) or (caseSens <> searchCase) or (wholeWord <> searchWhole) then
  begin
    searchStr := strU;
    searchCase := caseSens;
    searchWhole := wholeWord;
    UpdateFindAll;
    Refresh;
  end;
end;

function TEditor.FindFirst: Boolean;
begin
  Result := InternalFindFirst;
  if Result then
  begin
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.FindLast: Boolean;
begin
  Result := InternalFindLast;
  if Result then
  begin
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.FindPrevious: Boolean;
begin
  Result := InternalFindPrev;
  if Result then
  begin
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.FindNext: Boolean;
begin
  Result := InternalFindNext;
  if Result then
  begin
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.ReplaceFirst(const repl: string): Boolean;
begin
  Result := InternalFindFirst;
  if Result then
  begin
    UndoPush(3, curline, curline, curline, curline);
    ReplaceCurrentMatch(DecodeToUnicode(repl));
    DoChanged;
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.ReplaceLast(const repl: string): Boolean;
begin
  Result := InternalFindLast;
  if Result then
  begin
    UndoPush(3, curline, curline, curline, curline);
    ReplaceCurrentMatch(DecodeToUnicode(repl));
    DoChanged;
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.ReplacePrevious(const repl: string): Boolean;
begin
  Result := InternalFindPrev;
  if Result then
  begin
    UndoPush(3, curline, curline, curline, curline);
    ReplaceCurrentMatch(DecodeToUnicode(repl));
    DoChanged;
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.ReplaceNext(const repl: string): Boolean;
begin
  Result := InternalFindNext;
  if Result then
  begin
    UndoPush(3, curline, curline, curline, curline);
    ReplaceCurrentMatch(DecodeToUnicode(repl));
    DoChanged;
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

function TEditor.ReplaceAll(const repl: string): Boolean;
var
  replU: UnicodeString;
begin
  Result := InternalFindFirst;
  if Result then
  begin
    replU := DecodeToUnicode(repl);
    UndoPush(4, 0, 100000, 0, 100000);
    ReplaceCurrentMatch(replU);
    while True do
    begin
      curcol := Max(0, selcol - 1);
      if not InternalFindNext then
        Break;
      ReplaceCurrentMatch(replU);
    end;
    DoChanged;
    EnsureCursorVisible;
    if CanFocus then SetFocus;
    Refresh;
  end;
end;

procedure TEditor.RefreshEditor;
begin
  Refresh;
end;

procedure TEditor.GotoPosition(line, col: Integer);
begin
  if line < 0 then line := 0;
  if line > High(lines) then line := High(lines);
  if col < 0 then col := 0;
  if col > Length(lines[line].chars) then col := Length(lines[line].chars);
  curline := line;
  curcol := col;
  selline := line;
  selcol := col;
  EnsureCursorVisible;
  Refresh;
end;

end.
