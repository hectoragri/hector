{ 25/06/2013 00:04:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:23:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/06/2013 23:46:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/06/2013 23:24:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:20 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 20:38:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/02/2012 10:34:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/01/2012 16:20:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2012 20:51:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/11/2011 16:34:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2011 23:53:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 02/01/2011 00:50:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 13/12/2010 00:16:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/06/2010 00:43:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/03/2010 22:47:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/03/2010 23:17:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/03/2010 23:04:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.12)  }
{ 27/05/2008 10:09:46 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 18/02/2005 10:46:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:32:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/08/2004 16:28:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include Directives.pas}
unit UbrEXP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,UABRFORM, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,Db, DBGrids,
  dbGridPlus,UMAD,UMessages,UMessagesDialogs, CtnHecPar50lib, IniManager,
  IniFiles,
  JvDBControls,
  PageControlEx, JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo,
  Vcl.DBCtrls;


type
  TBrEXP = class(TAbrForm)
    TSParcelles: TTabSheet;
    Gpar: TDBControlGrid;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    Wizard1: TWizard;
    Label1: TLabel;
    tbTransfertExploitation: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure DbControlGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure MoinsClick(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure PageControl1Change(Sender: TObject);
    procedure GparCellClick(Column: TColumn);
    procedure BrGridCellClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure PlusClick(Sender: TObject);
    procedure tbTransfertExploitationClick(Sender: TObject);
  private
    { Déclarations privées}
  protected
    procedure DoQueryClick; override;
    procedure InterpreteMessage(Wparam,LParam:integer); override;
    procedure OpenDataset; override;
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques}
    ConnectedBase : string;
    procedure PrepareQuery; override;
  end;



implementation

{$R *.DFM}

uses
  ControlTools,CtnSysTools,CtnConsts,
  Umap,UQueryEXPDlg, UMADLookup, UMADExp,UMadLoc,
  uExpertTransfertEXP, UMadLogin;  //ajt 18.04.2012;


procedure TbrEXP.InterpreteMessage (WParam,LParam:Integer);
var
  St : string;
  i : longint;
  Mark : TbookMark;

begin
  if LParam <> 0 then
     St := String(LParam)
   else
     St := '';

  ConnectedBase := 'EXP';

  i := MADExp.ExpBaseEXP.IdRecord;

  if St = 'PARCELLES' Then
     begin
       ConnectedBase := 'EXP';
        MadExp.ConnectBaseExp;
       if PageControl1.Activepage <> TSParcelles then
          begin
            PageControl1.Activepage := TSParcelles;
            PageControl1change (pagecontrol1);
          end;
     end
   else
     if St='EXPLOITATION' then
        begin
          ConnectedBase := 'EXP';
          MadExp.ConnectBaseExp;
          if PageControl1.Activepage <> tabSheet1 then
             begin
               PageControl1.Activepage:=tabSheet1;
               Pagecontrol1Change(pageControl1);
             end;
        end
   else
     if ((St <> 'PARCELLES') and (St <> 'EXPLOITATION')) then
        begin
          if Wparam <> WpChercheEnregistrement then exit;
          with MadExp do
          begin
            if not (st[1] in ['0'..'9']) then
               begin
                 FindStr := St;
                 FindKeyFields := 'experimentateur';
                 BExp.DisableControls;
                 Mark := BExp.GetBookMark;
                 BExp.First;
                 if not FindBrowseRecord then
                    begin
                      BExp.GotoBookmark (Mark);
                      BExp.FreeBookmark (Mark);
                      Bexp.EnableControls;
                    end;
               end
             else
               begin
                 Bexp.locate('IdentObj',St,[]);
                 Bexp.EnableControls;
                 BEXP.AfterScroll(Bexp);
               end;
          end;
        end;
end;

procedure TBrEXP.FormShow(Sender: TObject);
begin
  inherited;
  if connectedBase ='EXP' then
     begin
       PageControl1.ActivePageIndex := 0;
       BrGrid.Datasource := MADExp.SBEXP;
       gPar.Datasource := MADExp.SParBase;
     end
   else
  if connectedBase ='PAR' then
     begin
       PageControl1.Activepage := TSParcelles;
       BrGrid.Datasource := nil;
       gpar.Datasource := MADExp.SBPAR;
     end;
  tbTransfertExploitation.Visible := MadLogin.Param.IsAdministrateur;
