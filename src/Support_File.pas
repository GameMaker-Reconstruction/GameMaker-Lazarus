unit Support_File;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Forms, Dialogs, Controls, DateUtils, Process, LCLIntf;

var
  tempmain: string;
  tempdir: string;

function File_ShellOpen(prog, args, dir: string): Boolean;
function File_Execute(prog, args, dir: string; wait: Boolean): Boolean;
function File_ShellExecute(prog, args, dir: string; wait: Boolean = False): Boolean;
function File_EditExternal(str, prog: string): string;
function CreateTempDir(dir: string): Boolean;
procedure MakeTempDir;
procedure DestroyDir(base, dir: string);
procedure DestroyTempDir;
function File_TempFile(ext: string): string;
procedure File_RemoveTempDirs;

implementation

{$IFDEF MSWINDOWS}
uses
  Windows, ShellAPI;
{$ENDIF}

function File_ShellOpen(prog, args, dir: string): Boolean;
{$IFDEF MSWINDOWS}
var
  wProg, wArgs, wDir: UnicodeString;
begin
  wProg := UnicodeString(prog);
  wArgs := UnicodeString(args);
  wDir := UnicodeString(dir);
  Result := ShellExecuteW(0, 'open', PWideChar(wProg), PWideChar(wArgs),
    PWideChar(wDir), SW_SHOW) > 32;
end;
{$ELSE}
begin
  Result := File_ShellExecute(prog, args, dir, False);
end;
{$ENDIF}

function File_Execute(prog, args, dir: string; wait: Boolean): Boolean;
var
  Proc: TProcess;
begin
  Result := False;
  Proc := TProcess.Create(nil);
  try
    try
      {$PUSH}{$WARN SYMBOL_DEPRECATED OFF}
      if args <> '' then
        Proc.CommandLine := '"' + prog + '" ' + args
      else
        Proc.CommandLine := '"' + prog + '"';
      {$POP}
      if dir <> '' then
        Proc.CurrentDirectory := dir;
      Proc.Execute;
      if wait then
      begin
        while Proc.Running do
        begin
          Application.ProcessMessages;
          Sleep(100);
        end;
      end;
      Result := True;
    except
      Result := False;
    end;
  finally
    Proc.Free;
  end;
end;

function File_ShellExecute(prog, args, dir: string; wait: Boolean = False): Boolean;
var
  s: string;
begin
  Result := False;
  {$IFDEF DARWIN}
  if AnsiPos('http', LowerCase(prog)) = 1 then
  begin
    args := prog + ' ' + args;
    prog := 'open';
  end;
  Result := File_Execute(prog, args, dir, wait);
  {$ELSE}
  if (AnsiPos('http', LowerCase(prog)) = 1) or
     (AnsiPos('mailto:', LowerCase(prog)) = 1) then
  begin
    Result := OpenURL(prog);
    Exit;
  end;
  if SameText(prog, 'open') then
  begin
    s := Trim(args);
    if (AnsiPos('http', LowerCase(s)) = 1) or
       (AnsiPos('mailto:', LowerCase(s)) = 1) then
    begin
      Result := OpenURL(s);
      Exit;
    end;
    if (Length(s) >= 2) and (s[1] = '"') and (s[Length(s)] = '"') then
      s := Copy(s, 2, Length(s) - 2);
    Result := OpenDocument(s);
    Exit;
  end;
  Result := File_Execute(prog, args, dir, wait);
  {$ENDIF}
end;

function File_EditExternal(str, prog: string): string;
var
  fn, s: string;
  f: TextFile;
begin
  Result := str;
  if (prog <> '') and FileExists(prog) then
  begin
    fn := File_TempFile('.txt');
    AssignFile(f, fn);
    Rewrite(f);
    Write(f, str);
    CloseFile(f);
    {$IFDEF DARWIN}
    File_ShellExecute('open', '-W -n -a "' + prog + '" "' + fn + '"', ExtractFilePath(prog), True);
    {$ELSE}
    File_Execute(prog, '"' + fn + '"', ExtractFilePath(prog), True);
    {$ENDIF}
    if FileExists(fn) then
    begin
      Result := '';
      AssignFile(f, fn);
      Reset(f);
      while not Eof(f) do
      begin
        ReadLn(f, s);
        Result := Result + s + #13#10;
      end;
      CloseFile(f);
      SysUtils.DeleteFile(fn);
    end
    else
      ShowMessage('Failed to read back the code file.');
  end;
