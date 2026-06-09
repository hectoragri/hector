{ 04/10/2016 19:36:48 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 03/01/2016 22:48:16 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.43)  }
{ 02/01/2014 23:16:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/06/2013 23:02:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.252.131.132)  }
{ 08/06/2013 19:24:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 23:14:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/08/2012 18:55:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:21:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/02/2011 22:41:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 26/10/2010 00:06:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit UMADADR;

interface

uses                   
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet,pFIBDataset,
  HeCtn, CtnHecAdr50Lib,
  MemoryDataset;

type

  TMADAdr = class(TDataModule)
    SBADR: TDataSource;
    SourceADRBaseAdresses: TDataSource;
    SetADRbaseadresses: TCtnDataSet;
    ADRBaseAdresses: TCtnHECADR50;
    BADR: TpFIBDataSet;
    BADRLibelleAffichage: TFIBStringField;
    BADRCPCommune: TFIBStringField;
    BADRdenomination: TFIBStringField;
    BADRnom: TFIBStringField;
    BADRprenom: TFIBStringField;
    BADRcommune: TFIBStringField;
    BADRcodepostal: TFIBStringField;
    BADRidadresse: TIntegerField;
    BADRtelephone: TFIBStringField;
    BADRtelecopie: TFIBStringField;
    BADRportable: TStringField;
    procedure BADR_AfterScroll(DataSet: TDataSet);
    procedure BADR_BeforeOpen(DataSet: TDataSet);
    procedure BADR_CalcFields(DataSet: TDataSet);
		procedure ADRBaseAdressesAfterLoad(Sender: TObject);
  private
    Et_Ou: Integer;
    recherchelibre: string;
    { Déclarations privées }
  public
    { Déclarations publiques }
		procedure Prepare;
		function PrepareSQLFilterByAuthorWithParam (const AliasTable : string; Droit : Integer ): string;
		procedure PrepareQueryADR (ADataset : TFIBDataset;
					QueryChanged,QueryActive : Boolean;
					ALocalChercheText : String;
					SqlWhereClause : TStringList;
					Et_Ou : Integer;
					RechercheLibre : String;
					FAccesRegionOnly : Integer = 0;
					FDroitAcces : Integer = 0);
	end;

	var
     MADADR: TMADAdr;

implementation

{$R *.DFM}

uses
  UMessages,IdDictios,Dictios,CtnDBTools, UMadLogin,ctnConsts,
	 UMAD,inifiles,controltools,Constantes;



procedure TMADADR.Prepare;
var
  FQueryActive:Boolean;
  FQueryChanged:boolean;
	FrechercheLibre:string;
  FTypeQuery:integer;

procedure litini;
var
  IniSettings:TIniFile;
begin
  IniSettings := TIniFile.Create(IniFileName);
  with IniSettings do
  TRY
    FQueryActive := ReadBool('QUERYADR','QueryActive',FQueryActive);  //Requête de synchronisation active ou pas
    FQueryChanged := ReadBool('QUERYADR','Changed',FQueryChanged);//La requête a changé
		FrechercheLibre := ReadString('QUERYADR','edtRechercheLibre',FrechercheLibre);//Contenu texte libre
    FTypeQuery:= ReadInteger('QUERYADR','rgTypeQuery',FTypeQuery);
  except
  end;
  IniSettings.Free;
  inherited;
end;


begin
  if Assigned (CBSplash) then
     CBSplash ('Préparation de la base adresse...');

  //--- Objet requête et connexion
  FQueryChanged := true;
  CreateQuery (self,BADR,stAliasHector_Base,nil);
  BADR.Unidirectional := false;
  BADR.Transaction.Active := true;
end;


procedure TMADAdr.BADR_AfterScroll(DataSet: TDataSet);
begin
  ADRBaseAdresses.ActiveScrollingLOAD(BADR);
end;

procedure TMADAdr.BADR_BeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base d''adresses...');
end;

procedure TMADAdr.BADR_CalcFields(DataSet: TDataSet);
var
 st:string;

begin
  with Dataset do
  begin
  St := FieldByName ('Denomination').AsString+' '+
        FieldByName ('Nom').AsString+' '+
        FieldByName ('Prenom').AsString;
				FieldByname('LibelleAffichage').asString := Trim (st);
  St := FieldByName ('Codepostal').AsString+' '+
        FieldByName ('Commune').AsString;

  FieldByname('CPCommune').asString := Trim(st);
  End;
end;

procedure TMADAdr.ADRBaseAdressesAfterLoad(Sender: TObject);
var
	st:Ansistring;
begin
	St := ADRBaseAdresses.Nom+' '+ADRbaseAdresses.Prenom+' '+ADRBaseAdresses.Denomination;
	sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeADR,Longint(St));
