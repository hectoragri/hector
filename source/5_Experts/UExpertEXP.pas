{ 02/04/2016 21:45:26 (GMT+2:00) > [escriou3 on JWST162_HE] checked in \\(Checked out to 192.168.1.117)  }
{ 08/02/2016 23:17:15 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/01/2016 23:10:02 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.43)  }
{ 09/09/2013 21:39:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/09/2012 23:53:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2012 00:17:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/07/2012 00:03:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/05/2010 22:02:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2003 13:23:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include directives.pas}
unit UExpertEXP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, StdCtrls, data.Db,
  HeCtn, CtnHecExp50Lib, Grids, dbgridsVert, dbGridVertPlus,UMESSAGES,CtnDBTools,
  DBCtrls, CtnHecAdr50Lib, IniManager, FIBDataSet, pFIBDataSet, Vcl.DBGrids,
  ctnQuestor_masterLib;

type
  TExpertEXP = class(TAexpert)
    EXP: TCtnHECEXP50;
    SetEXP: TCtnDataSet;
    SEXP: TDataSource;
    Label3: TLabel;
    grEXP: TDBControlGridVert;
    DBText1: TDBText;
    SetEXPIdentObj: TStringField;
    SetEXPIdRecord: TIntegerField;
    SetEXPUsine: TStringField;
    SetEXPIdAdresse: TIntegerField;
    SetEXPIdPaiement: TIntegerField;
    SetEXPExperimentateur: TStringField;
    SetEXPIdUsage: TIntegerField;
    Label1: TLabel;
    LookADR: TCtnHECADR50;
    SetADR: TCtnDataSet;
    SetADRIdAdresse: TIntegerField;
    SetADRIdRecord: TIntegerField;
    SetADRDenomination: TStringField;
    SetADRTitre: TStringField;
    SetADRNom: TStringField;
    SetADRPrenom: TStringField;
    SetADRInfoAdresse: TMemoField;
    SetADRCodePostal: TStringField;
    SetADRCodeRegion: TStringField;
    SetADRCommune: TStringField;
    SetADRPays: TStringField;
    SetADRTelephone: TStringField;
    SetADRTelecopie: TStringField;
    SetADREMail: TStringField;
    SetADRClassement: TStringField;
    SetADRCategories: TMemoField;
    SetADRCodeInsee: TIntegerField;
    ADR: TCtnHECADR50;
    tbGestionEnquete: TTabSheet;
    pnGestionEnquete: TPanel;
    grEnqueteQuestor: TDBControlGridVert;
    setQuestor_ParObs: TCtnDataSet;
    sQuestor_ParObs: TDataSource;
    Panel4: TPanel;
    Label2: TLabel;
    DBText3: TDBText;
    MQuestor_ParObs: TMasterCtnQuestor_ParObs;
    procedure btn_okClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure grEXPCloseUp(Sender: TObject; FieldName: String);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées}
    FCodeRegion:string;
		FIdAuteur : integer;
		function getCodeRegion: string;
    function getIdAuteur: integer;
  public
    ExpDataset : TFibDataset;
    ExpObj : TCtnHECEXP50;
    { Déclarations publiques}
     Property CodeRegion : string read getCodeRegion write fCodeRegion;
     property IdAuteur : integer read getIdAuteur write fIdAuteur;
  end;


implementation

{$R *.DFM}

uses
 CtnSysTools, UMADLookup,
 uMadLogin,
 ctnconsts,ObjetsStatutLib,constantes;


procedure TExpertEXP.btn_okClick(Sender: TObject);
Var
 st:string;

begin
  if ((exp.IdAdresse=0) and (UpperCase(application.Name)='QUESTOR')) then
     begin
       showmessage('L''adresse doit être renseignée');
       SendMessage(Application.MainForm.Handle,WM_ToDetForm,ExPertAdr,ExPertAdr);
       modalResult := mrNone;
       exit;
		 end;

	EXP.Store;

	if (UpperCase(application.Name)='QUESTOR') then
      begin
        MQuestor_ParObs.IdentObjEx := EXP.IdentObj;
        MQuestor_ParObs.IdentObjPar := '00000000';
        MQuestor_ParObs.StoreWithoutMasterSource;
	    end;

  //Cas où on est dans Hector
	if (UpperCase(application.Name)='HECTOR') then
  if ExpDataset <> nil then
     begin
      if ExpDataset.Active then
         begin
             ExpDataset.Transaction.Active;
             ExpDataset.Insert;
             EXP.TransferToDataSet(ExpDataset);
         end;

      if ExpObj <> nil then
         begin
           EXPObj.IdentObj := EXP.IdentObj;
           EXPObj.Load;
         end;
     end;
  inherited;
end;


procedure TExpertEXP.Button1Click(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,1);
  inherited;
end;


procedure TExpertEXP.grEXPCloseUp(Sender: TObject; FieldName: String);
begin
	inherited;
  if (AnsiComparetext (FieldName,'IdAdresse') = 0) then
     begin   //Actualise chp adresse
       if EXP.IDPaiement = 0 then
          EXP.IdPaiement := Exp.IdAdresse;
       if EXP.Experimentateur='' then
          begin
            LOOKADR.IdAdresse := EXP.IdAdresse;
            LOOKADR.LOAD;
            EXP.Experimentateur := LookADR.Nom+' '+LookAdr.Prenom+' '+LookAdr.Commune;
            EXP.CodeRegion :=FCoderegion;
          end;
          SetEXP.Refresh;
     end
   else
   if (AnsiComparetext (FieldName,'IdPaiement') = 0) then
      begin   //Actualise chp adresse indemnité
        if EXP.IDAdresse = 0 then
           begin
             EXP.IdAdresse:=Exp.IdPaiement;
             if (EXP.CodeRegion='') then
                EXP.CodeRegion :=FCoderegion;
           end;
      end;
  btn_ok.Enabled:=((exp.CodeRegion<>'') and (exp.IdAdresse<>0)); //champs obligatoires ...
  btn_neste.Enabled := (UpperCase(application.name)='QUESTOR');
end;


procedure TExpertEXP.FormShow(Sender: TObject);
begin
	inherited;
	EXP.IdentObj := PadChRightStr(IntToStr(CreateIdCtnObject(Exp)),'0',8);
 	EXP.IdentObj := CreateUniqueID8Digit;

	EXP.CodeRegion := CodeRegion;
	EXP.IdAuteur := IdAuteur;
	EXP.IdTypeAcces := idTypeAccesGroupe;
end;


function TExpertEXP.getCodeRegion: string;
begin
  if fCodeRegion = '' then
     if uMadLogin.MADLogin <> nil then
        fCoderegion := MADLogin.CodeRegion;
  result:=FCodeRegion;
end;

function TExpertEXP.getIdAuteur: integer;
begin
  if fIdAuteur=0  then
     if uMadLogin.MADLogin <> nil then
        fIdAuteur := uMadLogin.MADLogin.IdUtilisateur;
  Result := fIdAuteur;
end;

end.