end;

procedure TBRExp.OpenDataset;
begin
  inherited;
  try
  if connectedBase ='EXP' then
     begin
       if (mad.BIB.IdentObjEx <> '') and
          ((mad.BIB.IdentObjEx <> MadExp.ExpBaseExp.Identobj) or
          (not MadExp.BExp.Active) or
          (MadExp.BExp.Active and (MadExp.Bexp.FieldByName('identobj').AsString<>MadExp.ExpBaseExp.Identobj ))) Then
          begin
            MadExp.BExp.Active := true;
            if MadExp.SynchronizeEXP then
               MadExp.BExp.Locate('IDENTOBJ',Mad.Bib.IdentObjEx,[LoCaseInsensitive]);
{$ifdef UseFIBFibPlus}
            if PageControl1.ActivePage = TabSheet1 then
               MadExp.BExpAfterScroll(MadExp.BExp);
{$endif}
            MadExp.SynchronizeEXP := false;
          end;
     end;
  except
  end;
//  PageControl1.ActivePage := PageControl1.Pages[0];
end;

{filtre rapide}
procedure TBrEXP.DbControlGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  key:=UpCase(Key);
end;

procedure TBrEXP.MoinsClick(Sender: TObject);
var
  st:string;

begin
  inherited;
  if connectedBase ='EXP' then
     begin
       st := MADExp.ExpBaseEXP.IdentObj;
       if Question(st) then
          begin
            {? Code de vérification de possibilité de faire}
            if Trim (MADExp.ExpBaseEXP.Identobj) <> '' then
{$ifdef UseFIBFibPlus}
               if MADLookup.GetBIBExistForIdentobjEX (st) then
{$endif}
                  begin
                    ShowMessage(SExistenceEssais);
                    Exit;
                  end;
            if Trim (MADExp.ExpBaseEXP.Identobj) <> '' then
{$ifdef UseFIBFibPlus}
               if MADLookup.GetLOCExistForIdentobj (st) then
{$endif}
                  begin
                    ShowMessage(SExistenceInformation);
                    Exit;
                  end;
            //On a vérifié que c'est permis=>Suppression
            st := MADExp.ExpBaseEXP.Experimentateur;
            if MessageDlg (st,mtConfirmation,[mbYes,MbNo],0) = MrYes then
               begin
//       if MadLookup.GetEXPExistforIdAdresse (MadExp.ExpBaseEXP.IdAdresse) then
                 begin
                   MadExp.ExpBaseEXP.IdAdresse := 0;
                   MadExp.ExpBaseEXP.IdPaiement := 0;
                   MadExp.ADRBaseEXP.IdAdresse := 0;
                   MadExp.ADRIBaseEXP.IdAdresse := 0;
                 end;

                 Mad.SuppressLocal (MadExp.EXPBaseExp,MadExp.BExp);
                 MadExp.EXPBaseEXP.ClearContent;
                 MadLookup.Refresh ('exp');
               end;
          end;
     end
   else
  if connectedBase ='PAR' then
     begin
     end;
end;

procedure TBrEXP.ToolButton4Click(Sender: TObject);
var
  Par : TCustCtnHecPar50;

begin
  inherited;
  if connectedBase ='EXP' then
     begin
        if MADExp.LParBaseEXP.Count = 0 then exit; //ne fait rien : Pas de parcelles au départ
        Par := MadExp.LPARBaseExp.ObjectItems[MadExp.SetParBaseEXP.RecNo-1] as TCustCtnHecPar50;
        if MADLookup.GetBIBExistforIdentObjParc(Par.IdentObjPar) then
           begin
             ShowMessage ('Cette parcelle est utilisée par un essai. Impossible de la supprimer.');
             exit;
           end;

        if MadLookup.GetLOCExistforIdentobj (Par.IdentObjPar) then
           ShowMessage ('Des informations sont liées à cette parcelle. Impossible de la supprimer.')
         else
           begin
             if Question(MADExp.PARbaseEXP.NOM) then
                begin
                  MADExp.IARBaseEXP.Suppress(Par); //Supprime dans l'objet
                  MADExp.IARbaseEXP.StoreWithoutMasterSource;
                end;
           end;
     end;
