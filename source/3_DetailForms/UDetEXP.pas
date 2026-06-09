{ 26/05/2014 15:59:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.176)  }
{ 28/08/2013 22:23:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 23:51:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/06/2012 16:41:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 19:36:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/01/2012 23:40:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/01/2012 21:21:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/01/2012 16:20:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/12/2011 23:04:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/12/2011 21:29:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2010 00:43:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/08/2005 17:34:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:26:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/08/2005 17:14:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:37:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UDetEXP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Grids,
  dbgridsVert, dbGridVertPlus, HeCtn, CtnHecExp50Lib, DBGrids, dbGridPlus,
  IniManager,uMessages,
  JvDBControls,
  JPSplitr,PageControlEx, JvExDBGrids, JvDBGrid, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TDetEXP = class(TADetSimple)
    PanelGRExp: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    PCExploitation: TPageControlEx;
    TSAdresseExploitation: TTabSheet;
    GrAex: TDBControlGridVert;
    TSAdresseIndemnite: TTabSheet;
    GrAI: TDBControlGridVert;
    TabSheet1: TTabSheet;
    grPar: TDBControlGrid;
    TSEssais: TTabSheet;
    grEssais: TDBControlGrid;
    GrEXP: TDBControlGridVert;
    GRUsage: TDBControlGrid;
    NavigUsageExp: TJvDBNavigator;
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure GrEXPCloseUp(Sender: TObject; FieldName: String);
    procedure FormShow(Sender: TObject);
    procedure PCExploitationChange(Sender: TObject);
    procedure GrAexEnter(Sender: TObject);
    procedure GrAIEnter(Sender: TObject);
    procedure GrEXPCellClick(Column: TColumn);
    procedure btnCreeAdresseClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
  protected
    function getCanModify:Boolean; override;
    function GetModified : boolean; override;
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  private
    { Déclarations privées}
    expm,adrm,adrim:boolean;
    procedure RefreshAdresse(AIdAdresse : longint);
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
	Umad,UMadExp, UExpertADR, UMADADR, UmadLogin;

procedure TDetExp.InterpreteMessage(WParam,Lparam:Longint);
begin
  case Wparam of
    wpShowingExpert :
      begin
        case lParam of
          ExpertAdr : ;
          ExpertExp : ;
          ExpertPar :
            begin
            end;
        end;
      end;
  end;
end;

procedure TDetEXP.NOClick(Sender: TObject);
begin
  inherited;
  if MADExp.EXPBaseEXP.IdAdresse = 0 then
     GrAex.Enabled := false;
  if MADExp.EXPBaseEXP.IdPaiement = 0 then
     GrAi.Enabled := false;
end;

function TdetEXP.GetModified : boolean;
begin
  Result := MADExp.EXPBaseEXP.OneModified;
end;

procedure TDetEXP.OKClick(Sender: TObject);
var
  st : string;

begin
  inherited;
  if MADExp.ADRiBaseEXP.Modified then
     begin
       if (Trim(MADExp.ADRiBaseEXP.Nom)='') and
          (Trim(MADExp.ADRiBaseEXP.Prenom)='') and
          (Trim(MADExp.ADRiBaseEXP.Commune)='') and
          (Trim(MADExp.ADRiBaseEXP.CodePostal)='') and
          (Trim(MADExp.ADRiBaseEXP.Denomination)='') and
          (Trim(MADExp.ADRiBaseEXP.Titre)='') and
          (Trim(MADExp.ADRiBaseEXP.InfoAdresse.AsString)='') then
          MADExp.ADRiBaseEXP.modified := false;
      end;

  if MADExp.ADRBaseEXP.Modified then
     begin
       if (Trim(MADExp.ADRBaseEXP.Nom)='') and
          (Trim(MADExp.ADRBaseEXP.Prenom)='') and
          (Trim(MADExp.ADRBaseEXP.Commune)='') and
          (Trim(MADExp.ADRBaseEXP.CodePostal)='') and
          (Trim(MADExp.ADRBaseEXP.Denomination)='') and
          (Trim(MADExp.ADRBaseEXP.Titre)='') and
          (Trim(MADExp.ADRBaseEXP.InfoAdresse.AsString)='') then
          MADExp.ADRBaseEXP.modified := false;

       St:= MADExp.LibelleExploitation;
(*
       if Trim(MADExp.ADRBaseEXP.Denomination)='' Then
          st:=''
        else
          St := Trim(MADExp.ADRBaseEXP.Denomination)+' ';
       St := St + MADExp.ADRBAseEXP.Nom+' '+MADExp.ADRBAseEXP.Prenom+' '+MADExp.ADRBaseEXP.Commune;
       St := Trim(St);
*)
       if (st<>'') and (St <> MADExp.EXPBaseEXP.Experimentateur) then
          begin
            MADExp.EXPBaseEXP.Experimentateur:= St;
            MADExp.EXPBaseEXP.Modified := true;
          end;
     end;

  if (MADExp.EXPBaseEXP.IdAdresse = 0) and
     (MADExp.EXPBaseEXP.IdPaiement = 0) and
     (trim(MadExp.EXPbaseEXP.Experimentateur)='') and
     (trim(MADExp.EXPBaseEXP.Usine) = '') then
      MADExp.ExpBaseExp.Modified := false;

  st := MadExp.EXPbaseEXP.Experimentateur;
  if MADExp.ExpBaseExp.Modified then
     begin
       MADExp.EXPBaseExp.TransferToDataset (MADExp.BExp);
     end;
  Mad.Store (MadExp.expBaseExp);
// inherited;
end;

procedure TDetEXP.GrAexEnter(Sender: TObject);
begin
  inherited;
  if (MadExp.ExpBaseEXP.IdAdresse=0) and (grAEx.enabled) then
     grAEx.ReadOnly := true;
end;

procedure TDetEXP.GrAIEnter(Sender: TObject);
begin
  inherited;
  if (MadExp.ExpBaseEXP.IdPaiement=0) and (grAI.enabled) then
     grAI.ReadOnly := true;

end;

procedure TDetEXP.GrEXPCellClick(Column: TColumn);
begin
  inherited;
(*
  if (not skriv.enabled) and (MADExp.EXPBaseExp.IdAdresse=0) then
     if messageDlg('Voulez-vous créer une fiche adresse ?',MtConfirmation,[mbYes,MbNo],0)=MrYes then
     begin
       if SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertADR) = 0 then
          begin
            RefreshAdresse (MadAdr.ADRBaseAdresses.IdAdresse);
          end;
     end;
*)
end;