end;


procedure TMADADR.PrepareQueryADR (ADataset : TFIBDataset;
					QueryChanged,QueryActive : Boolean;
					ALocalChercheText : String;
					SqlWhereClause : TStringList;
					Et_Ou : Integer;
					RechercheLibre : String;
					FAccesRegionOnly : Integer = 0;
					FDroitAcces : Integer = 0);
var
 OldActive : boolean;
 OldCursor : TCursor;
 S,S2 : AnsiString;
Begin

	if (not QueryChanged) and (ADataset.Active) then Exit;

	with ADataset,MadLogin do
	 begin
		 OldActive := ADataset.Active;
		 Active := false;
		 SelectSQL.Clear;

		 if (trim(RechercheLibre) <> '') and QueryActive then   //Recherche Libre
			begin
				case ET_OU of
					0:  S := 'Select * FROM TS$Select_and(''HECADR50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecadr50 adr on adr.fts_id=ts.obj_id ';

					1:  S := 'Select * FROM TS$Select_or(''HECADR50'', '''+rechercheLibre+''', 0) TS '+
							'left join hecadr50 adr on adr.fts_id=ts.obj_id ';
				end;
			end
		 else                                   //Pas de recherche libre
			 S :='select * from hecadr50 adr ';

		 SelectSQL.Add(S);

		 Selectsql.add(aLocalChercheText);

     S := '';
		 if FAccesRegionOnly=0 then
			begin
				if ((sqlWhereClause <> nil) and (sqlWhereClause.Count > 0)) then
				 begin
				   S2 :=  PrepareSQLFilterByAuthorWithParam('adr',IdTypeAccesAuteur);
				   if S2 <> '' then
				 	    S := ' WHERE ' + S2
            else
						  SelectSQL.Add(' WHERE ');
						SelectSQL.AddStrings (sqlWhereClause);
				 end;
			end
		 else
			begin
				S2 :=  PrepareSQLFilterByAuthorWithParam('adr',FDroitAcces);
				if S2 <> '' then
				 	S := ' WHERE ' + S2;
				SelectSQL.Add(S);
			end;

		 SelectSQL.Add (' order by Denomination,Nom,Prenom');
		 BADR.Prepare;
		 Active := OldActive;
		 Filtered := false;

	 end;

end;

function TMADADR.PrepareSQLFilterByAuthorWithParam (const AliasTable : string; Droit : Integer ): string;
var
	i : integer;
	s : string;
	MembersOfGroup : TStringList;

begin
	S := '';
	try    {* Restrictions concernant les utilisateurs *}
		 begin
			 if (AliasTable='adr') and MADLogin.isAdministrateur then
				begin
					S := '';
				end
			 else
				begin
				 if Droit = IdTypeAccesToutlemonde then
					begin
					 S := S + AliasTable+ '.idtypeacces = ' + IntToStr(IdTypeAccesToutlemonde);;
					end;

				 if S <> '' then S := S + ' or';

				 if (Droit = IdTypeAccesToutlemonde) or (Droit = IdTypeAccesGroupe)  then
					begin
					 S := S + ' (' + AliasTable + '.idtypeacces = ' + IntToStr(IdTypeAccesGroupe)
					 +   ' and (';
					 if (AliasTable='bib') and MADLogin.isAdministrateur then
						 S := ''
					 else
						 MembersOfGroup := MADLogin.ListUsersGroup;
						 if S <> '' then
							begin
								S := S + ' ' + AliasTable + '.idauteur=' + IntToStr(MADLogin.IdUtilisateur);       //L'utilisateur est a minima membre de son propre groupe
								if MembersOfGroup <> nil then
									for I := 0 to MembersOfGroup.Count-1 do
									 begin
										 S := S + ' or ';
										 S := S + AliasTable + '.idauteur=' + MembersOfGroup.Strings[i]
									 end;
								S := S	+   ')' + ')';
					 end;
					end;

					if S <> '' then S := S + ' or';

					if (Droit = IdTypeAccesToutlemonde) or (Droit = IdTypeAccesGroupe) or (Droit = IdTypeAccesAuteur) then
					 begin
						 S := S + ' (' + AliasTable + '.idtypeacces = ' + IntToStr(IdTypeAccesAuteur)
						 +   ' and ' + AliasTable + '.idauteur = ' + IntToStr(MADLogin.IdUtilisateur)
						 +   ')'
					 end;
        end;
		 end;
	finally
		 MembersOfGroup.Free;
	end;
	Result := s;
end;


end.