end;

procedure TBrEXP.ToolButton1Click(Sender: TObject);
begin
  inherited;
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertPAR);
end;

procedure TBrEXP.tbTransfertExploitationClick(Sender: TObject);
var
  ExpertTransfert:TExpertTransfertEXP;

begin
  inherited;
  ExpertTransfert:=TExpertTransfertEXP.Create(self);
  ExpertTransfert.ShowModal;

end;

procedure TBrEXP.PageControl1Change(Sender: TObject);
begin //ouvre les Parcelles exploitant
  if PageControl1.ActivePage = TabSheet1 then
     begin
       MADLoc.IdMasterLOC:='EXP';
       MADExp.ParLoc.IdentObjPar := '';
     end
   else
  if PageControl1.ActivePage = TSParcelles then
     begin
       MADLoc.IdMasterLOC := 'PAREXP';
       MADExp.ParLoc.IdentObjPar := '';
       GParCellClick(nil);
     end;
  inherited;
end;

procedure TBrEXP.GParCellClick(Column: TColumn);
var
 Par : TCustCtnHecPAr50;

begin
  if connectedBase ='EXP' then
    with MadExp do
    begin
      Par := setParBaseEXP.CtnObject.ObjectDetails [SetParBaseEXP.Recno-1] as TCustCtnHecPar50;
      if not Assigned (Par) then exit;
      if PARLoc.IdentObjPar = Par.IdentObjPar then exit;
      PARLOC.CopyContentFrom (Par);
      PARLOC.Load; //Charge LOC
      ParBaseExp.Copycontentfrom(par);
      //1° Message pour rafraîchir fenetre Det.
      SendMessage (Application.MainForm.Handle,wm_TodetForm,wpActualisePar,0);
      //2° Message pour le treeView
      SendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodePAR,Longint(ParLoc.Nom));
      SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpUpdateNodePAR,Longint(ParLoc.Nom));
    end;
end;

procedure TBrEXP.BrGridCellClick(Column: TColumn);
begin
  inherited;
  if connectedBase ='EXP' then
     begin
       sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeEXP,Longint(Mad.EXP.Experimentateur));
     end
   else
  if connectedBase ='PAR' then
     begin
     end;
end;


procedure TBrEXP.DoQueryClick;
var
  QDlg : TQueryEXPDlg;

begin
	QDlg := TQueryEXPDlg.Create (self);
  try
		QDlg.QueryActive.Checked := FQueryActive;

    if (QDlg.ShowModal = mrOk) then
			 begin
				 PrepareQuery;  //Charge les données du fichier ini généré par Qdlg
				 if QDlg.FQueryChanged then
            ExecuteChercheLocal;
       end;
	finally
    QDlg.Free;
  end;
end;

procedure TBrEXP.ExecuteChercheLocal;
begin
  inherited;
  MADExp.PrepareQueryEXP (QueryChanged, FQueryActive,PrepareSQLCherche('HECEXP50', 'EXP'), FTypeQuery,FrechercheLibre);
  QueryChanged := False;
end;


procedure TBrEXP.FormCreate(Sender: TObject);
begin
  IniSection := EXPSectiondlg;
  inherited;
  BRGrid.DataSource := MadExp.SBEXP;

   //19.04.2012
  if MadLogin.Param.IsAdministrateur then
    tbTransfertExploitation.Visible := True
  else
    tbTransfertExploitation.Visible := False;
  //Fin 19.04.2012
//  PrepareQuery;
end;


//NB : les infos sont dans innisettings
//Appelé au click fenêtre recherche
procedure TBrEXP.PrepareQuery;
begin
  inherited;

end;


function TBrEXP.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

procedure TBrEXP.PlusClick(Sender: TObject);
begin
  (*
  if FQueryActive then
  begin
       ShowMessage ('La base expérimentateur est synchronisée. Tous les enregistrements ne sont pas visibles.');
       exit;
   end; *)
  inherited;
end;


end.