end;

function CreateTempDir(dir: string): Boolean;
begin
  tempmain := ExcludeTrailingPathDelimiter(dir);
  repeat
    tempdir := tempmain + DirectorySeparator + 'gm_ttt_' + IntToStr(Random(100000));
  until not DirectoryExists(tempdir);
  Result := ForceDirectories(tempdir);
end;

procedure MakeTempDir;
var
  s, tdfile: string;
  f: TextFile;
begin
  Randomize;
  {$IFDEF DARWIN}
  s := GetEnvironmentVariable('temp');
  if s = '' then
    s := '/tmp';
  if not CreateTempDir(s) then
    if not CreateTempDir('/tmp') then
      if not CreateTempDir(GetCurrentDir) then
        ShowMessage('Failed to create temp dir. This can cause serious problems with sounds, etc.');
  {$ELSE}
  s := 'C:\temp';
  tdfile := '';
  if Application <> nil then
    tdfile := ExtractFilePath(Application.ExeName) + 'tempdir.txt';
  if (tdfile <> '') and FileExists(tdfile) then
  begin
    AssignFile(f, tdfile);
    Reset(f);
    ReadLn(f, s);
    CloseFile(f);
  end
  else
  begin
    s := SysUtils.GetEnvironmentVariable('TEMP');
    if s = '' then
      s := SysUtils.GetEnvironmentVariable('TMP');
    if s = '' then
      s := GetTempDir(False);
    if s = '' then
      s := 'C:\temp';
  end;
  if not CreateTempDir(s) then
    if not CreateTempDir(GetTempDir(False)) then
      if not CreateTempDir('C:\temp') then
        if not CreateTempDir(GetCurrentDir) then
          ShowMessage('Failed to create temp dir. This can cause serious problems with sounds, etc.');
  {$ENDIF}
end;

procedure DestroyDir(base, dir: string);
var
  sr: TSearchRec;
  p: string;
begin
  if DirectoryExists(dir) then
  begin
    p := IncludeTrailingPathDelimiter(dir);
    if FindFirst(p + '*', faAnyFile, sr) = 0 then
    begin
      try
        repeat
          if (sr.Attr and faDirectory) <> 0 then
          begin
            if (sr.Name <> '.') and (sr.Name <> '..') then
              DestroyDir(base, p + sr.Name);
          end
          else if Pos(base, dir) = 1 then
            SysUtils.DeleteFile(p + sr.Name);
        until FindNext(sr) <> 0;
      finally
        SysUtils.FindClose(sr);
      end;
    end;
    RemoveDir(dir);
  end;
end;

procedure DestroyTempDir;
begin
  DestroyDir(tempdir, tempdir);
end;

function File_TempFile(ext: string): string;
begin
  repeat
    Result := tempdir + DirectorySeparator + 'a' + IntToStr(Random(100000)) + ext;
  until not FileExists(Result);
end;

procedure File_RemoveTempDirs;
var
  sr: TSearchRec;
  list: TStringList;
  i: Integer;
begin
  if DirectoryExists(tempmain) then
  begin
    list := TStringList.Create;
    try
      if FindFirst(tempmain + DirectorySeparator + 'gm_ttt_*', faDirectory, sr) = 0 then
      begin
        try
          repeat
            if Today - 8 > FileDateToDateTime(sr.Time) then
              list.Add(tempmain + DirectorySeparator + sr.Name);
          until FindNext(sr) <> 0;
        finally
          SysUtils.FindClose(sr);
        end;
      end;
      if list.Count >= 16 then
      begin
        if MessageDlg(
          'Game Maker detected ' + IntToStr(list.Count) +
          ' old temp folders left over from earlier runs of Game Maker' +
          ' or games created with it. Do you want me to remove these?' +
          ' (you can switch off this test in the preferences)',
          mtConfirmation, [mbYes, mbNo], 0) = mrYes then
        begin
          for i := 0 to list.Count - 1 do
            DestroyDir(list[i], list[i]);
        end;
      end;
    finally
      list.Free;
    end;
  end;
end;

initialization
  MakeTempDir;

finalization
  DestroyTempDir;

end.
