{ 12/04/2016 22:52:45 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/02/2016 12:10:43 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/06/2013 23:02:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.252.131.132)  }
{ 08/06/2013 19:22:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:45:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/06/2013 23:43:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:04 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:44:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2012 20:51:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/02/2011 22:41:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 15/12/2010 23:11:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 16/03/2006 18:50:44 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 18/10/2005 18:21:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 15/09/2005 18:38:45 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:46:22 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:30:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/08/2004 17:12:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 24/02/2004 19:25:45 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/08/2003 13:45:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/08/2003 13:44:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UbrBIB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,Db, DBGrids,
  dbGridPlus,UMAD,Umessages, HeCtn, CtnHecIde50Lib,umap,UMessagesDialogs,
  IniManager,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo,
  Vcl.DBCtrls;

type
  TBrBIB = class(TAbrForm)
    ClotBtn: TToolButton;
    MenuRapport: TPopupMenu;
    mnListeessais: TMenuItem;
		mnSyntheseindemnite: TMenuItem;
		mnSyntheseindemniteDetail: TMenuItem;
    btnExportSHP: TToolButton;
		procedure MoinsClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure QueryClick(Sender: TObject);
		procedure ClotBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mnSyntheseindemniteClick(Sender: TObject);
    procedure PrintClick(Sender: TObject);
    procedure btnExportSHPClick(Sender: TObject);
	protected
    procedure InterpreteMessage(Wparam,Lparam:integer); override;
//		function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  private
    { Déclarations privées}
		FIsCloturedAssay : Boolean;

		//FQueryActive : boolean;  //SL : Dans classe ancêtre
		FAnnees : string;
		FSelectionProtocole : Integer;
		FCodeProtocole : string;
		FAccesRegionOnly : Integer;
		FDroitAcces : Integer;
		FEtendreAuxBases : Boolean;
		FEtendueDesBases : Integer;
		FTypeQuery : Integer;
		FRechercheLibre : string;
		FFiltreSQL : Integer;
		FFiltreActive : Boolean;
	public
    procedure PrepareQuery; override;
  end;



implementation

{$R *.DFM}

uses
	ControlTools,CtnHecBib50Lib,CtnsysTools,UQueryBIBDlg,UMADLookup,
  UMadLogin,uMadLoginHector,
  UMADExp, UMADLoc,CtnHecFiltreLib  ;

procedure TBrBIB.ExecuteChercheLocal;
var
 sSQLCherche : AnsiString;
begin
	inherited;
	sSQLCherche := PrepareSQLCherche('HECBIB50', 'BIB');
	MAD.PrepareQueryBIB(MAD.BBIB, QueryChanged, FFiltreActive, FQueryActive,
											sSQLCherche, FSQLWhereClause,
											FTypeQuery, FRechercheLibre, FEtendreAuxBases, FEtendueDesBases, FAccesRegionOnly, FDroitAcces);
	QueryChanged := False;
end;

procedure TBrBIB.FormCreate(Sender: TObject);
begin
	inherited;
	BRGrid.DataSource := Mad.SBBIB;
	MadExp.SynchronizeEXP := true;
end;


 {Lit la chaîne renvoyée par Main quand SeekDLG se ferme}
procedure TbrBIB.InterpreteMessage(Wparam,Lparam:integer);
var
  St:String;
  Z:Boolean;

begin
  Case Wparam OF
  WpChargeBlocDefEssai :
    begin
      EnableControls ([moins,clotbtn],MadLogin.HaveRight(Mad.BIB.CodeRegion));
    end;
  WpCloture :
    Begin
     FIsCloturedassay := true;
     ClotBtn.ImageIndex := Cst_IMGCadenasOuvert;
     ClotBtn.Hint := 'Annulation de la clôture';
    end;
  WpNoCloture :
    Begin
      FIsCloturedassay:=False;
      ClotBtn.ImageIndex:=Cst_IMGCadenasFerme;
      ClotBtn.Hint := 'Clôture l''essai';
    end;

  WpChercheEnregistrement :
    begin
      z:=False;
      if LParam = 0 then
         St := ''
       else
         St := string(LParam);
      if Length(st) = 3 then
         z := MAD.BBIB.locate('Codeprotocole',st,[LoCaseinsensitive])
       else
         begin
           if length(st)>3 then
              z := Mad.BBIB.locate('IdentObj',St,[LoCaseInsensitive,LoPartialKey]);
         end;

       if not z then
          begin
            ShowMessage(Format(SEssaiIntrouvable,[st]));
          end;
    end;
  end;
end;


procedure TBrBIB.MoinsClick(Sender: TObject);
var
 s : string;
 ctnBib : TCtnHecBib50;
 i : integer;
begin
(*
	MAD.Ide.CtnMasterSource:=NIL;
	IF Mad.IDE.Dataset.Locate('Idobjessai',Mad.BIB.IdentObj,[]) Then
     Begin
       s:=' ATTENTION : '+Mad.Bib.identObj+' est un essai utilisé dans un regroupement. Destruction impossible.';
       MessageDlg(s,MtInformation,[Mbok],0);
       Mad.Ide.ctnMasterSource:=Mad.reg;
       EXIT;
     End;
  Mad.Ide.ctnMasterSource:=Mad.REG;
*)
	IF Mad.bib.Cloture then exit;

	{* Vérifie Si des données saisies sont attachées à l'essai *}
	iF Mad.ess.identObj <> Mad.bib.identObj then
     Begin
       MAD.Ess.ClearAllContent;
       Mad.Ess.Identobj:=Mad.bib.identobj;
       Mad.Ess.Donnees.Load;
       if Mad.Ess.Donnees.CountElement > 0 then
					begin
						ShowMessage ('Impossible de supprimer cet essai. Des données lui sont encore attachées');
            exit;
          end;

       Mad.Ess.Load;
		 end;

	{* Vérifie Si des informations(Loc) sont attachées à l'essai *}
	if MADLoc.LLOC.CtnMaster<>Mad.BIB then
	 begin
		 Mad.IdMasterLOC := 'BIB';
		 Mad.BIB.Load;
	 end;
	if MADLoc.ContainsLocBIB then
	 begin
		 MessageDlg(SEssaiExistenceInformation,mtWarning,[mbClose],0);
		 exit;
	 end;

	{* Supprime le dispositif attaché à l'essai *}
	if MAD.ESS.DispositifExiste(False) then
		 begin
			 SendMessage(Application.mainForm.Handle,WM_TODETFORM,WpDetruitDispositif,0); //Msg de destruction
     end;

	{* Supprime la fiche de l'essai *}
	s := Format(SSuppressFicheSeule,[mad.Bib.identObj]);
	if messageDlg(s,mtConfirmation,[mbYes,MbNo],0)= MrYes then
		 begin
       ctnBib := TCtnHecBib50.CreateWithDataset(self);
       try
//         Mad.SuppressLocal (Mad.BIB,Mad.BBIB);
         CtnBib.CopyContentFrom(Mad.Bib);
				 Mad.SuppressLocal (CtnBIB,Mad.BBIB);
       finally
         CtnBib.Free;
       end;
//       mad.BIB.ClearContent;
       MadLookup.Refresh ('bib');
     end;
end;

procedure TBrBIB.QueryClick(Sender: TObject);
var
  QDlg : TQueryBIBDlg;
	Et_ou : Integer;
  oldCursor : TCursor;

begin
	QDlg := TQueryBIBDlg.Create (self);
	QDlg.FCodeRegion := (MadLogin as TMadLoginHector).CodeRegion;
  try
		if QDlg.ShowModal = mrOk then
			 begin
				 QueryChanged := QDlg.FQueryChanged;
				 if QueryChanged then
						begin
							OldCursor := Screen.Cursor;
							Screen.Cursor := CrHourGlass;
							try
								PrepareQuery; //Lecture des paramètres dans le fichier .INI  et preparation de FSQLWhereClause
								ExecuteChercheLocal;
							finally
								Screen.Cursor := OldCursor;
              end;
            end;
       end;
  finally
    FreeAndNil(QDlg);
  end;
end;

procedure TBrBIB.PrepareQuery;
var
  LTemp : TStringList;
  i : integer;
  P : integer;
	sSQLFiltre : string;
	Filtre : TCtnHecFiltre;
begin
	inherited;
	with IniManager do
	 Try  {Lecture du .INI}     //l'écriture du fichier .INI est faite par la boîte de dialogue de la fiche UQueryBIBDlg
			 FQueryActive := ReadValueAsBoolean(BIBSectiondlg, 'queryactive', False);
			 FAnnees := ReadValue(BIBSectiondlg, 'annees', '');
			 FSelectionProtocole := ReadValueAsInteger(BIBSectiondlg, 'selectionprotocole', 0);
			 FCodeProtocole := ReadValue(BIBSectiondlg, 'codeprotocole', '');
			 FAccesRegionOnly := ReadValueAsInteger(BIBSectiondlg, 'accesregiononly', 0);
			 FDroitAcces := ReadValueAsInteger(BIBSectiondlg, 'droitacces', FDroitAcces);
			 FEtendreAuxBases := ReadValueAsBoolean(BIBSectiondlg, 'etendreauxbases', False);
			 FEtendueDesBases := ReadValueAsInteger(BIBSectiondlg, 'etenduedesbases', 0);
			 FTypeQuery := ReadValueAsInteger(BIBSectiondlg, 'typerecherche', 0);
			 FRechercheLibre := ReadValue(BIBSectiondlg, 'rechercheLibre', '');
			 FFiltreSQL := ReadValueAsInteger(BIBSectiondlg, 'filtresql', -1);
			 FFiltreActive := ReadValueAsBoolean(BIBSectiondlg, 'filtreactive', False);
	 except
	 end;
 	InitToolBar;
	FSQLWhereClause.Clear;
	Filtre := TCtnHecFiltre.CreateWithDataset(self);
	try
		Filtre.IdUtilisateur := MadLogin.Param.IdUtilisateur;
		Filtre.IdFiltre := 1;
		Filtre.IdObj := FFiltreSQL;
		Filtre.Modified := True;
		Filtre.Load;
		sSQLFiltre := Filtre.SQL.AsString;
	finally
		FreeAndNil(Filtre);
	end;

	if FFiltreActive then
		FSQLWhereClause.Add (sSQLFiltre);

	if (FQueryActive) and (not FFiltreActive) then
		 begin
			if FAnnees <> '' then
				 begin
					 LTemp := TStringList.Create;
					 try
						 GetDelimitedText(LTemp,FAnnees);
						 for i := 0 to LTemp.count-1 do
						 begin
							 if i = 0 then
									FSQLWhereClause.Add ('(bib.CleAnnee=-'+LTemp [i])
								else
									FSQLWhereClause.Add (' or bib.CleAnnee=-'+LTemp [i]);
						 end;
						 FSQLWhereClause.Add (')');
					 finally
						 LTemp.Free;
					 end;
				end;
			if (TRIM(FCodeProtocole) <> '') then
				 begin
					 if FAnnees <> '' then
							FSQLWhereClause.Add ('and');
//                 P := Pos ('%',FCodeProtocole);
					 FCodeProtocole := ReplaceStrStr (FCodeProtocole,'%',' ');
					 P := Pos (';',FCodeProtocole);
					 if P = 0 then
							begin
								if (fSelectionProtocole = 0) then //Commence Par
									 begin
										 FSQLWhereClause.Add ('(bib.CodeProtocole STARTING WITH '''+FCodeProtocole+''')');
										 FSQLWhereClause.Add (Mad.PrepareSQLRegion('bib.',fFiltreActive));
//                         FSQLText.Add (' or (Coderegion = '''+FCodeProtocole+''')');
									 end
								 else
									 begin  //Contient
										// FSQLText.Add ('(position('''+FCodeProtocole+''',bib.codeprotocole)<>0)');
										 FSQLWhereClause.Add ('(bib.CodeProtocole CONTAINING '''+FCodeProtocole+''')');
										 FSQLWhereClause.Add (Mad.PrepareSQLRegion('bib.',fFiltreActive));
//                           FSQLText.Add (' or (Coderegion = '''+FCodeProtocole+''')');
									 end
							end
						else
							begin
								LTemp := TStringList.Create;
								GetDelimitedText(LTemp,FCodeProtocole);
								for i := 0 to LTemp.count-1 do
								begin
									if fSelectionProtocole = 0 then
										 begin
											 if i = 0 then
													begin
														FSQLWhereClause.Add ('(bib.CodeProtocole='''+LTemp [i]+'''');
													end
												else
													begin
														FSQLWhereClause.Add (' or bib.CodeProtocole='''+LTemp [i]+'''');
													end;
											 FSQLWhereClause.Add (Mad.PrepareSQLRegion('bib.',fFiltreActive));
//                             FSQLText.Add (' or (Coderegion = '''+LTemp[i]+''')');
										 end
									 else
										 begin
											 if i = 0 then
													FSQLWhereClause.Add ('(position('''+LTemp [i]+''',bib.codeprotocole)<>0')
												else
													FSQLWhereClause.Add (' or position('''+LTemp [i]+''',bib.codeprotocole)<>0');
													FSQLWhereClause.Add (Mad.PrepareSQLRegion('bib.',fFiltreActive));
//                             FSQLText.Add (' or (Coderegion = '''+LTemp[i]+''')');
										 end;
								end;
								FSQLWhereClause.Add (')');
								LTemp.Free;
							end; //for codes protocoles
				 end;
		 end;
end;
(*
function TBrBIB.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
	Result := inherited;
end;
*)
procedure TBrBIB.PrintClick(Sender: TObject);
begin
	SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportBIB,0);
//  inherited;

end;

procedure TBrBIB.mnSyntheseindemniteClick(Sender: TObject);
var
  Mark:TbookMark;

begin
	inherited;
	if sender=mnSyntheseindemnite then
		SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportIND,0)
	else
		SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportINDDetail,0)
(*
  with BrGrid.DataSource.DataSet do
  begin
    Mark := GetBookMark;
    DisableControls;
    try
      Last;
      First;
      SendMessage(Application.MainForm.Handle,WM_SHOWQUICKREPORT,wpShowRapportIND,0);
      GotoBookmark (Mark);
      FreeBookmark (Mark);
    finally
      EnableControls;
    end;
  end;
*)
end;


procedure TBrBIB.btnExportSHPClick(Sender: TObject);
var
  oldActive : boolean;

begin
  inherited;
  oldActive := MAD.BBIB.Active;
  try
    Mad.ExportListeEssaisSHP (Mad.BBIB);
  finally
  end;
end;

procedure TBrBIB.ClotBtnClick(Sender: TObject);
var
 st:string;

begin
  inherited;
  Case FIsCloturedAssay OF
    False :
      Begin
        St := Format(Scloture,[Mad.BIB.IdentObj,#10,#10,#10]);
        If messageDlg(St,mtWarning,[mbYes,MbNo],0)<>MrYes then EXIT;
        Mad.Ess.IdentObj := Mad.Bib.IdentObj;
        if not MAD.ESS.ClotureEssai then
           begin
             exit;
           end;
(* ne met pas de verrou sur l'essai
        Mad.Bib.Cloture := true;
        Mad.Bib.DateCloture := Now;
        Mad.Bib.Modified := true;
        Mad.Bib.Store;
*)
        SendMessage(Self.Handle,WM_TOBRFORM,WpCloture,0); //To refresh controls
        SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpCloture,0); //To refresh controls
      End;
    True :
      if not MadLogin.Param.isAdministrateur then
         begin
           St:=Format(SRefusDecloture,[Mad.BIB.IdentObj,#10]);
           MessageDlg(St,mtWarning,[mbok],0);
           exit;
         end
       else
         Begin
           St:=Format(SDecloture,[Mad.BIB.IdentObj,#10]);
           If messageDlg(St,mtWarning,[mbYes,MbNo],0)<>MrYes then EXIT;
           Mad.Ess.IdentObj := Mad.Bib.IdentObj;
           if not mad.Ess.DetruitSynthese then exit;
           Mad.Bib.Cloture := false;
           Mad.Bib.DateCloture := Now;
           Mad.Bib.Modified := true;
           Mad.Bib.Store;
           SendMessage(Self.Handle,WM_TOBRFORM,WpNoCloture,0);
           SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpNoCloture,0);
         end;
  end;//Case of
end;

procedure TBrBIB.FormShow(Sender: TObject);
begin
  inherited;
  EnableControls ([moins,clotbtn],MadLogin.param.HaveRight(Mad.BIB.CodeRegion));
end;

end.
