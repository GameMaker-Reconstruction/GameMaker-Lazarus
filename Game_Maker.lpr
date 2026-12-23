program Game_Maker;

{$mode delphi}{$H+}

uses
  {$IFDEF UNIX}{$IFDEF UseCThreads}
  cthreads,
  {$ENDIF}{$ENDIF}
  Interfaces, // this includes the LCL widgetset
  Forms, SysUtils, Classes,
  Printer4Lazarus,
  RichMemo,
  GifReader,
  ZlibEx,
  MOcomponents,
  ThdTimer,
  GM81_Compat,
  Support_Stream,
  Support_Various,
  Support_Menu,
  Support_File,
  Support_ButtonDialog,
  Support_ValuesDialog,
  Support_Progress,
  Support_Cursors,
  Support_Icon,
  Support_PictureDialog,
  BM32_Color,
  BM32_Bitmap,
  BM32_PNG,
  BM32_Misc,
  BM32_Draw,
  BM32_Effect,
  Code_Variable,
  Code_Constant,
  Code_Function,
  Code_Phase1,
  Code_Phase2,
  Code_Phase3,
  Code_Check,
  CodeEditor_Color,
  CodeEditor_Snippets,
  CodeEditor_Completion,
  CodeEditor_Control,
  Library_Actions,
  Library_Library,
  Library_Main,
  Action_Class,
  Action_Main,
  Action_Code,
  Action_Form,
  Event_Class,
  Event_Name,
  Event_Form,
  Trigger_Class,
  Trigger_Main,
  Trigger_Form,
  Constant_Main,
  Constant_Form,
  DataNew_Class,
  DataNew_Form,
  DataNew_Main,
  DataNew_MainForm,
  DataOld_Main,
  Extension_Class,
  Extension_Install,
  Extension_Form,
  Extension_Main,
  Editor_GridForm,
  Editor_TransparencyForm,
  Editor_ResizeForm,
  Editor_ChangeForm,
  ImageEditor_Draw,
  ImageEditor_Select,
  ImageEditor_Form,
  Sprite_Mask,
  Sprite_Class,
  Sprite_MaskForm,
  SpriteEditor_Class,
  SpriteEditor_Create,
  SpriteEditor_Placement,
  SpriteEditor_Strip,
  SpriteEditor_Form,
  Sprite_Form,
  Sprite_Main,
  Background_Class,
  Background_Form,
  Background_Main,
  Sound_DirectX,
  Sound_Class,
  Sound_Form,
  Sound_Main,
  Font_Class,
  Font_Form,
  Font_Main,
  Path_Class,
  Path_Form,
  Path_Main,
  Script_Class,
  Script_Form,
  Script_Information,
  Script_Main,
  TimeLine_Class,
  TimeLine_Information,
  TimeLine_Form,
  TimeLine_Main,
  Object_Class,
  Object_Form,
  Object_Information,
  Object_Main,
  Room_Class,
  Room_Form,
  Room_Main,
  Help_Main,
  Help_Options,
  Help_Form,
  Option_Main,
  Option_Form,
  Resource_Icon,
  Resource_Tree,
  Resource_Main,
  Maker_Images,
  Maker_License,
  Maker_Registration,
  Maker_RegisterForm,
  Maker_Lite_Nag,
  Maker_Beta,
  Maker_News,
  Maker_Compile,
  Maker_Preferences,
  Maker_About,
  Maker_Export,
  Maker_Import,
  Maker_StandAlone,
  Maker_Form,
  lcheck;

type
  ExceptionHandler = class(TObject)
  public
    procedure YYExceptionHandler(Sender: TObject; E: Exception);
  end;

var
  ExcHandler: ExceptionHandler;

procedure ExceptionHandler.YYExceptionHandler(Sender: TObject; E: Exception);
begin
  Application.ShowException(E);
end;

{$R *.res}

begin
  ExcHandler := ExceptionHandler.Create;
  try
    Application.OnException := ExcHandler.YYExceptionHandler;
    Application.Title := 'Game Maker';
    Application.Initialize;

    Application.CreateForm(TMainForm, MainForm);
    Application.CreateForm(TImagesForm, ImagesForm);
    Application.CreateForm(TAboutDialog, AboutDialog);
    Application.CreateForm(THelpForm, HelpForm);
    Application.CreateForm(TActionForm, ActionForm);
    Application.CreateForm(TResourceIconForm, ResourceIconForm);
    Application.CreateForm(TCodeForm, CodeForm);
    Application.CreateForm(TOptionForm, OptionForm);
    Application.CreateForm(TPreferencesForm, PreferencesForm);
    Application.CreateForm(TChangeForm, ChangeForm);
    Application.CreateForm(TResizeDialog, ResizeDialog);
    Application.CreateForm(TValuesDialog, ValuesDialog);
    Application.CreateForm(TStripForm, StripForm);
    Application.CreateForm(TEventForm, EventForm);
    Application.CreateForm(TProgressForm, ProgressForm);
    Application.CreateForm(TBetaForm, BetaForm);
    Application.CreateForm(TButtonDialogForm, ButtonDialogForm);
    Application.CreateForm(TStandAloneForm, StandAloneForm);
    Application.CreateForm(THelpOptionsForm, HelpOptionsForm);
    Application.CreateForm(TDataFileForm, DataFileForm);
    Application.CreateForm(TExtensionForm, ExtensionForm);
    Application.CreateForm(TExtInstallForm, ExtInstallForm);
    Application.CreateForm(TSpriteEditorForm, SpriteEditorForm);
    Application.CreateForm(TPlacementForm, PlacementForm);
    Application.CreateForm(TImageEditorForm, ImageEditorForm);
    Application.CreateForm(TTranspForm, TranspForm);
    Application.CreateForm(TGridForm, GridForm);
    Application.CreateForm(TImportForm, ImportForm);
    Application.CreateForm(TExportForm, ExportForm);
    Application.CreateForm(TMaskForm, MaskForm);
    Application.CreateForm(TRegisterForm, RegisterForm);
    Application.CreateForm(Tscan, scan);
    Application.CreateForm(TMakerLiteNag, MakerLiteNag);
    Application.CreateForm(TCompileForm, CompileForm);

    Application.Run;
  finally
    ExcHandler.Free;
  end;
end.