procedure TDetExp.RefreshAdresse(AIdAdresse : longint);
var
  st : string;

begin
  MADExp.ADRBaseExp.IdAdresse:= AIdAdresse;
  if MADExp.EXPBaseExp.IdAdresse = 0 then
     begin
       MADExp.EXPBaseExp.IdAdresse := MADExp.ADRBaseExp.IdAdresse;
       grAex.ReadOnly := true;
     end;
  if MADExp.EXPBaseExp.IdPaiement = 0 then
     begin
       MADExp.EXPBaseExp.IdPaiement := MADExp.ADRBaseExp.IdAdresse;
       grAex.ReadOnly := true;
     end;
  MADExp.ADRBaseExp.LoadWithoutMasterSource;
  St:='';
  IF Trim(MADExp.ADRBaseExp.Denomination)='' Then
     st:=''
   else
     St := Trim(MADExp.ADRBaseExp.Denomination)+' ';
  St := St + MADExp.ADRBaseExp.Nom+' '+MADExp.ADRBaseExp.Prenom+' '+MADExp.ADRBaseExp.Commune;
  MADExp.EXPBaseExp.Experimentateur := St;
  MADExp.EXPBaseExp.Refresh;
  MADExp.EXPBaseExp.Modified := true;

  grAex.ReadOnly := false;
end;


procedure TDetEXP.GrEXPCloseUp(Sender: TObject; FieldName: String);
var
  St:string;
  s : string;

