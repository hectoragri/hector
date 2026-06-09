{ 25/08/2015 17:56:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.144)  }
{ 16/06/2012 14:23:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/05/2012 23:39:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/02/2012 19:55:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/01/2012 00:06:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/01/2012 21:35:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/12/2011 19:37:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 17:06:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 04/01/2005 18:38:39 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 18:36:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/05/2003 15:52:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{   PROJET : HECTOR
    unité CtnReg.pas
    Mise à jour le 27/12/2002
    Copyright (c) 95,02 Hervé Escriou, I.T.B.  Ver 6.0   }

unit CtnReg;

interface

procedure Register;


implementation

uses
   Classes,
   Dialogs,
//   DSgnIntf,
   DesignIntf,
   DesignEditors,
   CtnSysTools,
   CtnMasterLink,
   CtnLocManager,
   HeCtn,HeCtnSession, HeCtnModelFibPlus,
   HeCtnXML,
   HeGenericCtnObject;

{.$R *.DCR}
{.$R CTNLIB.DCR}

type
  TCtnMasterFieldProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure Edit; override;
  end;

function TCtnMasterFieldProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog];
end;

procedure TCtnMasterFieldProperty.Edit;
var
  Ctn : TCustomctnObject;
  MasterLinkForm: TMasterLink;

begin
  MasterLinkForm := nil;
  if PropCount > 1 then
     begin
       MessageDlg ('Impossible de modifier cette propriété pour plusieurs composants',mtInformation,[mbOk],0);
       exit;
     end;
  try
    Ctn := GetComponent (0) as TCustomCtnObject;
    MasterLinkForm := TMasterLink.Create (nil);
    with MasterLinkForm do
    begin
      FCtnObject := Ctn;
      FMasterFields := GetStrValue;
//MessageDlg (FMasterFields,mtInformation,[mbOk],0);
      if ShowModal = 0 then
         SetStrValue(FMasterFields);
    end;
  finally
    MasterLinkForm.Free;
  end;
end;

type
  TCtnMastersourceProperty = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TCtnMastersourceProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnMastersourceProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  S : TPersistent;
  C : TComponent;

begin
  try
    S := GetComponent (0);
    for I := 0 to Designer.Root.ComponentCount - 1 do
    begin
      C := Designer.Root.Components [i];
      if C is TCustomCtnObject then
         if C <> S then
         Proc(C.Name);
    end;
  finally
  end;
end;

type
  TCtnListLinkProperty = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TCtnListLinkProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnListLinkProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  S : TCtnObjectlist;
  C : TComponent;

begin
  try
    S := GetComponent (0) as TCtnObjectList;
    for I := 0 to Designer.Root.ComponentCount - 1 do
    begin
      C := Designer.Root.Components [i];
      if C is TCustomCtnObject then
         if GetName = 'CtnMaster' then
            begin
              if C <> S.CtnDetail then
                 Proc(C.Name);
            end
          else
         if GetName = 'CtnDetail' then
            begin
              if C <> S.CtnMaster then
                 Proc(C.Name);
            end
    end;
  finally
  end;
end;

procedure Register;
begin
 {Objets Containers}
  RegisterComponents('HeObject',[TCtnLocmanager,TCtnObjectList,TMasterDBCtnFieldDesc,TDBCtnFieldDesc,TGenericCtnObject,tDesignCtnObject,tDesignCtnObjectList]);
  RegisterComponents('Accès aux données',[TCtnDataset,TCtnSession,TXMLSoapDataset,TCtnModelFibPlus]);
  RegisterPropertyEditor(TypeInfo(Ansistring),TCustomCtnObject,
                         'CtnMasterFields',TCtnMasterFieldProperty);

(*
  RegisterPropertyEditor(TypeInfo(TCustomCtnObject),TCustomCtnObject,
                         'CtnMasterSource',TCtnMasterSourceProperty);
  RegisterPropertyEditor(TypeInfo(TCustomCtnObject),TCustomCtnObject,
                         'CtnMaster',TCtnMasterSourceProperty);
  RegisterPropertyEditor(TypeInfo(TCustomCtnObject),TCtnObjectList,
                         'CtnMaster',TCtnListLinkProperty);
  RegisterPropertyEditor(TypeInfo(TCustomCtnObject),TCtnObjectList,
                         'CtnDetail',TCtnListLinkProperty);
*)
end;


end.
