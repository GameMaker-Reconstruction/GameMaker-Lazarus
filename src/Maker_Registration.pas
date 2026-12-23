unit Maker_Registration;

{$mode delphi}{$H+}

interface

uses
  Classes, SysUtils;

var
  proversion: Boolean = True;
  prochecked: Boolean = True;

function Pro_Check_Direct: Boolean;
function Pro_Check: Boolean;
function Pro_Check_Force: Boolean;
procedure Pro_Upgrade;

implementation

uses
  Dialogs, Maker_License, Maker_RegisterForm;

function Pro_Check_Direct: Boolean;
begin
  try
    Result := License_Check;
  except
    Result := False;
  end;
end;

function Pro_Check: Boolean;
begin
  if not prochecked then
    Result := Pro_Check_Force
  else
    Result := proversion;
end;

function Pro_Check_Force: Boolean;
begin
  proversion := Pro_Check_Direct;
  prochecked := True;
  Result := proversion;
end;

procedure Pro_Upgrade;
var
  Frm: TRegisterForm;
begin
  if not Pro_Check_Direct then
  begin
    Frm := TRegisterForm.Create(nil);
    try
      Frm.ShowModal;
    finally
      Frm.Free;
    end;
    if Pro_Check_Direct then
    begin
      proversion := True;
      prochecked := True;
      ShowMessage('Your copy of Game Maker is now upgraded to the Standard Edition.');
    end;
  end;
end;

end.