begin
  inherited;
  if (Sender is TDBLookUpIdAdresse) then
     if TDBLookUpIdAdresse(Sender).modalResult = mrOk then
        begin
          if AnsiComparetext (FieldName,'IdAdresse') = 0 then
             begin   //Actualise grille adresse
        //       S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
               S := TDBLookUpIdAdresse(Sender).KeyValue;
               if S <> '' then
                  begin
                    MADExp.ADRBaseEXP.IdAdresse:= StrToInt(S);
                    GrAex.Enabled := true;
                    grAex.ReadOnly := false;
                    if MADExp.EXPBaseEXP.IdPaiement = 0 then
                       begin
                         MADExp.EXPBaseEXP.IdPaiement := MADExp.ADRBaseEXP.IdAdresse;
                         GrAi.Enabled := true;
                         grAI.ReadOnly := false;
                       end;

                    MADExp.ADRBaseEXP.LoadWithoutMasterSource;
                    St := '';
                    if Trim(MADExp.ADRBaseEXP.Denomination) = '' then
                       st:=''
                     else
                       St := Trim(MADExp.ADRBaseEXP.Denomination)+' ';
                     St := St + MADExp.ADRBaseEXP.Nom+' '+MADExp.ADRBaseExp.Prenom+' '+MADExp.ADRBaseEXP.Commune;
                     MADExp.EXPbaseEXP.Experimentateur := St;
                     try
                       MADExp.BEXP.Edit;
                       MADExp.BEXP.FieldByNAme ('Experimentateur').AsString := St;
                       MADExp.BEXP.Post;
                     except
                     end;
                     MADExp.EXPbaseExp.Modified := true;
                  end;
             end
           else
             if AnsiComparetext (FieldName,'IdPaiement') = 0 then
                begin   //Actualise grille adresse
        //          S := TDBLookUpComboBoxIdAdresse(Sender).KeyValue;
                  S := TDBLookUpIdAdresse(Sender).KeyValue;
                  if S <> '' then
                     begin
                       MADExp.ADRIBaseExp.IdAdresse:= StrToInt(S);
                       GrAi.Enabled := true;
                       if MADExp.EXPBaseEXP.IdAdresse = 0 then
                          begin
                            MADExp.EXPBaseEXP.IdAdresse := MADExp.ADRIBaseEXP.IdAdresse;
                            GrAex.Enabled := true;
                          end;
                       MADExp.ADRIBaseExp.LoadWithoutMasterSource;
                     end;
                end;
        end;
end;

function TDetEXP.getCanModify: Boolean;
begin
  result:=true;
end;

procedure TDetEXP.btnCreeAdresseClick(Sender: TObject);
begin
  inherited;
  if SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertADR) = 0 then
     begin
       RefreshAdresse (MadAdr.ADRBaseAdresses.IdAdresse);
     end;
end;

procedure TDetEXP.FormShow(Sender: TObject);
begin
  inherited;
  PCExploitation.ActivePage := TSAdresseExploitation;
	MadExp.MBIB.CtnMasterFields := 'IdentObj:IdentObjEx;';
  MadExp.MBIB.CtnMasterSource := MadExp.ExpBaseEXP;
  MadExp.DBIB.CtnMasterFields := 'IdentObjEx:IdentObjEx;';
  MadExp.MBIB.KeyFieldCount := 1;
  MadExp.DBIB.KeyFieldCount := 1;
	MadExp.MBIB.Load;
end;


procedure TDetEXP.SkrivClick(Sender: TObject);
begin
	inherited;
	if MADLogin.isAdministrateur then
	 begin
//		 GRUsage.ReadOnly := not GRUsage.ReadOnly;
//		 NavigUsageExp.Visible := not NavigUsageExp.Visible;
	 end;
end;


procedure TDetEXP.PCExploitationChange(Sender: TObject);
begin
  inherited;
  if PCExploitation.ActivePage = TSEssais then
     begin
(*
       MadExp.MBIB.IdentObjEx := '';
       MadExp.MBIB.IdentObjEx := MadExp.ExpBaseEXP.IdentObj;
       MadExp.DBIB.CreateDataset := true;
       MadExp.MBIB.Load;
*)
     end;
end;

end.
