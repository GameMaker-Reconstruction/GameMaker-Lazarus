unit Maker_Preferences;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  ComCtrls, Buttons, Registry, MOcomponents
  {$IFDEF WINDOWS}
  , Windows
  {$ENDIF};

type
  TPreferencesForm = class(TForm)
    OKBtn: TBitBtn;
    CancelBtn: TBitBtn;
    ColorDialog1: TColorDialog;
    FontDialog1: TFontDialog;
    EditorDialog: TOpenDialog;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Bevel2: TBevel;
    GameMakerTV_text: TLabel;
    ShowRecentCheck: TCheckBox;
    HideWaitCheck: TCheckBox;
    BackupCheck: TCheckBox;
    WarningCheck: TCheckBox;
    LoadLastCheck: TCheckBox;
    ShowProgressCheck: TCheckBox;
    RemoveTempCheck: TCheckBox;
    NoWebsiteCheck: TCheckBox;
    ShowNewsCheck: TCheckBox;
    NewsBrowserCheck: TCheckBox;
    MaxBackupValue: TValueEdit;
    RadioButton1: TRadioButton;
    GameMakerTV: TComboBox;
    TabSheet5: TTabSheet;
    GroupBox3: TGroupBox;
    GroupBox5: TGroupBox;
    RoomBackgroundColourShape: TShape;
    RemoveOutsideCheck: TCheckBox;
    RememberRoomSettingsCheck: TCheckBox;
    RoomGridDefault: TCheckBox;
    FillRoomWithBackground: TCheckBox;
    GroupBox7: TGroupBox;
    SpriteOriginCheck: TCheckBox;
    GroupBox8: TGroupBox;
    Label8: TLabel;
    ActionHintsCheck: TCheckBox;
    DefaultObjectTab: TValueEdit;
    TabSheet4: TTabSheet;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Bevel1: TBevel;
    Label4: TLabel;
    GroupUndoCheck: TCheckBox;
    AutomaticIndentCheck: TCheckBox;
    SmartTabsCheck: TCheckBox;
    AutoCompletionCheck: TCheckBox;
    ShowLineNumbersCheck: TCheckBox;
    GroupBox6: TGroupBox;
    ColorShape: TShape;
    ColorList: TListBox;
    ChangeColorBtn: TButton;
    ResetColorBtn: TButton;
    ColorCodeCheck: TCheckBox;
    FontButton: TButton;
    ShowFindCheck: TCheckBox;
    CheckCodeCheck: TCheckBox;
    ArgumentHelpCheck: TCheckBox;
    SnippetsCheck: TCheckBox;
    ShowMatchingCheck: TCheckBox;
    CursorLineCheck: TCheckBox;
    UndoValue: TValueEdit;
    IndentValue: TValueEdit;
    DelayValue: TValueEdit;
    EnableBoldKeywords_Checkbox: TCheckBox;
    TabSheet3: TTabSheet;
    GroupBox2: TGroupBox;
    GroupBox10: TGroupBox;
    CodeEdit: TEdit;
    RadioCode2: TRadioButton;
    RadioCode1: TRadioButton;
    CodeButton: TButton;
    GroupBox11: TGroupBox;
    RadioEditor1: TRadioButton;
    RadioEditor2: TRadioButton;
    EditorEdit: TEdit;
    EditorButton: TButton;
    GroupBox12: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    WaveEditorEdit: TEdit;
    WaveEditorBtn: TButton;
    MidiEditorEdit: TEdit;
    MidiEditorBtn: TButton;
    Mp3EditorEdit: TEdit;
    Mp3EditorBtn: TButton;
    DebugTraceCheckBox: TCheckBox;
    roomeditorminimap: TCheckBox;
    procedure ColorListClick(Sender: TObject);
    procedure ChangeColorBtnClick(Sender: TObject);
    procedure FontButtonClick(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
    procedure CodeButtonClick(Sender: TObject);
    procedure WaveEditorBtnClick(Sender: TObject);
    procedure MidiEditorBtnClick(Sender: TObject);
    procedure Mp3EditorBtnClick(Sender: TObject);
    procedure FormCanResize(Sender: TObject; var NewWidth, NewHeight: Integer;
      var Resize: Boolean);
    procedure ColorShapeMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ResetColorBtnClick(Sender: TObject);
    procedure RoomBackgroundColourShapeMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ChangeRoomBackgroundColour(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  PREF_REG_KEY_81 = '\Software\Game Maker\Version 8.1\Preferences';
  PREF_REG_KEY_80 = '\Software\Game Maker\Version 8\Preferences';

var
  PreferencesForm: TPreferencesForm;
  pref_id: Integer;
  pref_recentfiles: array[0..7] of string;
  pref_showrecent: Boolean;
  pref_gamemakertv: Integer;
  pref_loadlast: Boolean;
  pref_backup: Boolean;
  pref_maxbackup: Integer;
  pref_showprogress: Boolean;
  pref_removetemp: Boolean;
  pref_hidewait: Boolean;
  pref_warning: Boolean;
  pref_actionhints: Boolean;
  pref_removeoutside: Boolean;
  pref_rememberroomsettings: Boolean;
  pref_roomgriddefault: Boolean;
  pref_fillroomwithbackground: Boolean;
  pref_roombackgroundcolor: TColor;
  pref_spriteorigin: Boolean;
  pref_sounddir: string;
  pref_spritedir: string;
  pref_backgrounddir: string;
  pref_gamedir: string;
  pref_scriptdir: string;
  pref_tiledir: string;
  pref_stripdir: string;
  pref_formleft: Integer;
  pref_formwidth: Integer;
  pref_formtop: Integer;
  pref_formheight: Integer;
  pref_formmaximized: Boolean;
  pref_colorcode: Boolean;
  pref_showlinenumbers: Boolean;
  pref_showmatching: Boolean;
  pref_snippets: Boolean;
  pref_checkcode: Boolean;
  pref_codecolors: array[0..11] of TColor;
  pref_groupundo: Boolean;
  pref_automaticindent: Boolean;
  pref_smarttabs: Boolean;
  pref_cursorline: Boolean;
  pref_undovalue: Integer;
  pref_indentvalue: Integer;
  pref_codeeditorinternal: Boolean;
  pref_codeeditorbold: Boolean;
  pref_codeeditor: string;
  pref_autocompletion: Boolean;
  pref_compldelay: Integer;
  pref_complwidth: Integer;
  pref_complheight: Integer;
  pref_scriptwidth: Integer;
  pref_scriptheight: Integer;
  pref_defaultobjecttab: Integer;
  pref_argumenthelp: Boolean;
  pref_functionhelp: Boolean;
  pref_findstr: array[0..16] of string;
  pref_replstr: array[0..16] of string;
  pref_findcase: Boolean;
  pref_findwhole: Boolean;
  pref_showfind: Boolean;
  pref_fontname: string;
  pref_fontsize: Integer;
  pref_fonttext: string;
  pref_imageeditorinternal: Boolean;
  pref_imageeditor: string;
  pref_waveeditor: string;
  pref_midieditor: string;
  pref_mp3editor: string;
  pref_advanced: Boolean;
  pref_nowebsite: Boolean;
  pref_nonews: Boolean;
  pref_newsbrowser: Boolean;
  pref_newsdate: Integer;
  pref_tutorial: Boolean;
  pref_showdebugtrace: Boolean;
  pref_roomminimap: Boolean;
  pref_5pice_enabled: Boolean;
  pref_5pice_target: Integer;
  pref_5pice_assetcompiler: string;
  pref_5pice_cpprunner: string;
  pref_5pice_webbrowser: string;
  pref_5pice_htmlrunner: string;
  mainkey: string;

function Reg_CheckKey(key: string): Boolean;
function Reg_Check(key: string): Boolean;
procedure Reg_WriteBoolean(key: string; val: Boolean);
procedure Reg_WriteInteger(key: string; val: Integer);
procedure Reg_WriteString(key, val: string);
function Reg_ReadBoolean(key: string; def: Boolean): Boolean;
function Reg_ReadInteger(key: string; def: Integer): Integer;
function Reg_ReadString(key, def: string): string;

procedure Preferences_ResetCodeColors;
procedure Preferences_Load;
procedure Preferences_Save;
procedure Preferences_AddRecentFile(fn: string);
procedure Preferences_DeleteRecentFile(ind: Integer);
procedure Preferences_AddFindStr(str: string);
procedure Preferences_AddReplStr(str: string);
procedure Preferences_ShowForm;

implementation

uses
  Maker_Registration;

{$R *.lfm}

var
  reg: TRegistry = nil;

procedure Preferences_ResetCodeColors;
begin
  pref_codecolors[0] := $000000;   // Normal Text (clBlack)
  pref_codecolors[1] := $800000;   // Keywords (clNavy)
  pref_codecolors[2] := $FF0000;   // Values (clBlue)
  pref_codecolors[3] := $008000;   // Comment (clGreen)
  pref_codecolors[4] := $000080;   // Constants (clMaroon)
  pref_codecolors[5] := $000080;   // Variables (clMaroon)
  pref_codecolors[6] := $000080;   // Functions (clMaroon)
  pref_codecolors[7] := $800080;   // Script Names (clPurple)
  pref_codecolors[8] := $008080;   // Resource Names (clOlive)
  pref_codecolors[9] := $FFFFFF;   // Background Colour (clWhite)
  pref_codecolors[10] := 14744314; // Current Line
  pref_codecolors[11] := 10512464; // Selection Colour
end;

function Reg_CheckKey(key: string): Boolean;
begin
  if reg = nil then
    reg := TRegistry.Create;
  Result := reg.KeyExists(key);
end;

function Reg_Check(key: string): Boolean;
begin
  if reg = nil then
    reg := TRegistry.Create;
  reg.OpenKey(mainkey, True);
  Result := reg.ValueExists(key);
  reg.CloseKey;
end;

procedure Reg_WriteBoolean(key: string; val: Boolean);
begin
  if reg = nil then
    reg := TRegistry.Create;
  reg.OpenKey(mainkey, True);
  reg.WriteBool(key, val);
  reg.CloseKey;
end;

procedure Reg_WriteInteger(key: string; val: Integer);
begin
  if reg = nil then
    reg := TRegistry.Create;
  reg.OpenKey(mainkey, True);
  reg.WriteInteger(key, val);
  reg.CloseKey;
end;

procedure Reg_WriteString(key, val: string);
begin
  if reg = nil then
    reg := TRegistry.Create;
  reg.OpenKey(mainkey, True);
  reg.WriteString(key, val);
  reg.CloseKey;
end;

function Reg_ReadBoolean(key: string; def: Boolean): Boolean;
begin
  Result := def;
  if reg = nil then
    reg := TRegistry.Create;
  if reg.KeyExists(mainkey) then
  begin
    reg.OpenKey(mainkey, True);
    if reg.ValueExists(key) then
      Result := reg.ReadBool(key);
    reg.CloseKey;
  end;
end;

function Reg_ReadInteger(key: string; def: Integer): Integer;
begin
  Result := def;
  if reg = nil then
    reg := TRegistry.Create;
  if reg.KeyExists(mainkey) then
  begin
    reg.OpenKey(mainkey, True);
    if reg.ValueExists(key) then
      Result := reg.ReadInteger(key);
    reg.CloseKey;
  end;
end;

function Reg_ReadString(key, def: string): string;
begin
  Result := def;
  if reg = nil then
    reg := TRegistry.Create;
  if reg.KeyExists(mainkey) then
  begin
    reg.OpenKey(mainkey, True);
    if reg.ValueExists(key) then
      Result := reg.ReadString(key);
    reg.CloseKey;
  end;
end;

procedure Preferences_Load;
var
  i, scrW, scrH: Integer;
  exeDir: string;
begin
  if Reg_CheckKey(PREF_REG_KEY_81) then
    mainkey := PREF_REG_KEY_81
  else
    mainkey := PREF_REG_KEY_80;

  Randomize;
  pref_5pice_enabled := False;
  pref_id := Reg_ReadInteger('Id', Random(100000000) + 100000000);

  for i := 0 to 7 do
    pref_recentfiles[i] := Reg_ReadString('Recent' + IntToStr(i), '');

  pref_showrecent := Reg_ReadBoolean('ShowRecent', True);
  pref_loadlast := Reg_ReadBoolean('LoadLast', False);
  pref_backup := Reg_ReadBoolean('Backup', True);
  pref_maxbackup := Reg_ReadInteger('MaxBackup', 1);
  pref_showprogress := Reg_ReadBoolean('ShowProgress', True);
  pref_removetemp := Reg_ReadBoolean('RemoveTemp', True);
  pref_hidewait := Reg_ReadBoolean('HideWait', True);
  pref_warning := Reg_ReadBoolean('Warning', False);
  pref_actionhints := Reg_ReadBoolean('ActionHints', True);
  pref_removeoutside := Reg_ReadBoolean('RemoveOutside', True);
  pref_rememberroomsettings := Reg_ReadBoolean('RememberRoomSettings', False);
  pref_roomgriddefault := Reg_ReadBoolean('RoomGridOnOffDefault', True);
  pref_fillroomwithbackground := Reg_ReadBoolean('FillRoomWithBackground', True);
  pref_roombackgroundcolor := TColor(Reg_ReadInteger('RoomBackgroundFullColourDefault', 0));
  pref_spriteorigin := Reg_ReadBoolean('SpriteOrigin', True);

  exeDir := ExtractFilePath(Application.ExeName);
  pref_sounddir := Reg_ReadString('SoundDir', exeDir + 'Sounds');
  pref_spritedir := Reg_ReadString('SpriteDir', exeDir + 'Sprites');
  pref_backgrounddir := Reg_ReadString('BackgroundDir', exeDir + 'Backgrounds');
  pref_gamedir := Reg_ReadString('GameDir', exeDir + 'Examples');
  pref_scriptdir := Reg_ReadString('ScriptDir', exeDir + 'Scripts');
  pref_tiledir := Reg_ReadString('TileDir', exeDir + 'Tiles');
  pref_stripdir := Reg_ReadString('StripDir', exeDir + 'Strips');

  scrW := Screen.Width;
  scrH := Screen.Height;
  if scrW <= 0 then scrW := 1024;
  if scrH <= 0 then scrH := 768;

  pref_formwidth := scrW - 60;
  if pref_formwidth > 1000 then
    pref_formwidth := 1000;
  pref_formheight := scrH - 60;
  if pref_formheight > 800 then
    pref_formheight := 800;
  pref_formleft := (scrW - pref_formwidth) div 2;
  pref_formtop := (scrH - pref_formheight) div 2;
  pref_formmaximized := True;

  pref_formleft := Reg_ReadInteger('FormLeft', pref_formleft);
  pref_formwidth := Reg_ReadInteger('FormWidth', pref_formwidth);
  pref_formtop := Reg_ReadInteger('FormTop', pref_formtop);
  pref_formheight := Reg_ReadInteger('FormHeight', pref_formheight);
  pref_formmaximized := Reg_ReadBoolean('FormMaximized', pref_formmaximized);
  if not pref_formmaximized then
  begin
    if (pref_formleft < 0) or (pref_formleft > scrW) then
      pref_formleft := 0;
    if (pref_formtop < 0) or (pref_formtop > scrH) then
      pref_formtop := 0;
    if pref_formleft > scrW - 200 then
      pref_formleft := scrW - 200;
    if pref_formtop > scrH - 200 then
      pref_formtop := scrH - 200;
  end;

  pref_gamemakertv := Reg_ReadInteger('GameMakerTV', 0);

  pref_colorcode := Reg_ReadBoolean('ColorCode', True);
  pref_showlinenumbers := Reg_ReadBoolean('ShowLineNumbers', True);
  pref_showmatching := Reg_ReadBoolean('ShowMatching', True);
  pref_snippets := Reg_ReadBoolean('Snippets', True);
  pref_checkcode := Reg_ReadBoolean('CheckCode', True);

  pref_codecolors[0] := TColor(Reg_ReadInteger('CodeColor0', $000000));
  pref_codecolors[1] := TColor(Reg_ReadInteger('CodeColor1', $800000));
  pref_codecolors[2] := TColor(Reg_ReadInteger('CodeColor2', $FF0000));
  pref_codecolors[3] := TColor(Reg_ReadInteger('CodeColor3', $008000));
  pref_codecolors[4] := TColor(Reg_ReadInteger('CodeColor4', $000080));
  pref_codecolors[5] := TColor(Reg_ReadInteger('CodeColor5', $000080));
  pref_codecolors[6] := TColor(Reg_ReadInteger('CodeColor6', $000080));
  pref_codecolors[7] := TColor(Reg_ReadInteger('CodeColor7', $800080));
  pref_codecolors[8] := TColor(Reg_ReadInteger('CodeColor8', $008080));
  pref_codecolors[9] := TColor(Reg_ReadInteger('CodeColor9', $FFFFFF));
  pref_codecolors[10] := TColor(Reg_ReadInteger('CodeColor10', 14744314));
  pref_codecolors[11] := TColor(Reg_ReadInteger('CodeColor11', 10512464));

  pref_fontname := Reg_ReadString('FontName', 'Courier New');
  pref_fontsize := Reg_ReadInteger('FontSize', 10);
  pref_groupundo := Reg_ReadBoolean('GroupUndo', True);
  pref_automaticindent := Reg_ReadBoolean('AutomaticIndent', True);
  pref_smarttabs := Reg_ReadBoolean('SmartTabs', False);
  pref_cursorline := Reg_ReadBoolean('CursorLine', False);
  pref_undovalue := Reg_ReadInteger('MaxUndo', 1000);
  pref_indentvalue := Reg_ReadInteger('IndentValue', 4);
  pref_codeeditorinternal := Reg_ReadBoolean('CodeEditorInternal', True);
  pref_codeeditorbold := Reg_ReadBoolean('CodeEditorBOLD', False);
  pref_codeeditor := Reg_ReadString('CodeEditor', '');
  pref_autocompletion := Reg_ReadBoolean('AutoCompletion', True);
  pref_compldelay := Reg_ReadInteger('ComplDelay', 750);
  pref_defaultobjecttab := Reg_ReadInteger('DefaultObjectTab', 1);
  pref_complwidth := Reg_ReadInteger('ComplWidth', 410);
  pref_complheight := Reg_ReadInteger('ComplHeight', 110);
  pref_scriptwidth := Reg_ReadInteger('ScriptWidth', 650);
  pref_scriptheight := Reg_ReadInteger('ScriptHeight', 430);
  pref_argumenthelp := Reg_ReadBoolean('ArgumentHelp', True);
  pref_functionhelp := pref_argumenthelp;

  for i := 0 to 16 do
    pref_findstr[i] := Reg_ReadString('FindStr' + IntToStr(i), '');
  for i := 0 to 16 do
    pref_replstr[i] := Reg_ReadString('ReplStr' + IntToStr(i), '');

  pref_findcase := Reg_ReadBoolean('FindCase', True);
  pref_findwhole := Reg_ReadBoolean('FindWhole', False);
  pref_showfind := Reg_ReadBoolean('ShowFind', True);

  pref_imageeditorinternal := Reg_ReadBoolean('ImageEditorInternal', True);
  pref_imageeditor := Reg_ReadString('ImageEditor', '');
  pref_waveeditor := Reg_ReadString('WaveEditor', '');
  pref_midieditor := Reg_ReadString('MidiEditor', '');
  pref_mp3editor := Reg_ReadString('Mp3Editor', '');
  pref_showdebugtrace := Reg_ReadBoolean('ShowDebugTrace', False);
  pref_roomminimap := Reg_ReadBoolean('RoomMinimap', True);

  if Reg_Check('Advanced') then
    pref_advanced := Reg_ReadBoolean('Advanced', True)
  else
    pref_advanced := MessageDlg(
      'Game Maker can run in simple mode or advanced mode. If you are an inexperienced user you better use simple mode.  The mode can be changed later in the File menu.' + #13#13 +
      'Do you want to enable Advanced mode?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes;

  pref_nowebsite := Reg_ReadBoolean('NoWebsite', False);
  pref_nonews := Reg_ReadBoolean('NoNews', False);
  pref_newsbrowser := Reg_ReadBoolean('NewsBrowser', False);
  pref_newsdate := Reg_ReadInteger('NewsDate', 0);
  pref_tutorial := Reg_ReadBoolean('Tutorial', True);
  pref_fonttext := Reg_ReadString('FontText', 'AaBbCcDd');
end;

procedure Preferences_Save;
var
  i: Integer;
begin
  mainkey := PREF_REG_KEY_81;
  Reg_WriteInteger('Id', pref_id);

  for i := 0 to 7 do
    Reg_WriteString('Recent' + IntToStr(i), pref_recentfiles[i]);

  Reg_WriteBoolean('ShowRecent', pref_showrecent);
  Reg_WriteBoolean('LoadLast', pref_loadlast);
  Reg_WriteBoolean('Backup', pref_backup);
  Reg_WriteInteger('MaxBackup', pref_maxbackup);
  Reg_WriteBoolean('ShowProgress', pref_showprogress);
  Reg_WriteBoolean('RemoveTemp', pref_removetemp);
  Reg_WriteBoolean('HideWait', pref_hidewait);
  Reg_WriteBoolean('Warning', pref_warning);
  Reg_WriteBoolean('ActionHints', pref_actionhints);
  Reg_WriteBoolean('RemoveOutside', pref_removeoutside);
  Reg_WriteBoolean('RememberRoomSettings', pref_rememberroomsettings);
  Reg_WriteBoolean('RoomGridOnOffDefault', pref_roomgriddefault);
  Reg_WriteBoolean('FillRoomWithBackground', pref_fillroomwithbackground);
  Reg_WriteInteger('RoomBackgroundFullColourDefault', Integer(pref_roombackgroundcolor));
  Reg_WriteBoolean('SpriteOrigin', pref_spriteorigin);
  Reg_WriteInteger('GameMakerTV', pref_gamemakertv);

  Reg_WriteString('SoundDir', pref_sounddir);
  Reg_WriteString('SpriteDir', pref_spritedir);
  Reg_WriteString('BackgroundDir', pref_backgrounddir);
  Reg_WriteString('GameDir', pref_gamedir);
  Reg_WriteString('ScriptDir', pref_scriptdir);
  Reg_WriteString('TileDir', pref_tiledir);
  Reg_WriteString('StripDir', pref_stripdir);

  Reg_WriteBoolean('FormMaximized', pref_formmaximized);
  Reg_WriteInteger('FormLeft', pref_formleft);
  Reg_WriteInteger('FormWidth', pref_formwidth);
  Reg_WriteInteger('FormTop', pref_formtop);
  Reg_WriteInteger('FormHeight', pref_formheight);

  Reg_WriteBoolean('ColorCode', pref_colorcode);
  Reg_WriteBoolean('ShowLineNumbers', pref_showlinenumbers);
  Reg_WriteBoolean('ShowMatching', pref_showmatching);
  Reg_WriteBoolean('Snippets', pref_snippets);
  Reg_WriteBoolean('CheckCode', pref_checkcode);

  for i := 0 to 11 do
    Reg_WriteInteger('CodeColor' + IntToStr(i), Integer(pref_codecolors[i]));

  Reg_WriteString('FontName', pref_fontname);
  Reg_WriteInteger('FontSize', pref_fontsize);
  Reg_WriteBoolean('GroupUndo', pref_groupundo);
  Reg_WriteBoolean('AutomaticIndent', pref_automaticindent);
  Reg_WriteBoolean('SmartTabs', pref_smarttabs);
  Reg_WriteBoolean('CursorLine', pref_cursorline);
  Reg_WriteInteger('MaxUndo', pref_undovalue);
  Reg_WriteInteger('IndentValue', pref_indentvalue);
  Reg_WriteBoolean('CodeEditorInternal', pref_codeeditorinternal);
  Reg_WriteBoolean('CodeEditorBOLD', pref_codeeditorbold);
  Reg_WriteString('CodeEditor', pref_codeeditor);
  Reg_WriteBoolean('AutoCompletion', pref_autocompletion);
  Reg_WriteInteger('ComplDelay', pref_compldelay);
  Reg_WriteInteger('DefaultObjectTab', pref_defaultobjecttab);
  Reg_WriteInteger('ComplWidth', pref_complwidth);
  Reg_WriteInteger('ComplHeight', pref_complheight);
  Reg_WriteInteger('ScriptWidth', pref_scriptwidth);
  Reg_WriteInteger('ScriptHeight', pref_scriptheight);
  Reg_WriteString('FontText', pref_fonttext);
  Reg_WriteBoolean('ArgumentHelp', pref_argumenthelp);

  for i := 0 to 16 do
    Reg_WriteString('FindStr' + IntToStr(i), pref_findstr[i]);
  for i := 0 to 16 do
    Reg_WriteString('ReplStr' + IntToStr(i), pref_replstr[i]);

  Reg_WriteBoolean('FindCase', pref_findcase);
  Reg_WriteBoolean('FindWhole', pref_findwhole);
  Reg_WriteBoolean('ShowFind', pref_showfind);

  Reg_WriteBoolean('ImageEditorInternal', pref_imageeditorinternal);
  Reg_WriteString('ImageEditor', pref_imageeditor);
  Reg_WriteString('WaveEditor', pref_waveeditor);
  Reg_WriteString('MidiEditor', pref_midieditor);
  Reg_WriteString('Mp3Editor', pref_mp3editor);

  Reg_WriteBoolean('ShowDebugTrace', pref_showdebugtrace);
  Reg_WriteBoolean('RoomMinimap', pref_roomminimap);
  Reg_WriteBoolean('Advanced', pref_advanced);
  Reg_WriteBoolean('NoWebsite', pref_nowebsite);
  Reg_WriteBoolean('NoNews', pref_nonews);
  Reg_WriteBoolean('NewsBrowser', pref_newsbrowser);
  Reg_WriteInteger('NewsDate', pref_newsdate);
  Reg_WriteBoolean('Tutorial', pref_tutorial);

  if pref_5pice_enabled then
  begin
    Reg_WriteString('5piceAssetCompilerLocation', pref_5pice_assetcompiler);
    Reg_WriteString('5piceCPPRunnerLocation', pref_5pice_cpprunner);
    Reg_WriteString('5piceWebBrowserLocation', pref_5pice_webbrowser);
    Reg_WriteString('5piceHTMLRunnerLocation', pref_5pice_htmlrunner);
    Reg_WriteInteger('5piceTarget', pref_5pice_target);
  end;
end;

procedure Preferences_AddRecentFile(fn: string);
var
  pos, i: Integer;
begin
  if fn = '' then
    Exit;
  pos := 7;
  for i := 0 to 7 do
    if pref_recentfiles[i] = fn then
      pos := i;
  for i := pos downto 1 do
    pref_recentfiles[i] := pref_recentfiles[i - 1];
  pref_recentfiles[0] := fn;
end;

procedure Preferences_DeleteRecentFile(ind: Integer);
var
  i: Integer;
begin
  if (ind < 0) or (ind > 7) then
    Exit;
  for i := ind to 6 do
    pref_recentfiles[i] := pref_recentfiles[i + 1];
  pref_recentfiles[7] := '';
end;

procedure Preferences_AddFindStr(str: string);
var
  pos, i: Integer;
begin
  if str = '' then
    Exit;
  pos := 16;
  for i := 0 to 16 do
    if pref_findstr[i] = str then
      pos := i;
  for i := pos downto 1 do
    pref_findstr[i] := pref_findstr[i - 1];
  pref_findstr[0] := str;
end;

procedure Preferences_AddReplStr(str: string);
var
  pos, i: Integer;
begin
  if str = '' then
    Exit;
  pos := 16;
  for i := 0 to 16 do
    if pref_replstr[i] = str then
      pos := i;
  for i := pos downto 1 do
    pref_replstr[i] := pref_replstr[i - 1];
  pref_replstr[0] := str;
end;

procedure Preferences_ShowForm;
var
  savedColors: array[0..11] of TColor;
  savedRoomBg: TColor;
  i: Integer;
begin
  with PreferencesForm do
  begin
    ShowRecentCheck.Checked := pref_showrecent;
    if Pro_Check then
    begin
      GameMakerTV.Enabled := False;
      GameMakerTV_text.Enabled := False;
    end
    else
    begin
      GameMakerTV.Enabled := True;
      GameMakerTV_text.Enabled := True;
    end;
    GameMakerTV.ItemIndex := pref_gamemakertv;
    LoadLastCheck.Checked := pref_loadlast;
    ShowProgressCheck.Checked := pref_showprogress;
    RemoveTempCheck.Checked := pref_removetemp;
    HideWaitCheck.Checked := pref_hidewait;
    BackupCheck.Checked := pref_backup;
    MaxBackupValue.Value := pref_maxbackup;

    for i := 0 to 11 do
      savedColors[i] := pref_codecolors[i];
    savedRoomBg := pref_roombackgroundcolor;

    SpriteOriginCheck.Checked := pref_spriteorigin;
    ActionHintsCheck.Checked := pref_actionhints;
    RemoveOutsideCheck.Checked := pref_removeoutside;
    RememberRoomSettingsCheck.Checked := pref_rememberroomsettings;
    RoomGridDefault.Checked := pref_roomgriddefault;
    FillRoomWithBackground.Checked := pref_fillroomwithbackground;

    ColorCodeCheck.Checked := pref_colorcode;
    ShowLineNumbersCheck.Checked := pref_showlinenumbers;
    ShowMatchingCheck.Checked := pref_showmatching;
    SnippetsCheck.Checked := pref_snippets;
    CheckCodeCheck.Checked := pref_checkcode;
    ShowFindCheck.Checked := pref_showfind;
    GroupUndoCheck.Checked := pref_groupundo;
    AutomaticIndentCheck.Checked := pref_automaticindent;
    SmartTabsCheck.Checked := pref_smarttabs;
    CursorLineCheck.Checked := pref_cursorline;
    UndoValue.Value := pref_undovalue;
    IndentValue.Value := pref_indentvalue;

    ColorList.ItemIndex := 0;
    ColorShape.Brush.Color := pref_codecolors[0];
    RoomBackgroundColourShape.Brush.Color := pref_roombackgroundcolor;

    WarningCheck.Checked := pref_warning;
    NoWebsiteCheck.Checked := pref_nowebsite;
    ShowNewsCheck.Checked := not pref_nonews;
    NewsBrowserCheck.Checked := pref_newsbrowser;
    ShowNewsCheck.Enabled := Pro_Check;
    NewsBrowserCheck.Enabled := Pro_Check;

    FontDialog1.Font.Name := pref_fontname;
    FontDialog1.Font.Size := pref_fontsize;

    RadioCode1.Checked := pref_codeeditorinternal;
    RadioCode2.Checked := not pref_codeeditorinternal;
    EnableBoldKeywords_Checkbox.Checked := pref_codeeditorbold;
    CodeEdit.Text := pref_codeeditor;
    AutoCompletionCheck.Checked := pref_autocompletion;
    DefaultObjectTab.Value := pref_defaultobjecttab;
    DelayValue.Value := pref_compldelay;
    ArgumentHelpCheck.Checked := pref_argumenthelp;

    RadioEditor1.Checked := pref_imageeditorinternal;
    RadioEditor2.Checked := not pref_imageeditorinternal;
    EditorEdit.Text := pref_imageeditor;
    WaveEditorEdit.Text := pref_waveeditor;
    MidiEditorEdit.Text := pref_midieditor;
    Mp3EditorEdit.Text := pref_mp3editor;

    DebugTraceCheckBox.Checked := pref_showdebugtrace;
    roomeditorminimap.Checked := pref_roomminimap;

    if ShowModal = mrOk then
    begin
      pref_showrecent := ShowRecentCheck.Checked;
      pref_gamemakertv := GameMakerTV.ItemIndex;
      pref_loadlast := LoadLastCheck.Checked;
      pref_hidewait := HideWaitCheck.Checked;
      pref_backup := BackupCheck.Checked;
      pref_showprogress := ShowProgressCheck.Checked;
      pref_removetemp := RemoveTempCheck.Checked;
      pref_maxbackup := MaxBackupValue.Value;

      pref_spriteorigin := SpriteOriginCheck.Checked;
      pref_actionhints := ActionHintsCheck.Checked;
      pref_removeoutside := RemoveOutsideCheck.Checked;
      pref_rememberroomsettings := RememberRoomSettingsCheck.Checked;
      pref_roomgriddefault := RoomGridDefault.Checked;
      pref_fillroomwithbackground := FillRoomWithBackground.Checked;

      pref_colorcode := ColorCodeCheck.Checked;
      pref_showlinenumbers := ShowLineNumbersCheck.Checked;
      pref_showmatching := ShowMatchingCheck.Checked;
      pref_snippets := SnippetsCheck.Checked;
      pref_checkcode := CheckCodeCheck.Checked;
      pref_showfind := ShowFindCheck.Checked;
      pref_groupundo := GroupUndoCheck.Checked;
      pref_automaticindent := AutomaticIndentCheck.Checked;
      pref_smarttabs := SmartTabsCheck.Checked;
      pref_cursorline := CursorLineCheck.Checked;
      pref_undovalue := UndoValue.Value;
      pref_indentvalue := IndentValue.Value;

      pref_warning := WarningCheck.Checked;
      pref_nowebsite := NoWebsiteCheck.Checked;
      pref_nonews := not ShowNewsCheck.Checked;
      pref_newsbrowser := NewsBrowserCheck.Checked;

      pref_fontname := FontDialog1.Font.Name;
      pref_fontsize := FontDialog1.Font.Size;

      pref_codeeditorinternal := RadioCode1.Checked;
      pref_codeeditorbold := EnableBoldKeywords_Checkbox.Checked;
      pref_codeeditor := CodeEdit.Text;
      pref_autocompletion := AutoCompletionCheck.Checked;
      pref_defaultobjecttab := DefaultObjectTab.Value;
      pref_compldelay := DelayValue.Value;
      pref_argumenthelp := ArgumentHelpCheck.Checked;
      pref_functionhelp := pref_argumenthelp;

      pref_imageeditorinternal := RadioEditor1.Checked;
      pref_imageeditor := EditorEdit.Text;
      pref_waveeditor := WaveEditorEdit.Text;
      pref_midieditor := MidiEditorEdit.Text;
      pref_mp3editor := Mp3EditorEdit.Text;

      pref_showdebugtrace := DebugTraceCheckBox.Checked;
      pref_roomminimap := roomeditorminimap.Checked;

      Preferences_Save;
    end
    else
    begin
      for i := 0 to 11 do
        pref_codecolors[i] := savedColors[i];
      pref_roombackgroundcolor := savedRoomBg;
    end;
  end;
end;

procedure TPreferencesForm.CodeButtonClick(Sender: TObject);
begin
  if EditorDialog.Execute then
  begin
    RadioCode2.Checked := True;
    CodeEdit.Text := EditorDialog.FileName;
  end;
end;

procedure TPreferencesForm.ColorListClick(Sender: TObject);
begin
  if (ColorList.ItemIndex >= 0) and (ColorList.ItemIndex <= 11) then
    ColorShape.Brush.Color := pref_codecolors[ColorList.ItemIndex];
end;

procedure TPreferencesForm.ColorShapeMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ChangeColorBtnClick(Sender);
end;

procedure TPreferencesForm.ChangeColorBtnClick(Sender: TObject);
begin
  if (ColorList.ItemIndex < 0) or (ColorList.ItemIndex > 11) then
    Exit;
  ColorDialog1.Color := pref_codecolors[ColorList.ItemIndex];
  if ColorDialog1.Execute then
  begin
    pref_codecolors[ColorList.ItemIndex] := ColorDialog1.Color;
    ColorShape.Brush.Color := pref_codecolors[ColorList.ItemIndex];
  end;
end;

procedure TPreferencesForm.ResetColorBtnClick(Sender: TObject);
begin
  Preferences_ResetCodeColors;
  ColorList.ItemIndex := 0;
  ColorShape.Brush.Color := pref_codecolors[0];
end;

procedure TPreferencesForm.ChangeRoomBackgroundColour(Sender: TObject);
begin
  ColorDialog1.Color := pref_roombackgroundcolor;
  if ColorDialog1.Execute then
  begin
    pref_roombackgroundcolor := ColorDialog1.Color;
    RoomBackgroundColourShape.Brush.Color := pref_roombackgroundcolor;
  end;
end;

procedure TPreferencesForm.RoomBackgroundColourShapeMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ChangeRoomBackgroundColour(Sender);
end;

procedure TPreferencesForm.FontButtonClick(Sender: TObject);
begin
  FontDialog1.Execute;
end;

procedure TPreferencesForm.EditorButtonClick(Sender: TObject);
begin
  if EditorDialog.Execute then
  begin
    RadioEditor2.Checked := True;
    EditorEdit.Text := EditorDialog.FileName;
  end;
end;

procedure TPreferencesForm.WaveEditorBtnClick(Sender: TObject);
begin
  if EditorDialog.Execute then
    WaveEditorEdit.Text := EditorDialog.FileName;
end;

procedure TPreferencesForm.MidiEditorBtnClick(Sender: TObject);
begin
  if EditorDialog.Execute then
    MidiEditorEdit.Text := EditorDialog.FileName;
end;

procedure TPreferencesForm.Mp3EditorBtnClick(Sender: TObject);
begin
  if EditorDialog.Execute then
    Mp3EditorEdit.Text := EditorDialog.FileName;
end;

procedure TPreferencesForm.FormCanResize(Sender: TObject; var NewWidth,
  NewHeight: Integer; var Resize: Boolean);
begin
  Resize := False;
end;

initialization
  try
    Preferences_Load;
    Reg_WriteBoolean('MakerRunning', True);
    Reg_WriteString('Directory', ExtractFilePath(Application.ExeName));
  except
  end;

finalization
  try
    Preferences_Save;
    Reg_WriteBoolean('MakerRunning', False);
  except
  end;
  if reg <> nil then
  begin
    reg.Free;
    reg := nil;
  end;

end.
