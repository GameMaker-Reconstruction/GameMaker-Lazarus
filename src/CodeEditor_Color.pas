unit CodeEditor_Color;

{$mode delphi}{$H+}

interface

uses
  Graphics;

const
  COL_NORMAL   = 0;
  COL_KEYWORD  = 1;
  COL_VALUE    = 2;
  COL_COMMENT  = 3;
  COL_CONSTANT = 4;
  COL_VARIABLE = 5;
  COL_FUNCTION = 6;
  COL_SCRIPT   = 7;
  COL_RESOURCE = 8;

type
  TCharInfo = record
    ch: WideChar;
    color: Integer;
    found: Boolean;
  end;

  TLineInfo = record
    str: UnicodeString;
    chars: array of TCharInfo;
    endstate: Integer;
    marked: Boolean;
  end;

  TCodeLines = array of TLineInfo;

function IsKeyword(const s: string): Boolean;
procedure Color_Line(var line: TLineInfo; startstate: Integer);
procedure Color_Lines(var lines: array of TLineInfo; first, last: Integer);
procedure Color_All(var lines: array of TLineInfo);
function Color_GetColor(kind: Integer): TColor;

implementation

uses
  Object_Main, Room_Main, Sprite_Main, Sound_Main, Background_Main,
  Script_Main, Path_Main, Font_Main, TimeLine_Main, Trigger_Main,
  Code_Variable, Code_Function, Code_Constant, Maker_Preferences;

function IsKeyword(const s: string): Boolean;
begin
  Result :=
    (s = 'begin') or (s = 'end') or (s = 'if') or (s = 'then') or
    (s = 'else') or (s = 'while') or (s = 'do') or (s = 'for') or
    (s = 'break') or (s = 'continue') or (s = 'with') or (s = 'until') or
    (s = 'repeat') or (s = 'exit') or (s = 'and') or (s = 'or') or
    (s = 'xor') or (s = 'not') or (s = 'return') or (s = 'mod') or
    (s = 'div') or (s = 'self') or (s = 'other') or (s = 'all') or
    (s = 'noone') or (s = 'global') or (s = 'local') or (s = 'switch') or
    (s = 'case') or (s = 'default') or (s = 'var') or (s = 'globalvar');
end;

function Color_GetColor(kind: Integer): TColor;
begin
  if (kind >= 0) and (kind <= 11) then
    Result := pref_codecolors[kind]
  else
    Result := pref_codecolors[0];
end;

procedure Color_Line(var line: TLineInfo; startstate: Integer);
var
  i, j, n, startPos, col: Integer;
  word: string;
  c: WideChar;
