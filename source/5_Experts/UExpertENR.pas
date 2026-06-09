{ 14/03/2014 13:01:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 06/05/2013 20:11:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/06/2004 17:44:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/05/2002 18:22:10 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
{$include directives.pas}
unit UExpertENR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, Db, Grids, dbgridsVert, dbGridVertPlus, HeCtn, CtnHecDnr50Lib,
  CtnHecENR50Lib, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, IniManager,
  Vcl.StdCtrls, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.DBCtrls;

type
  TExpertENR = class(TAexpert)
    ENR: TCtnHECENR50;
    DNR: TCtnHECDNR50;
    LDNR: TCtnObjectList;
    setENR: TCtnDataSet;
    sENR: TDataSource;
    gr: TDBControlGridVert;
    SDNR: TDataSource;
    setDNR: TCtnDataSet;
    Label1: TLabel;
    TBDNR: TTabSheet;
    Panel2: TPanel;
    NAVIG: TDBNavigator;
    Gr2: TDBControlGrid;
    procedure btn_okClick(Sender: TObject);
    procedure grCloseUp(Sender: TObject; FieldName: String);
    procedure FormCreate(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure Gr2CloseUp(Sender: TObject; FieldName: string);
  private
    { Déclarations privées }
    function existeDoublonsPotentiels:String; //Renvoie vide si ok
  public
    { Déclarations publiques }
  end;


implementation

uses
  CtnConsts,CtnDBTools,IdDictios,Dictios,UMADENR,DictiosCtrls,uMadLookUp;

{$R *.DFM}

procedure TExpertENR.btn_okClick(Sender: TObject);
var
 idDico : longint;
 idElement : LongInt;

begin
  inherited;
  //----------------------------------------------------------------------------

  if  (existeDoublonsPotentiels<>'') then
  begin
     if (messagedlg( 'Attention : ce nom existe déjà dans la base. Valider quand même?',mtConfirmation,[mbOK,mbNo],0)<>mrOk) then
     begin
        Modalresult:=mrNone;
        Exit;
     end;
  end;

  //----------------------------------------------------------------------------

  setENR.post;
  IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicTypeAmendement],ENR.IdTypeAmendement,stAliasHector_base);
  // vérification si l'engrais existe déjà dans le dictionnaire
  idElement := Dictionnaires.LibelleToID(idDico,ENR.Nom,'');
  if idElement <> 0 then
     ENR.IdAmendement := idElement;
  ENR.IdAmendement := Dictios.CreateNewItem (IdDico,ENR.IdAmendement,ENR.Nom,'',ENR.IdUnite,idDic[didicSocietePhyto],ENR.IdSociete,0,true);
  TransactionActive (MADENR.BENR.Transaction);
  ENR.Store;

  MADENR.BENR.Insert;
  ENR.TransferToDataset (MADENR.BENR);

end;


// les caractéristiques DNR sont facultatives
procedure TExpertENR.grCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if (ENR.IdTypeAmendement <> 0) and (ENR.Nom <> '') then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;
     Btn_neste.Enabled:=btn_OK.Enabled;
end;


procedure TExpertENR.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  gr2.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;


procedure TExpertENR.FormCreate(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;


procedure TExpertENR.Gr2CloseUp(Sender: TObject; FieldName: string);
begin
 inherited;
(*
 if UpperCase(FieldName) = 'IDELEMENT' then
     FillIdUnite (Sender,setENR);
*)
end;

//------------------------------------------------------------------------------

function TExpertENR.existeDoublonsPotentiels: String;
var
  st:string;

begin
  st := trim(upperCase(Enr.Nom));
  if madLookup.GetENRExistforNom(st) then
     result := st
   else
     result := '';
end;

end.
