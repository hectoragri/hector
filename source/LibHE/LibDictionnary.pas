 unit LibDictionnary;

interface

uses
  System.SysUtils ,Dictios;

function Dictionnaires : TListeRessource;

implementation

uses
  CtnConsts,Datamodule,HeCtn,HeCtnSession,UObject;

var
  ASession : TCtnSession;

function Dictionnaires : TListeRessource;
begin
  GlobalMrew.BeginWrite;
  try
    Result := Dictios.Dictionnaires;
  finally
    GlobalMrew.EndWrite;
  end;
end;

Initialization
  try
     ASession := TCtnSession.Create(nil);
     DM := TDM.Create (nil);
     DM.CreateDictionnary (stAliasHector_base,false,ASession);
  except
  end;
Finalization
  try
    FreeAndNil(DM);
    FreeAndNil(ASession);
  except
  end;
end.