begin
  n := Length(line.chars);
  for i := 0 to n - 1 do
    line.chars[i].color := COL_NORMAL;

  i := 0;
  line.endstate := startstate;

  case startstate of
    1: // inside /* ... */ comment
      begin
        while i < n do
        begin
          if (i > 0) and (line.chars[i - 1].ch = '*') and (line.chars[i].ch = '/') then
          begin
            line.chars[i].color := COL_COMMENT;
            Inc(i);
            line.endstate := 0;
            Break;
          end;
          line.chars[i].color := COL_COMMENT;
          Inc(i);
        end;
      end;
    2: // inside '...' string
      begin
        while i < n do
        begin
          if line.chars[i].ch = '''' then
          begin
            line.chars[i].color := COL_VALUE;
            Inc(i);
            line.endstate := 0;
            Break;
          end;
          line.chars[i].color := COL_VALUE;
          Inc(i);
        end;
      end;
    3: // inside "..." string
      begin
        while i < n do
        begin
          if line.chars[i].ch = '"' then
          begin
            line.chars[i].color := COL_VALUE;
            Inc(i);
            line.endstate := 0;
            Break;
          end;
          line.chars[i].color := COL_VALUE;
          Inc(i);
        end;
      end;
  end;

  while i < n do
  begin
    c := line.chars[i].ch;
    if (i < n - 1) and (c = '/') and (line.chars[i + 1].ch = '*') then
    begin
      startPos := i;
      line.endstate := 1;
      line.chars[i].color := COL_COMMENT;
      line.chars[i + 1].color := COL_COMMENT;
      Inc(i, 2);
      while i < n do
      begin
        if (i > startPos + 2) and (line.chars[i - 1].ch = '*') and (line.chars[i].ch = '/') then
        begin
          line.chars[i].color := COL_COMMENT;
          Inc(i);
          line.endstate := 0;
          Break;
        end;
        line.chars[i].color := COL_COMMENT;
        Inc(i);
      end;
    end
    else if (i < n - 1) and (c = '/') and (line.chars[i + 1].ch = '/') then
    begin
      while i < n do
      begin
        line.chars[i].color := COL_COMMENT;
        Inc(i);
      end;
    end
    else if c = '''' then
    begin
      line.endstate := 2;
      line.chars[i].color := COL_VALUE;
      Inc(i);
      while i < n do
      begin
        if line.chars[i].ch = '''' then
        begin
          line.chars[i].color := COL_VALUE;
          Inc(i);
          line.endstate := 0;
          Break;
        end;
        line.chars[i].color := COL_VALUE;
        Inc(i);
      end;
    end
    else if c = '"' then
    begin
      line.endstate := 3;
      line.chars[i].color := COL_VALUE;
      Inc(i);
      while i < n do
      begin
        if line.chars[i].ch = '"' then
        begin
          line.chars[i].color := COL_VALUE;
          Inc(i);
          line.endstate := 0;
          Break;
        end;
        line.chars[i].color := COL_VALUE;
        Inc(i);
      end;
    end
    else if (c >= '0') and (c <= '9') then
    begin
      while (i < n) and (((line.chars[i].ch >= '0') and (line.chars[i].ch <= '9')) or (line.chars[i].ch = '.')) do
      begin
        line.chars[i].color := COL_VALUE;
        Inc(i);
      end;
    end
    else if c = '$' then
    begin
      line.chars[i].color := COL_VALUE;
      Inc(i);
      while (i < n) and (
        ((line.chars[i].ch >= '0') and (line.chars[i].ch <= '9')) or
        ((line.chars[i].ch >= 'A') and (line.chars[i].ch <= 'F')) or
        ((line.chars[i].ch >= 'a') and (line.chars[i].ch <= 'f'))) do
      begin
        line.chars[i].color := COL_VALUE;
        Inc(i);
      end;
    end
    else if ((c >= 'a') and (c <= 'z')) or ((c >= 'A') and (c <= 'Z')) or (c = '_') then
    begin
      word := '';
      startPos := i;
      while (i < n) and (
        ((line.chars[i].ch >= 'a') and (line.chars[i].ch <= 'z')) or
        ((line.chars[i].ch >= 'A') and (line.chars[i].ch <= 'Z')) or
        ((line.chars[i].ch >= '0') and (line.chars[i].ch <= '9')) or
        (line.chars[i].ch = '_')) do
      begin
        word := word + AnsiChar(line.chars[i].ch);
        Inc(i);
      end;

      if IsKeyword(word) then
        col := COL_KEYWORD
      else if Object_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Room_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Sprite_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Sound_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Background_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Script_Find(word) >= 0 then
        col := COL_SCRIPT
      else if Path_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Font_Find(word) >= 0 then
        col := COL_RESOURCE
      else if TimeLine_Find(word) >= 0 then
        col := COL_RESOURCE
      else if Trigger_Find_Constant(word) >= 0 then
        col := COL_CONSTANT
      else if Variable_Local_Exists(word) then
        col := COL_VARIABLE
      else if Variable_Global_Exists(word) then
        col := COL_VARIABLE
      else if Code_Function_Find_Simple(word) then
        col := COL_FUNCTION
      else if Code_Constant_Find_Simple(word) then
        col := COL_CONSTANT
      else
        col := COL_NORMAL;

      for j := startPos to i - 1 do
        line.chars[j].color := col;
    end
    else if (c = '{') or (c = '}') then
    begin
      line.chars[i].color := COL_KEYWORD;
      Inc(i);
    end
    else
      Inc(i);
  end;
end;

procedure Color_Lines(var lines: array of TLineInfo; first, last: Integer);
var
  i, state, prevstate: Integer;
begin
  if Length(lines) = 0 then
    Exit;
  if first < 0 then
    first := 0;
  state := 0;
  if first > 0 then
    state := lines[first - 1].endstate;
  prevstate := 0;
  i := first;
  while (i <= last) or (state <> prevstate) do
  begin
    if i > High(lines) then
      Break;
    prevstate := lines[i].endstate;
    Color_Line(lines[i], state);
    state := lines[i].endstate;
    Inc(i);
  end;
end;

procedure Color_All(var lines: array of TLineInfo);
begin
  if Length(lines) > 0 then
    Color_Lines(lines, 0, High(lines));
end;

end.
