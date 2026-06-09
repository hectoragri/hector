{ 05/02/2016 23:22:36 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/01/2016 22:59:36 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.43)  }
{ 18/01/2015 18:35:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.26)  }
{ 21/04/2014 17:03:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 01/04/2014 11:39:09 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 15/10/2013 23:42:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.150.15.204)  }
{ 08/07/2012 22:55:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/06/2012 22:58:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/05/2012 22:19:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:03:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2010 20:43:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:44:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/03/2010 21:48:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 16/08/2007 18:31:19 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 09/03/2007 18:53:09 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 04/10/2006 18:13:28 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 21/02/2005 12:45:59 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 16/02/2005 14:46:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/02/2005 15:05:54 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 05/01/2005 10:15:12 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{$include Directives.pas}
unit UMADLookup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  data.Db,
  FIBDataSet, pFIBDataset, MemoryDataset, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TMADLookup = class(TDataModule)
    LOTSEMLkp_: TMemoryDataset;
    BIBLkp_: TMemoryDataset;
    TOBLkp_: TMemoryDataset;
    EXPLkp_: TMemoryDataset;
    ADRLkp_: TMemoryDataset;
    TOCLkp_: TMemoryDataset;
    LOTNIVLkp_: TMemoryDataset;
    DIDLkp_: TMemoryDataset;
    BIBLkp: TpFIBDataSet;
    TOBLkp: TpFIBDataSet;
    TOCLkp: TpFIBDataSet;
    EXPLkp: TpFIBDataSet;
    ADRLkp: TpFIBDataSet;
    ADRLkpIDADRESSE: TIntegerField;
    ADRLkpDENOMINATION: TFIBStringField;
    ADRLkpNOM: TFIBStringField;
    ADRLkpPRENOM: TFIBStringField;
    ADRLkpCOMMUNE: TFIBStringField;
    ADRLkpCODEPOSTAL: TFIBStringField;
    ADRLkpLibelleAffichage: TStringField;
    ADRLkpCPCommune: TStringField;
    BIBExist: TpFIBDataSet;
    TOCExist: TpFIBDataSet;
    PARExist: TpFIBDataSet;
    LOCExist: TpFIBDataSet;
    EXPExist: TpFIBDataSet;
    LOTNIVLkp: TpFIBDataSet;
    LOTSEMLkp: TpFIBDataSet;
    TOCLkpAll: TpFIBDataSet;
    DIDLkp: TpFIBDataSet;
    TOCLkpRegroupement: TpFIBDataSet;
    REGLkp: TpFIBDataSet;
    CommunesLkp: TpFIBDataSet;
    PARLkp: TpFIBDataSet;
    IPRLkp: TpFIBDataSet;
    UTILkp: TpFIBDataSet;
    ENRExist: TpFIBDataSet;
    DETExist: TpFIBDataSet;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
		procedure ADRLkpCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
    procedure InternalRefresh (ADataset : TDataset);
		function PrepareSQLFilterByAuthor (const AliasTable : string): string;

	public
    { Déclarations publiques }
    function GetBIBExistforIdentobj (Value : string) : boolean;
    function GetBIBExistforIdentobjEX (Value : string) : boolean;
    function GetBIBExistforIdentobjToc (Value : string) : boolean;
    function GetTOCExistforCodeProtocole (Value : string) : boolean;
    function GetTOCPublieforCodeProtocole(Value: string): Integer;//ajt JRO 16.02.2012
    function GetEXPExistforIdAdresse (Value : longint) : boolean;
    function GetBIBExistforIdentObjParc (Value : string) : boolean;
    function GetPARExistforIdentobjex (Value : string) : boolean;
    function GetPARExist (Value : string) : boolean;
    function GetLOCExistforIdentobj (Value : string) : boolean;
    function GetSTMExistforIdStation (value : longint) : boolean;
    function GetENRExistforNom(value:String):boolean;
    function getCodeRegionFromAdresse(idAdr: Integer):string;
    function getCommited(Table,where:String):Boolean; //vérif existence réelle ds la base. where : clé unique
    function getLotFromNomLot (codeObjet, NumeroLot : string) : integer;
    function GetDETExist(Value: string): boolean;
    //    function getGPSFromCommune(nomCommune:string;Var lati,longi:Double;CodeInsee:Integer):String;
    procedure Refresh (ADataset : string); overload;
    procedure Prepare;
  end;

var
  MADLookup: TMADLookup;

implementation

{$R *.DFM}
uses
  Constantes,CtnConsts,HeCtn,CtnDBTools,
  ApproxStrUtils,CtnHecTob50Lib,
  uMadLoginHector,
  uMadLogin;

procedure TMadLookup.Refresh (ADataset : string);
begin
  if CompareText(ADataset,'toc')=0 then
     begin
       InternalRefresh (TOCLkp);
       InternalRefresh (TOCLkpAll);
       InternalRefresh (TOCLkpRegroupement);
     end
   else
  if CompareText(ADataset,'tob')=0 then
     begin
       InternalRefresh (TOBLkp);
     end
   else
  if CompareText(ADataset,'bib')=0 then
     begin
       InternalRefresh (BIBLkp);
     end
   else
  if CompareText(ADataset,'lot')=0 then
     begin
       InternalRefresh (LOTNIVLkp);
       InternalRefresh (LOTSEMLkp);
     end
   else
  if CompareText(ADataset,'adr')=0 then
     begin
       InternalRefresh (ADRLkp);
     end
   else
  if CompareText(ADataset,'exp')=0 then
     begin
       InternalRefresh (EXPLkp);
     end
   else
  if CompareText(ADataset,'reg')=0 then
     begin
       InternalRefresh (REGLkp);
     end
   else//Ajt 01.03.2012 à vérifier
   if CompareText(ADataset,'filtre')=0 then
     begin
       InternalRefresh (UTILkp);
     end
end;

procedure TMadLookup.InternalRefresh (ADataset : TDataset);
begin
  try
    if ADataset.Active then
       begin
         ADataset.Close;
         ADataset.Open;
       end;
  except
  end;
end;

procedure TMADLookup.DataModuleCreate(Sender: TObject);
var
  i : integer;
  s,s2 : string;

begin
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxTOB',TOBLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxExper',EXPLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupExperimentateur',EXPLkp);
  RegisterCtnPropertyLookupDataset('TDBLookUpComboBoxProtocole',TOCLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxIdAdresse',ADRLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupIdAdresse',ADRLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxLOTNIV',LOTNIVLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxLOTSEM',LOTSEMLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxSousDictionnaire',DIDLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupIdobjsource',DIDLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommune',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneAdresse',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneParcelle',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneStation',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneEssai',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneDepartement',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupStation',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupCommuneGeo',CommunesLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupParcelle',PARLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupEssai',BIBLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupProtocole',TOCLkpAll);
  RegisterCtnPropertyLookupDataset('TDBLookupImplantation',IPRLkp);
 // RegisterCtnPropertyLookupDataset('TDBLookupFiltre',IPRLkp); //a voir
  RegisterCtnPropertyLookupDataset('TDBLookupIdParcelle',PARLkp);
  RegisterCtnPropertyLookupDataset('TDBLookupComboBoxIdParcelle',PARLkp);
end;

procedure TMADLookup.Prepare;
var
  i : integer;
  s,s2 : string;
	MembersOfGroup : TStringList;

begin
	for i := 0 to ComponentCount-1 do
  begin
    if (Components [i] is TpFIBDataset) then
       begin
             CreateQuery (self,TpFIBDataset(Components [i]),stAliasHector_Base,nil);
             with (Components [i] as TpFIBDataset) do
             Unidirectional := false;
       end;
  end;

	s := PrepareSQLFilterByAuthor('exp');
	EXPLkp.SelectSQL.Text := ''
		+ ' SELECT exp.IdentObj,'
			+ ' exp.Experimentateur'
		+ ' FROM hecexp50 exp ';
	if s <> '' then
		EXPLkp.SelectSQL.Text := EXPLkp.SelectSQL.Text
		+ ' WHERE ( ' + s + ' )';
	EXPLkp.SelectSQL.Text := EXPLkp.SelectSQL.Text
		+' ORDER BY exp.Experimentateur';

	s := PrepareSQLFilterByAuthor('adr');
	ADRLkp.selectsql.text := ''
		+ ' SELECT distinct adr.IdAdresse,'
			+ ' adr.Denomination,'
			+ ' adr.Nom,'
			+ ' adr.Prenom,'
			+ ' adr.Commune,'
			+ ' adr.Codepostal'
		+ ' FROM hecadr50 adr ';
	if s <> '' then
		ADRLkp.selectsql.text := ADRLkp.selectsql.text
		+ ' WHERE ( '	+ s + ' )';
	ADRLkp.selectsql.text := ADRLkp.selectsql.text
		+ ' ORDER BY adr.Denomination,adr.Nom,adr.Prenom';

	COMMUNESLkp.SelectSQL.Text := ''
		+ ' SELECT com.*'
		+ ' FROM communes com'
		+ ' WHERE codepostal=''00000'''
		+ ' ORDER BY com.codepostal,com.nom';

	PARLkp.SelectSQL.Text := ''
		+ ' SELECT par.*'
		+ ' FROM hecpar50 par'
		+ ' WHERE par.identobjex=:identobjex'
		+ ' ORDER BY par.annee desc,par.nom';

	IPRLkp.SelectSQL.Text := ''
		+ ' SELECT ipr.*'
		+ ' FROM hecipr50 ipr'
		+ ' WHERE ipr.identobjtoc=:identobjtoc'
		+ ' and (coderegion=''' + MADLogin.CodeRegion + '''';
	for I := 0 to length(MADLogin.DroitRegion)-1 do
	 begin
		 IPRLkp.SelectSQL.Text := IPRLkp.SelectSQL.Text
		 + ' or coderegion='''
		 +  Copy(MADLogin.DroitRegion,i,1)
		 + '''';
	 end;
	IPRLkp.SelectSQL.Text := IPRLkp.SelectSQL.Text + ') order by coderegion';

	s := PrepareSQLFilterByAuthor('bib');
	BIBLkp.SelectSQL.Text := ''
		+ ' SELECT bib.* '
		+ ' FROM hecbib50 bib ';
	if s <> '' Then
		BIBLkp.SelectSQL.Text := BIBLkp.SelectSQL.Text
		 + ' WHERE ( ' + s + ' )';
	BIBLkp.SelectSQL.Text := BIBLkp.SelectSQL.Text
		+ ' ORDER BY cleannee, identobj';

	s := PrepareSQLFilterByAuthor('toc');
	TOCLkpAll.SelectSQL.Text := ''
		+ ' SELECT toc.identobj,'
			+	' toc.IdRecord,'
			+	' toc.CodeProtocole,'
			+	' toc.Annee,'
			+	' toc.TypeExperimentation,'
			+	' toc.TypeEssai'
		+ ' FROM hectoc50 toc '
		+ ' WHERE toc.valide=''T'' ';
	if s <> '' Then
		TOCLkpAll.SelectSQL.Text := TOCLkpAll.SelectSQL.Text
		 + ' And ( ' + s + ' )';
	TOCLkpAll.SelectSQL.Text := TOCLkpAll.SelectSQL.Text
		+ ' ORDER BY toc.Annee desc,toc.CodeProtocole';

	TOCLkp.SelectSQL.Text := ''
		+ ' SELECT toc.identobj,'
			+ ' toc.IdRecord,'
			+ ' toc.CodeProtocole,'
			+ ' toc.Annee,'
			+ ' toc.TypeExperimentation,'
			+ ' toc.TypeEssai,'
			+ '	toc.cleannee '
		+ ' FROM hectoc50 toc '
		+ ' WHERE toc.valide=''T'''
			+ ' and (toc.cleannee>=:cleanneedebut '
			+ ' and toc.cleannee<=:cleanneefin) ';
	if s<>'' Then
		TOCLkp.SelectSQL.Text := TOCLkp.SelectSQL.Text
		+ ' And ( ' + s +' )';
	TOCLkp.SelectSQL.Text := TOCLkp.SelectSQL.Text
		+ ' ORDER BY toc.Annee desc,toc.CodeProtocole ';


  CreateQuery (self,BIBExist,stAliasHector_Base,nil);
  BIBExist.Transaction.Active := true;
  BIBExist.Unidirectional := false;

  CreateQuery (self,TOCExist,stAliasHector_Base,nil);
  TOCExist.Transaction.Active := true;
  TOCExist.Unidirectional := false;

  CreateQuery (self,EXPExist,stAliasHector_Base,nil);
  EXPExist.Transaction.Active := true;
  EXPExist.Unidirectional := false;

  CreateQuery (self,PARExist,stAliasHector_Base,nil);
  PARExist.Transaction.Active := true;
  PARExist.Unidirectional := false;

  CreateQuery (self,DETExist,stAliasHector_Base,nil);
  DETExist.Transaction.Active := true;
  DETExist.Unidirectional := false;

  CreateQuery (self,ENRExist,stAliasHector_Base,nil);
  ENRExist.Transaction.Active := true;
  ENRExist.Unidirectional := false;

  CreateQuery (self,LOCExist,stAliasHector_Base,nil);
  LOCExist.Transaction.Active := true;
  LOCExist.Unidirectional := false;

  CreateQuery (self,LOTNIVLkp,stAliasHector_Base,nil);
  LOTNIVLkp.Transaction.Active := true;
  LOTNIVLkp.Unidirectional := false;

  CreateQuery (self,LOTSEMLkp,stAliasHector_Base,nil);
  LOTSEMLkp.Transaction.Active := true;
  LOTSEMLkp.Unidirectional := false;

  CreateQuery (self,TOCLkpRegroupement,stAliasHector_Base,nil);
  TOCLkpRegroupement.Transaction.Active := true;
  TOCLkpRegroupement.Unidirectional := false;

  CreateQuery (self,REGLkp,stAliasHector_Base,nil);
  REGLkp.Transaction.Active := true;
  REGLkp.Unidirectional := false;

  CreateQuery (self,PARLkp,stAliasHector_Base,nil);
  PARLkp.Transaction.Active := true;
  PARLkp.Unidirectional := false;
end;


function TMADLookup.PrepareSQLFilterByAuthor (const AliasTable : string): string;
var
	i : integer;
	s : string;
	MembersOfGroup : TStringList;

begin
	s := '';
	try    {* Restrictions concernant les utilisateurs *}
		 begin
			 S := AliasTable+ '.idtypeacces = ' + IntToStr(IdTypeAccesToutlemonde)
			 +   ' or '
			 +   '(' + AliasTable + '.idtypeacces = ' + IntToStr(IdTypeAccesAuteur)
				+   ' and ' + AliasTable + '.idauteur = ' + IntToStr(MADLogin.IdUtilisateur)
			 +   ')'
			 +   ' or '
			 +   '(' + AliasTable + '.idtypeacces = ' + IntToStr(IdTypeAccesGroupe)
				+   ' and (';

			if (AliasTable='toc') and (MADLogin.isITB) Then //Spécificité : TOC les régions-ITB peuvent voir un peu plus que leur propre groupe
				begin
          if MADLogin is TMadLoginHector then
             MembersOfGroup := (MADLogin as TMadLoginHector).ListUsersToc
            else
      			 MembersOfGroup := MADLogin.ListUsersGroup;
        end
			else
				MembersOfGroup := MADLogin.ListUsersGroup;

				S := S + AliasTable + '.idauteur=' + IntToStr(MADLogin.IdUtilisateur);       //L'utilisateur est a minima membre de son propre groupe
				if MembersOfGroup<>nil then
					for I := 0 to MembersOfGroup.Count-1 do
					 begin
						 S := S + ' or ';
						 S := S + AliasTable + '.idauteur=' + MembersOfGroup.Strings[i]
					 end;
			 S := S
				+   ')'
			 +   ')';
		 end;
	finally
		 MembersOfGroup.Free;
	end;
	Result := s;
end;


procedure TMADLookup.DataModuleDestroy(Sender: TObject);
begin
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxTOB',TOBLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxExper',EXPLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupExperimentateur',EXPLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookUpComboBoxProtocole',TOCLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxIdAdresse',ADRLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupIdAdresse',ADRLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxLOTNIV',LOTNIVLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxLOTSEM',LOTSEMLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxSousDictionnaire',DIDLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupIdObjSource',DIDLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommune',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneAdresse',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneParcelle',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneStation',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneEssai',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupStation',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneDepartement',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupCommuneGeo',CommunesLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupParcelle',PARLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupEssai',BIBLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupProtocole',TOCLkpAll);
  UnRegisterCtnPropertyLookupDataset('TDBLookupImplantation',IPRLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupIdParcelle',PARLkp);
  UnRegisterCtnPropertyLookupDataset('TDBLookupComboBoxIdParcelle',PARLkp);
end;

function TMADLookup.getLotFromNomLot (codeObjet, NumeroLot : string) : integer;
var
  aux,other:string;
  i,j:integer;
  Temp:TpFIBDataset;
begin
  Result := 0;
  //requete dans la table lot/sem et recherche de proximité
    //---- Remplissage de liste ----
    j:=5;
    Temp:=TpFIBDataset.Create(self);
    try
      CreateQuery(self,Temp,stAliasHector_Base,nil);
      Temp.UniDirectional:=false;
      Temp.selectSQL.add('SELECT LIBELLE,IDDICTIONNAIRE FROM HECDIC50');
      Temp.Open;
      while not temp.Eof do
      begin
        other:=temp.fieldByName('numerolot').Asstring;
        i:=ApproxDistance(UpperCase(NumeroLot),UpperCase(Other)); //Donne un chiffre
        //i:=ApproxResemblesText(UpperCase(NumeroLot),UpperCase(Other));
        if (i<=j) then
           begin
             j:=i;
             Result := i;
           end;
        Temp.next;
      end;
    finally
      Temp.Free;
    end;
end;

function TMADLookup.GetBIBExistForIdentobj (Value : string) : boolean;
begin
  with BIBExist do
  begin
    Close;
    SelectSQL.Clear;
    SelectSQL.Add ('select IdentObj from hecbib50 where identobj=:identobj');
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('IdentObj',0);
{$endif}
      ByName ['IdentObj'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close
  end;
end;

function TMADLookup.GetSTMExistforIdStation (value : longint) : boolean;
begin
  Result := ExistRecords (false,stAliasHector_base,'HECTEO50','idstation=:idstation',[ftinteger],[value]) > 0;
end;

function TMADLookup.GetBIBExistForIdentobjEX (Value : string) : boolean;
begin
  with BIBExist do
  begin
    Close;
    SelectSQL.Clear;
    SelectSQL.Add ('select IdentObj from hecbib50 where identobjex=:identobjex');
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('IdentObjex',0);
{$endif}
      ByName ['IdentObjex'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;

function TMADLookup.GetBIBExistForIdentobjTOC (Value : string) : boolean;
begin
  with BIBExist do
  begin
    Close;
    SelectSQL.Clear;
    SelectSQL.Add ('select IdentObj from hecbib50 where identobjtoc=:identobjtoc');
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('IdentObjtoc',0);
{$endif}
      ByName ['IdentObjtoc'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;

function TMADlookup.GetTOCExistforCodeProtocole (Value : string) : boolean;
begin
  with TOCExist do
  begin
    Close;
    SelectSQL.Clear;
    SelectSQL.Add ('select IdentObj from hectoc50 where CodeProtocole=:CodeProtocole');
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('CodeProtocole',0);
{$endif}
      ByName ['CodeProtocole'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;


//Ajt. 2012.02.16
function TMADlookup.GetTOCPublieforCodeProtocole (Value : string) : integer; //O:existe pas;1:Pas publié;2:ok
begin
  with TOCExist do
  begin
    Close;
    SelectSQL.Clear; //Modif #639 JRO 23.02.2012
    SelectSQL.Add ('select IdentObj,VALIDE from hectoc50 where CodeProtocole=:CodeProtocole');
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('CodeProtocole',0);
{$endif}
      ByName ['CodeProtocole'].AsString := Value;
    end;
    Open;
    result:=0;//pour essai sans protocole?
    if (RecordCount > 0) then
    begin
      result:=1;
      if (fieldByName('Valide').AsString='T') then result:=2;
    end;
    Close;
  end;
end;



function TMADlookup.GetEXPExistforIdAdresse (Value : longint) : boolean;
begin
  with EXPExist do
  begin
    Close;
    selectSQL.Clear;
    selectSQl.Text := 'select identobj from hecexp50 where idadresse=:idadresse or idpaiement=:idpaiement';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('IdAdresse',0);
      AddName ('Idpaiement',1);
{$endif}
      ByName ['IdAdresse'].AsInteger := Value;
      ByName ['Idpaiement'].AsInteger := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;



function TMADLookup.GetBIBExistforIdentObjParc(Value: string): boolean;
begin
  with BIBExist do
  begin
    Close;
    selectSQL.Clear;
    selectSQl.Text := 'select identobj from hecbib50 where IdentobjParc=:identobjParc';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('IdentobjParc',0);
{$endif}
      ByName ['IdentobjParc'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;

function TMADLookup.GetENRExistforNom(value: String): boolean;
begin
   with ENRExist do
  begin
    Close;
    selectSQL.Clear;
    selectSQl.Text := 'select nom from hecenr50 where nom=:nom';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('nom',0);
{$endif}
      ByName ['nom'].AsString := Value;
    end;
    Open;
    Result := RecordCount > 0;
    Close;
  end;
end;


function TMADLookup.GetPARExist(Value: string): boolean;
begin
  with PARExist do
  begin
    Close;
    parexist.Selectsql.text := 'select first 1 identobjpar from hecpar50 where identobjpar=:identobjpar';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('Identobjpar',0);
{$endif}
      ByName ['Identobjpar'].AsString := Value;
    end;
    Open;
    Result := RecordCount <> 0;
    Close;
  end;
end;

function TMADLookup.GetDETExist(Value: string): boolean;
begin
  with DETExist do
  begin
    Close;
    DetExist.Selectsql.text := 'select first 1 departement from dept_betterave where departement=:departement';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('Departement',0);
{$endif}
      ByName ['Departement'].AsString := Value;
    end;
    Open;
    Result := RecordCount <> 0;
    Close;
  end;
end;

function TMADlookup.GetPARExistforIdentobjex (Value : string) : boolean;
begin
  with PARExist do
  begin
    Close;
    parexist.Selectsql.text := 'select first 1 identobjpar from hecpar50 where identobjex=:identobjex';
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('Identobjex',0);
{$endif}
      ByName ['Identobjex'].AsString := Value;
    end;
    Open;
    Result := RecordCount <> 0;
    Close;
  end;
end;

function TMADlookup.GetLOCExistforIdentobj (Value : string) : boolean;
begin
  with LOCExist do
  begin
    Close;
    with Params do
    begin
{$ifdef UseFIB}
      AddName ('Identobj',0);
{$endif}
      ByName ['Identobj'].AsString := Value;
    end;
    Open;
    Result := RecordCount <> 0;
    Close;
  end;
end;



procedure TMADLookup.ADRLkpCalcFields(DataSet: TDataSet);
var
  St : string;
begin
  With Dataset do
  Begin
  St := FieldByName ('Denomination').AsString+' '+
        FieldByName ('Nom').AsString+' '+
        FieldByName ('Prenom').AsString;
  FieldByname('LibelleAffichage').asString := Trim (st);
  St := FieldByName ('Codepostal').AsString+' '+
        FieldByName ('Commune').AsString;

  FieldByname('CPCommune').asString := Trim(st);
  End;
end;

//29.08.2013
(*
function TMADLookup.getGPSFromCommune(nomCommune:string;Var lati,longi:Double;CodeInsee:Integer):String;
var
  verificateur,cm : TpFibDataSet;
  commune:string;
begin
  result:='';
  cm:=nil;
  verificateur:=nil;
  if (nomCommune='') then exit;
  try
     verificateur := TpFibDataSet.create(nil);
     CreateQuery (self,verificateur,stAliasHector_Local,nil);
     verificateur.UniDirectional := false;
     verificateur.SelectSQL.Text:='SELECT Latitude,Longitude,CodeInsee From COMMUNES Where UPPER(nom) = '''+UpperCase(nomCommune+'''');
     verificateur.Open;
  if  verificateur.IsEmpty then exit;

  lati:=verificateur.Fields[0].AsFloat;
  longi:=verificateur.Fields[1].AsFloat;
  CodeInsee:=verificateur.Fields[1].AsInteger;

  result:=FloatTostr(lati)+'|'+FloatTostr(longi);


  finally
     verificateur.Close;
     verificateur.Free;
     if assigned(cm) then
     begin
        cm.Close;
        cm.Free;
     end;
  end;
end;
*)

//--- 23.08.2012 ---
function TMadLookUp.getCodeRegionFromAdresse(idAdr:Integer):string;
var
  verificateur,cm : TpFibDataSet;
  commune:string;
begin
  result:='';
  cm:=nil;
  verificateur:=nil;
  if (idAdr=0) then exit;
  try
     verificateur := TpFibDataSet.create(nil);
     CreateQuery (self,verificateur,stAliasHector_Local,nil);
     verificateur.UniDirectional := false;
     verificateur.SelectSQL.Text:='SELECT CodeRegion,codeInsee,codepostal From HECADR50 Where idAdresse='+intTostr(idAdr);
     verificateur.Open;
  if  verificateur.IsEmpty then exit;
  result:=verificateur.Fields[0].AsString;
  if result='' then
  begin
     cm := TpFibDataSet.create(nil);
     CreateQuery (self,cm,stAliasHector_Local,nil);
     cm.UniDirectional := false;
     if (verificateur.fields[1].asString<>'') then //il existe code insee
     begin
       commune:=verificateur.fields[1].asString;
       cm.Close;
       cm.SelectSQL.Text:='SELECT REGIONITB FROM COMMUNES WHERE INSEE='''+commune+'''';
       cm.Open;
       if not cm.IsEmpty then
       result:=cm.Fields[0].asString;
     end else
     if (verificateur.fields[2].asString<>'') then //il existe code insee
     begin
       commune:=verificateur.fields[2].asString;
       cm.Close;
       cm.SelectSQL.Text:='SELECT REGIONITB FROM COMMUNES WHERE CODEPOSTAL='''+commune+'''';
       cm.Open;
       if not cm.IsEmpty then
       result:=cm.Fields[0].asString;
     end;
  end;

  finally
     verificateur.Close;
     verificateur.Free;
     if assigned(cm) then
     begin
        cm.Close;
        cm.Free;
     end;
  end;
end;




function TMADLookup.getCommited(Table, where: String): Boolean;
var
  verificateur : TpFibDataSet;
begin
    result:=false;
    if ((trim(table)='') or (trim(where)='')) then  exit;
    try
    verificateur := TpFibDataSet.create(nil);
    CreateQuery (self,verificateur,stAliasHector_Local,nil);
    verificateur.UniDirectional := false;
    verificateur.SelectSQL.Text:='SELECT idRecord From '+table+' WHERE '+Where+')';
    Verificateur.Open;
    result:=not verificateur.IsEmpty;
    finally
      verificateur.Close;
      verificateur.Free;
    end;
end;



end.
