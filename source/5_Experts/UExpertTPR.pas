{ 02/12/2016 19:44:35 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 11/04/2014 13:07:08 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 09/06/2013 16:29:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/03/2008 15:46:06 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/08/2007 18:37:33 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 22/11/2004 17:24:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 22/11/2004 15:20:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 01/06/2004 17:44:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/04/2004 15:52:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/03/2004 12:40:50 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 15/02/2002 15:11:19 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 15/02/2002 15:11:07 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{ 15/02/2002 15:10:43 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 15/02/2002 15:10:14 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$include directives.pas}
unit UExpertTPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnConsts,CtnHecTPR50Lib, Grids, dbgridsVert, dbGridVertPlus, IniManager,
  CtnHecUsa50Lib, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.DBCtrls,
  CtnHecMac50Lib;

type
  TExpertTPR = class(TAexpert)
    DBControlGridVert1: TDBControlGridVert;
    TPR: TCtnHECTPR50;
    setTPR: TCtnDataSet;
    sTPR: TDataSource;
    tabMatiereActive: TTabSheet;
    tabUsage: TTabSheet;
    NAVIG: TDBNavigator;
    GR1: TDBControlGrid;
    GR2: TDBControlGrid;
    NAVIG2: TDBNavigator;
    MUSA: TMasterCtnHECUSA50;
    LUSA: TCtnObjectList;
    USA: TCtnHECUSA50;
    setUSA: TCtnDataSet;
    sUSA: TDataSource;
    Panel2: TPanel;
    Panel4: TPanel;
    MMAC: TMasterCtnHECMAC50;
    LMAC: TCtnObjectList;
    MAC: TCtnHECMAC50;
    setMAC: TCtnDataSet;
    SMAC: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure DBControlGridVert1CloseUp(Sender: TObject;
      FieldName: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

uses
  Variants, CtnSysTools,IdDictios,Dictios,CtnDBTools, UMADTPR;

procedure TExpertTPR.FormShow(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
end;

procedure TExpertTPR.btn_okClick(Sender: TObject);
var
 st,libReduit:string;
 IdDico : longint;
 existedeja:boolean;

begin
  sendMessage(self.Handle,WM_NEXTDLGCTL,0,0);
  existedeja:=false;

  libReduit:=trim(TPR.LibelleReduit);

  if (libreduit='') then
  begin
       libreduit:=trim(Dictionnaires.LibelleToLibelleReduit(257,Tpr.NOM,''));
       if libreduit='' then
       begin
          ShowMessage (_('Erreur : Libellé réduit non renseigné.'));
          exit;
       end;
  end;


  if MadTpr.TPR.Locate('nom',VarArrayOf([Tpr.NOM])) then
     begin
       idDico:=Dictionnaires.libelleToId(idDic[didicProduitPhyto],TPR.NOM,stAliasHector_Base);
       ShowMessage (_('Produit déjà existant dans la base TPR.'));
       existedeja:=true;
       if (idDico<>0) then //le dico est à jour.
          exit
        else
       begin //le dictionnaire DIC n'est pas à jour. Ajt 16.03.2012
         MadTpr.TPR.LOAD;
         if (MadTpr.TPR.IDELEMENT=0) then
            begin //Met le Dico à jour
             IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicProduitPhyto],TPR.IdTypeProduit,stAliasHector_Base);
             TPR.IdElement := Dictios.CreateNewItem (IdDico,TPR.IDELEMENT,TPR.Nom,TPR.LibelleReduit,
             TPR.IdUniteUsage,idDic[didicSocietePhyto],TPR.IdDistributeur,0,tpr.VisibleDictionnaire);
             MadTpr.TPR.STORE;
             exit;
            end;

       end;
     end;


  if MadTpr.TPR.Locate('libellereduit',VarArrayOf([Tpr.LIBELLEREDUIT])) then
     begin
       ShowMessage (_('Libellé réduit déjà attribué !'));
       exit;
     end;

  inherited;

  St := intToStr (CreateIdCtnObject(TPR));
  TPR.IdentObj := PadChRightStr(St,'0',8);
  TPR.DateCreation := Date;
  IdDico := Dictionnaires.IDToIdSousDictio (idDic[didicProduitPhyto],TPR.IdTypeProduit,stAliasHector_Base);
  TPR.IdElement := Dictios.CreateNewItem (IdDico,TPR.IDELEMENT,TPR.Nom,TPR.LibelleReduit,
                   TPR.IdUniteUsage,idDic[didicSocietePhyto],TPR.IdDistributeur,0,tpr.VisibleDictionnaire);
  if IdDico = 0 then
     begin
       ShowMessage (_('Le type du produit n''est pas renseigné !'));
       exit;
     end;
  if not Confirme (_('Ce produit est bien un '+Dictionnaires.idToLibelle (idDic[didicProduitPhyto],iddico,'')+' ?')) then
     exit;

  TPR.Modified := true;
  TPR.Store;
  //Mise à jour de la table qui rafraîchit le brform de HECTOR. Pas utile ici.
 { try
     TransactionActive(MADTPR.BTPR.Transaction);
     MADTPR.BTPR.Insert;
     setTPR.TransferToDataset (MADTPR.BTPR);
  except
  end;
 }
  try
    MADTPR.BTPR.close;
    madTPR.BTPR.Open;
    MADTPR.BTPR.locate('IDentOBJ',tpr.Identobj,[]);
  except
  end;

  MADTPR.TPR.IdentObj := TPR.IdentObj;
  MADTPR.TPR.Load;
end;

procedure TExpertTPR.DBControlGridVert1CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if TPR.IdTypeProduit <> 0 then
     Btn_OK.Enabled := true
   else
     Btn_OK.Enabled := false;
     Btn_Neste.Enabled:=Btn_ok.Enabled;
end;

end.
