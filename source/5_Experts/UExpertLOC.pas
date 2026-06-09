{ 24/05/2016 22:28:48 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 07/04/2015 22:32:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.46)  }
{ 21/01/2015 23:07:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 08/12/2014 00:01:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 07/12/2014 15:56:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.34)  }
{ 28/04/2014 16:44:45 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 18/08/2013 16:18:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 06/08/2013 23:06:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 19/07/2013 14:35:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 03/07/2013 22:41:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.39)  }
{ 26/08/2012 21:42:05 (GMT+2:00) > [escriou2] checked in   }
{ 24/08/2012 22:58:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2012 22:58:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2012 18:19:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/04/2005 14:46:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{$include directives.pas}
unit UExpertLOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Grids,UMessages,
  dbgridsVert, dbGridVertPlus, Db, HeCtn, CtnHecLoc50Lib,
  StdCtrls, Mask,DBCtrls, CtnDbCtrls, CtnHecIpr50Lib, CtnHecBib50Lib,
  CtnHecPar50lib,CtnDBTools,
  CtnHecExp50Lib, DictiosCtrls, IniManager, DragDropListBox, CtnHecIoc50Lib,
  Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TExpertLOC = class(TAexpert)
    Label16: TLabel;
    grInfo: TDBControlGridVert;
    SetLOC: TCtnDataSet;
    SLOC: TDataSource;
    Nom: TLabel;
    SetLOCIdentObj: TStringField;
    SetLOCIdInformation: TIntegerField;
    SetLOCIdObjLoc: TIntegerField;
    SetLOCIdRecord: TIntegerField;
    SetLOCDateCreation: TDateField;
    SetLOCDateModification: TDateField;
    SetLOCIdProprietaire: TIntegerField;
    SetLOCProprietaire: TStringField;
    SetLOCIdLocalisation: TIntegerField;
    SetLOCDescription: TStringField;
    SetLOCIdAuteur: TIntegerField;
    SetLOCIdObjLigne: TWordField;
    SetLOCIdObjColonne: TWordField;
    SetLOCIdObjBloc: TWordField;
    SetLOCIdObjFacteur: TWordField;
    SetLOCIdObjNiveau: TWordField;
    SetLOCIdObjPlacette: TWordField;
    SetLOCIdObjIndividu: TWordField;
    SetLOCIdObjOrgane: TIntegerField;
    LOCTmp: TCtnHecloc50;
    TSLOCEXP: TTabSheet;
    TypeInfoEXP: TDBDicComboBox;
    DescriptionINfoEXP: TDBEdit;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    GrInfoLocalisation: TDBControlGridVert;
    SetLOCInternet: TBooleanField;
    newPageDepart: TTabSheet;
    rgOptionsCreation: TRadioGroup;
    newChoixInfosProtocole: TTabSheet;
    Label5: TLabel;
    Label6: TLabel;
    btnAjouterInfo: TBitBtn;
    btnRetirerInfo: TBitBtn;
    ListeInfosSouhaitees: TListBox;
    MIOC: TMasterCtnHECIOC50;
    ListeIOC: TCtnObjectList;
    IOC: TCtnHECIOC50;
    ListeInfosDisponibles: TListBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    newParametres2: TTabSheet;
    listeInfosSouhaitees2: TListBox;
    DBControlGrid1: TDBControlGrid;
    LLOCTmp: TCtnObjectList;
    MLOC: TMasterCtnHecloc50;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure grInfoRowExit(Sender: TObject);
    procedure grInfoCloseUp(Sender: TObject; FieldName: String);
    procedure TypeInfoEXPChange(Sender: TObject);
    procedure btnAjouterInfoClick(Sender: TObject);
    procedure btnRetirerInfoClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure grInfoKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure DescriptionINfoEXPChange(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure grInfoCellClick(Column: TColumn);
    procedure rgOptionsCreationClick(Sender: TObject);
  protected
    procedure InterpreteMessage(Wparam,Lparam:Longint); override;
  private
    { Déclarations privées}
    PageSpe:Integer;
    FNomEssai:String;
    FNomProprietaire: String;
    function GetidMaster: String;
    procedure SetIdentObj(aLoc:TCustCtnHECLOC50=nil);//Remplit les infos de l'obj passé en paramètre
    procedure RecupereListeInfosProtocole;
    procedure CompleteListeLoc(aLoc : TCustCtnHecLoc50);
    procedure PopulateListeLoc;
    procedure PopulateListeLocCondtionsTraitement;
    procedure Btns;override;
    function  etatValidation: String;
    function CreeNouveauCtnobj(Idinfo:longint): TCustCtnHecLoc50;
  public
     {Déclarations publiques}
     LOCLocal  : TCustCtnHecLOC50;
  end;



implementation

{$R *.DFM}
uses
  Constantes,Informations,Dictios,IDDictios,uMadLOC,uMadExp,
  UMAD,CtnHecToc50Lib,
  UMadLogin;

const
   Separateur='===>';


procedure TExpertLOC.FormCreate(Sender: TObject);
var
 i:Integer;

begin
  inherited;
  for i:=0 to Pc.PageCount-1 do
    pc.pages[i].tabVisible:=false;
end;



procedure TExpertLOC.FormShow(Sender: TObject);
begin {champs remplis automatiquement}
  ConfirmCancel := false;
  inherited;
  LocTmp.CreateColumns (grInfo.Columns,false);

  if pc.activePage=newPageDepart then
     btn_neste.Enabled:=TRUE;//Première page.
end;

function TExpertLOC.GetidMaster: String;
begin
  Result := MadLoc.IdMasterLOC;
end;

//Loctmp : Objet par défaut. 01.03.2012
procedure TExpertLoc.SetIdentObj(aLOC:TCustCtnHECLOC50=nil);
var
 idInfo:integer;

begin
    if (not assigned(aLOC) and  (rgOptionsCreation.ItemIndex=0)) then //nb : Option de création du 1er onglet
        begin
          aLOC := TCustCtnHECLOC50(LLocTMP.ObjectItems[0]);
          if not assigned(aloc) then
              begin //Attention : si On a ajouté une liste il n'y a rien au départ par défaut dans le ctnObjet LocTmp.
                aLOC := LLOCTmp.CreateAndAddCtnobject as TcustCtnHecLOC50;
                aLOC.DateCreation := now;
                aLOC.DateModification := now;
                aLOC.IdAuteur := MadLogin.Param.IdUtilisateur;
                aLOC.IdObjLoc := CreateIdCtnObject (LOCLocal); //sert à l'autoincrement
                aLOC.IdRecord := aLOC.IdobjLoc;
                IdInfo := LocLocal.IdInformation;
                aLOC.IdInformation := IDInfo;
                Nom.Caption := LOCTmp.IdentObj; //Label
                aLOC.CreateColumns (grInfo.Columns,false);
                if IdInfo <> 0 then
                   aLOC.IdInformation := IdInfo;
              end;
       end;

  aloc.DateCreation := now;
  aloc.DateModification := now;
  aloc.IdObjLoc := CreateIdCtnObject (LOCLocal); //sert à l'autoincrement
  aloc.IdRecord := aloc.IdobjLoc;
  aloc.IdAuteur := MadLogin.Param.IdUtilisateur;

  //1er CAS=>INFOS ESSAIS
  if (LOCLocal.CtnMasterSource is TCustCtnHECBIB50) then
     begin
       if aloc.IdInformation= IDInfoIndemnites then
          aLOC.IdProprietaire := IdPropEssai;

       if aLOC.IdProprietaire = 0 then
          begin
            if (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc <> '') and
               (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc<> TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj) then
              aLOC.IdProprietaire := IdPropParcelle
            else
              aLOC.IdProprietaire := IdPropEssai;
          end;

      if (aLOC.IdProprietaire = idPropParcelle) then
          begin
             if (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx = '') or
                (TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc = '') then
                begin
                  aLOC.IdProprietaire := IdPropEssai;
                  aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj;  //16.04.2012
                end
              else
                begin
                  aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjParc;
                 // aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj;  //16.04.2012

                  aLOC.Proprietaire:= TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).Parcelle;
             end;
            Nom.Caption := aLOC.proprietaire;
          end
        else
       if aLOC.IdProprietaire = idPropExploitation then
          begin
            if TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx = '' then
               aLOC.IdProprietaire := IdPropEssai
             else
               begin
                 aLOC.IdentObj := TCustCtnHECBIB50(LOCLocal.CtnMasterSource).IdentObjEx;
                 aLOC.IDProprietaire := IdPropExploitation;
                 aLOC.proprietaire :='Exploitation '+aLOC.Identobj;
                 aLOC.Idlocalisation := IdExploitation ;
                 Label2.Caption := aLOC.proprietaire;
                 Nom.Caption := aLOC.proprietaire;
               end;
          end
        else
       if aLOC.IdProprietaire = idPropProtocole then
          begin
            if TCustCtnHECTOC50 (LOCLocal.CtnMasterSource).IdentObj = '' then
               aLOC.IdProprietaire := IdPropEssai
             else
               begin
                 aLOC.IdentObj := TCustCtnHECBIB50(LOCLocal.CtnMasterSource).IdentObjToc;
                 aLOC.IDProprietaire := IdPropProtocole;
                 aLOC.proprietaire :='Protocole '+aLOC.Identobj;
                 aLOC.Idlocalisation := IdEssai ;
                 Label2.Caption := aLOC.proprietaire;
                 Nom.Caption := aLOC.proprietaire;
               end;
          end
            else
              begin
                aLOC.IdentObj := TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObj;
                aLOC.Proprietaire:='Essai '+Copy(aLOC.IdentObj,3,5);
                Nom.Caption := aLOC.proprietaire;
              end;
     end
   else
  //2e cas=>INFOS PARCELLES
  if (LOCLocal.CtnMasterSource is TCustCtnHECPAR50) then
     begin
       aLOC.IdentObj := TCustCtnHECPAR50(LOCLocal.CtnMasterSource).IdentObjPar;
       aLOC.IDProprietaire := IdPropParcelle;
       aLOC.proprietaire :=(LOCLocal.CtnMasterSource as TCustCtnHECPAR50).nom;
       Nom.Caption := aLOC.proprietaire;
       grInfo.ColumnReadOnly['idproprietaire'] := true;
       grInfo.ColumnReadOnly['proprietaire'] := true;
     end
   else
  //3e cas=>INFOS Protocole Base protocole
  if (LOCLocal.CtnMasterSource is TCustCtnHECTOC50) then
     begin
       aLOC.IdentObj := TCustCtnHECTOC50(LOCLocal.CtnMasterSource).IdentObj;
       aLOC.IDProprietaire := idPropProtocole;
       aLOC.proprietaire :=(LOCLocal.CtnMasterSource as TCustCtnHECTOC50).TypeEssai;
       Nom.Caption := aLOC.proprietaire;
       grInfo.ColumnReadOnly['idproprietaire'] := true;
       grInfo.ColumnReadOnly['proprietaire'] := true;
     end
   else
   //4e cas=>INFOS EXPLOITATION
   if (LOCLocal.CtnMasterSource is TCustCtnHECEXP50) then
     begin
       aLOC.IdentObj := TCustCtnHECEXP50(LOCLocal.CtnMasterSource).IdentObj;
       aLOC.IDProprietaire := IdPropExploitation;
       aLOC.proprietaire :='Exploitation '+(LOCLocal.CtnMasterSource AS TCustCtnHECEXP50).Experimentateur;
       aLOC.Idlocalisation:=IdExploitation ;
       Label2.Caption := aLOC.proprietaire;
       grInfo.ColumnReadOnly['idproprietaire'] := true;
       grInfo.ColumnReadOnly['proprietaire'] := true;
     end;
end;


procedure TExpertLOC.Btns;
begin
//  application.ProcessMessages;
  if PC.activepage.pageIndex=PC.pageCount-1 then
     Btn_Neste.Enabled := false
  else
     Btn_Neste.Enabled := true;
   Btn_Forrige.enabled := (PC.ActivePage<>newPageDepart);
end;


//Poste effectivement les modifs à la fin de l'expert.
procedure TExpertLOC.btn_forrigeClick(Sender: TObject);
begin
  if pc.ActivePage=newPageDepart then exit;

 if ((pc.activePage=newChoixInfosProtocole) and (rgOptionsCreation.ItemIndex=1)) then
     begin
       pc.activePage:=newPageDepart;
     end
   else
     inherited;
 btns;
end;

procedure TExpertLOC.btn_okClick(Sender: TObject);
begin
  if rgOptionsCreation.ItemIndex=2 then
     PopulateListeLocCondtionsTraitement;

(*
  if rgOptionsCreation.ItemIndex=0 then
     LOCTmp.Store
   else
     LLOCTmp.Store;
*)
   MLOC.Store;

  LOCLocal.CtnParentList.CtnMaster.Modified := true;
  LOCLocal.CtnParentList.CtnMaster.load;

  if Getidmaster ='PAR' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle {WpRefreshInformationsParcelle},0)
   else
  if Getidmaster ='TOC' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReInitInformationsProtocole{WpRefreshInformationsProtocole},0)
   else
  if Getidmaster ='PAREXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReinitInformationsParcelle {WpRefreshInformationsParcelle},0)
   else
  if Getidmaster ='EXP' then
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReInitInformationsExploitation{WpRefreshInformationsExploitation},0)
   else
     SendMessage(Application.mainForm.Handle,WM_UPDATETREEVIEW,WpReInitInformations {WpRefreshInformations},0);
 inherited;
end;

procedure TExpertLOC.DescriptionINfoEXPChange(Sender: TObject);
begin
  inherited;
  btn_ok.Enabled:=(etatValidation='');
end;

//Message avant le onShow.
procedure TExpertLOC.InterpreteMessage(Wparam,Lparam:Longint);
var
 aux:TCustCtnHecLOC50;

begin
  if (LOCLocal.CtnMasterSource is TCustCtnHECEXP50) then
      begin
          Pc.ActivePage := TSLOCEXP;
          //-- Il faut instancier l'objet qui est dans une liste llocTemp.
    //     GeidMaster:='EXP';
         aux := LocTmp.CtnParentList.CreateAndAddCtnObject As TCustCtnHecLOC50;  //CustomCtnObject
(*
         aux.DateCreation := now;
         aux.DateModification := now;
         aux.IdObjLoc := CreateIdCtnObject (LOCLocal); //sert à l'autoincrement
         aux.IdRecord := aux.IdobjLoc;
         aux.IdAuteur := MadLogin.Param.IdUtilisateur;
*)
         SetIdentObj(aux);
         btn_neste.Enabled:=false;
         btn_forrige.Enabled:=false;
      end
  else
  if (LOCLocal.CtnMasterSource is TCustCtnHECBIB50) then
      begin
          Pc.ActivePage := NewPageDepart; //Ajt 03.03.2012 possibilité d'infos protocole
    //      FidMaster:='ESS';
      end
    else
  if (LOCLocal.CtnMasterSource is TCustCtnHECTOC50) then
      begin
//         FidMaster:='TOC';
				 Pc.Activepage := TSParametres;
         btn_neste.Enabled:=false;
         btn_forrige.Enabled:=false;
         aux := LocTmp.CtnParentList.CreateAndAddCtnObject As TCustCtnHecLOC50;  //CustomCtnObject
(*
         aux.DateCreation := now;
         aux.DateModification := now;
         aux.IdObjLoc := CreateIdCtnObject (LOCLocal); //sert à l'autoincrement
         aux.IdRecord := aux.IdobjLoc;
         aux.IdAuteur := MadLogin.Param.IdUtilisateur;
*)
         SetIdentObj(aux);
         btn_neste.Enabled:=false;
         btn_forrige.Enabled:=false;
     end
    else
  if (LOCLocal.CtnMasterSource is TCustCtnHECPAR50) then
      begin
//         FidMaster:='PAR';
				 Pc.Activepage := TSParametres;   //parcelle seule
         btn_neste.Enabled:=false;
         btn_forrige.Enabled:=false;
         aux := LocTmp.CtnParentList.CreateAndAddCtnObject As TCustCtnHecLOC50;  //CustomCtnObject
(*
         aux.DateCreation := now;
         aux.DateModification := now;
         aux.IdObjLoc := CreateIdCtnObject (LOCLocal); //sert à l'autoincrement
         aux.IdRecord := aux.IdobjLoc;
         aux.IdAuteur := MadLogin.Param.IdUtilisateur;
*)
         SetIdentObj(aux);
         btn_neste.Enabled:=false;
         btn_forrige.Enabled:=false;
     end;
   PCChange(pc);//05.04.2012 : Met directement les valeurs par défaut de la grille
end;

//ancien code avec 1 seule info
procedure TExpertLOC.grInfoRowExit(Sender: TObject);
VAR
   aux:TCustctnHecLOC50;

begin
  inherited;

  //#688 04.04.2012 cas d'une seule info.
  try
    aux := TCustctnHecLOC50(llocTmp.ObjectItems[0]);
  except
   aux:=nil;
  end;

  if not assigned(aux) then
     begin
       Btn_Neste.enabled := false;
       Btn_OK.Enabled := false;
       exit;
     end;


  //Si les infos sont attachées à BIB : plusieurs étapes
  if (LOCLocal.CtnMasterSource is TCustCtnHECBIB50) then
  begin
     Btn_Forrige.Enabled := true;
      if ((LOCTmp.IdInformation <> 0) and (LOCTmp.IdProprietaire <> 0)) then
      begin
          Btn_OK.Enabled := true;
          if (pc.ActivePage=TSParametres) then
          Btn_Neste.Enabled := true;
      end
       else  begin {Direct}
            Btn_Neste.enabled := false;
            Btn_OK.Enabled := false;
        end;
  end
    else //Une seule information => attention : LocTmp est vide
     begin
       Btn_Forrige.Enabled := false;
       if aux.IdInformation<>0 then
       Btn_OK.Enabled := true;
       if aux.IdInformation<>0 then
       Btn_OK.Enabled := true;
     end;
end;

procedure TExpertLOC.grInfoCellClick(Column: TColumn);
begin
  if (AnsiCompareText(column.FieldName,'IdProprietaire') = 0) then
  begin
    if (GetidMaster='PAREXP') then
    begin
       column.ReadOnly:=TRUE;
       abort;
       exit;
    end;
  end;
  inherited;
  btn_ok.Enabled:=(etatValidation='');
end;

procedure TExpertLOC.grInfoCloseUp(Sender: TObject; FieldName: String);
var
   aux:TCustctnHecLOC50;

begin
  inherited;
  if AnsiCompareText (FieldName,'IdLocalisation') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);
       LocTmp.CreateColumns (grInfoLocalisation.Columns,false);
     end
   else
  if AnsiCompareText (FieldName,'IdInformation') = 0 then
     begin
       if Sender is TDBDicComboBox then
          TDBDicComboBox(Sender).UpdateData(Sender);

       if (LOCLocal.CtnMasterSource is TCustCtnHECBIB50) then
           begin
              aux := TCustctnHecLOC50(llocTmp.ObjectItems[0]);
             if aux.IdInformation= IDInfoIndemnites then
                begin
                  SetIdentObj(aux);
                end;
           end;

       LocTmp.CreateColumns (grInfoLocalisation.Columns,false);
     end
   else
  if (AnsiCompareText (FieldName,'IdProprietaire') = 0) then
     begin
       if Sender is TDBDicComboBox then
           TDBDicComboBox(Sender).UpdateData(Sender);
       LocTmp.CreateColumns (grInfo.Columns,false);
       LocTmp.CreateColumns (grInfoLocalisation.Columns,false);
       case LOCTmp.IdProprietaire of
         idPropEssai : MADLoc.IdMasterLOC := 'BIB';
         idPropParcelle : MADLoc.IdMasterLOC := 'PAR';
         idPropProtocole : MADLoc.IdMasterLOC := 'TOC';
         idPropExploitation : MADLoc.IdMasterLOC := 'EXP';
       end;
       SetIdentObj; //crée l'objet seul
     end;

    btn_ok.Enabled:=(etatValidation='');
end;


procedure TExpertLOC.grInfoKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  //192.168.188.20
  btn_ok.Enabled:=(etatValidation='');

end;

//Ajt #688 - 10.04.2012  Validation dans le cas d'une seule info
function TExpertLOC.etatValidation:String;//renvoie vide si on peut valider
var
   aLOC:TCustCtnHECLOC50;

begin
    result:='';
    aLOC := TCustCtnHECLOC50(LLocTMP.ObjectItems[0]);
    try
      if grInfo.DataSource.DataSet.isEmpty then
      begin //Ne doit pas se produire laissé par précaution.
         result:='Aucune information. Commencer par saisir la première ligne en haut';
         exit;
      end;
      //if (aLoc.IdLocalisation=0) then result:=result+#$D#$A+'Saisir la localisation';  //Pas obligatoire dans la version 6.75r
      if (aLoc.IdObjLoc=0) then
          result :=result+#$D#$A+'Saisir la localisation';
      if (aloc.idInformation=0) then
          result:='Saisir le type d''information';
      if (aloc.idProprietaire=0) then
          result:=result+#$D#$A+'Saisir le propriétaire';
    except
      result:='Saisir le propriétaire.';
    end;
end;
//Fin Ajt #688 - 10.04.2012

procedure TExpertLOC.TypeInfoEXPChange(Sender: TObject);
begin
  inherited;
   if setLoc.State in [dsEdit,dsInsert] then
     setLoc.Post;

  if (LocTmp.IdInformation = 0) then
     Btn_OK.enabled:=false
    else
     btn_OK.Enabled:=true;
end;

//Ajouts 29.02.2012 RedMine #577 - Création groupée d'informations Nouvelle fonctionalité
procedure TExpertLOC.btnAjouterInfoClick(Sender: TObject);
var
  i:Integer;
  Element: string;
//  LocalisationSouhaitee:TstringList;

begin
//   LocalisationSouhaitee:=TstringList.Create;
   if ListeInfosDisponibles.Items.Count = 0 then exit;
   for i := 0 to ListeInfosDisponibles.Items.count-1 do
     if ListeInfosDisponibles.selected[i] then
        begin
          Element := ListeInfosDisponibles.Items[i];
          //Element := Concat(LocalisationSouhaitee.text,'===>',ListeInfosDisponibles.Items[i]);
          if ListeInfosSouhaitees.Items.IndexOf(element) = -1 then
             ListeInfosSouhaitees.Items.ADD(element);
        end;
   btn_Neste.Enabled:=(listeInfosSouhaitees.Items.Count>0);
   btn_ok.Enabled:=false;
end;


procedure TExpertLOC.btnRetirerInfoClick(Sender: TObject);
var
 i:Integer;

begin
  if ListeInfosSouhaitees.Items.Count=0 then exit;
  for i := ListeInfosSouhaitees.Items.count-1 downto 0 do
   if ListeInfosSouhaitees.selected[i] then
      ListeInfosSouhaitees.Items.delete(i);
      btn_Neste.Enabled:=(listeInfosSouhaitees.Items.Count>0);
      btn_ok.Enabled:=false;
end;

//01.02.2012 = prend les informations du protocole (pas toutes les informations possibles)
procedure TExpertLOC.RecupereListeInfosProtocole;
var
  ls:TstringList;

begin
  ListeInfosSouhaitees.Items.Clear;
   //On a appelé la fenêtre depuis le treeView noeud "essai"
   MIOC.CtnMasterSource := MAD.BIB;
   MIOC.CtnMasterFields := 'Identobjtoc';
   MIOC.IdProtocole := MAD.BIB.IdProtocole; //Clé du protocole

  //MIOC.Identobj:=MAD.BIB.IdentObj; //de type 0123$$#
  MIOC.LOAD;

  Ls := TStringList.Create;
  try
    MIOC.AsStringList(Ls);
    ListeInfosDisponibles.Items:=Ls;
  finally
    Ls.Free;
  end;
end;

procedure TExpertLOC.rgOptionsCreationClick(Sender: TObject);
begin
  inherited;
  if rgOptionsCreation.ItemIndex = 0 then
     begin
       btn_Neste.Enabled:=true;
       btn_ok.Enabled:=false;
     end
   else
  if rgOptionsCreation.ItemIndex =2 then
     begin
      btn_Neste.Enabled:=false;
      btn_ok.Enabled:=true;
     end
  else
     begin
       btn_Neste.Enabled:=true;
       btn_ok.Enabled:=false;
     end;
end;

procedure TExpertLOC.BitBtn1Click(Sender: TObject);
begin
  inherited;
  ListeInfosSouhaitees.Clear;
  ListeInfosSouhaitees.Items.AddStrings(ListeInfosDisponibles.Items);
  btn_Neste.Enabled:=(listeInfosSouhaitees.Items.Count>0);
  btn_ok.Enabled:=false;
end;

procedure TExpertLOC.BitBtn2Click(Sender: TObject);
begin
  inherited;
  ListeInfosSouhaitees.Clear;
  btn_Neste.Enabled:=(listeInfosSouhaitees.Items.Count>0);
  btn_ok.Enabled:=false;
end;

//Pour une seule info
procedure TExpertLOC.PCChange(Sender: TObject);
begin
  inherited;
  //Ajt 05.04.2012
  if (pc.ActivePage=TSParametres) then
      begin
        grInfo.SelectedField := grInfo.DataSource.DataSet.FieldByName('IdProprietaire');
      end;
   //Fin Ajt 05.04.2012
  if (pc.ActivePage=newParametres2) then
      btn_ok.Enabled:=true;
end;

function TExpertLOC.CreeNouveauCtnObj(Idinfo:longint): TCustCtnHecLoc50;
begin
//  LOCTmp.IdObjLoc := CreateIdCtnObject (LOCLocal);
  // Result := LOCLocal.CtnParentList.CreateAndAddCtnObject As TCustCtnHecLOC50;  //CustomCtnObject
  result := LLOCTmp.CreateAndAddCtnobject as TcustCtnHecLOC50;
  result.CreateColumns (grInfo.Columns,false);
  Result.DateCreation := now;
  result.DateModification := now;
  result.IdAuteur := MadLogin.Param.IdUtilisateur;
  result.IdObjLoc := CreateIdCtnObject (LOCLocal); //a voir
  result.IdRecord := result.IdobjLoc;
  if (IdInfo > 0) then
     result.IdInformation:=IdInfo;
  SetIdentObj(result); //Met les autres infos : idProprietaire,identObj,proprietaire,idLocalisation.
  CompleteListeLoc(Result);
end;

//Procédure complétant les informations créées en groupe à partir du protocole
procedure TExpertLOC.PopulateListeLoc;
var
  Newobj:TCustCtnHecLOC50;
  aux,info,proprio:String;
  i,p,IdProp,idInformation:integer;
  idmaster:string;

begin
  if ListeInfosSouhaitees2.Items.Count<=0 then exit;

  for i:=0 to ListeInfosSouhaitees2.count-1 do
  begin
    aux:=trim(ListeInfosSouhaitees2.Items[i]);
    p:=pos('=',aux);
    proprio:=copy(aux,1,p-1);
    p:=pos('>',aux);
    info:=Copy(aux,p+1,255);
       //------------------------
//   Idlocalisation:=Dictionnaires.LibelleToID (idDic[diDicLocalisationMesure],proprio,'');  //OK
   IdProp:=Dictionnaires.LibelleToID (idDic[diDicProprietaireMesure],proprio,'');  //OK
   IdInformation :=Dictionnaires.LibelleToID (idDic[diDicTypeInformation],info,'');
      //------------------------
   NewObj := CreeNouveauCtnobj(IdInformation);
   Newobj.IdInformation:=IdInformation;
   NewObj.IdLocalisation:=idEssai;
   newObj.IdProprietaire := IdProp;
   NewObj.CreateColumns (grInfo.Columns,false);
   Newobj.IdAuteur := MadLogin.Param.IdUtilisateur;
       //NewObj.Proprietaire : Contient le nom de la parcelle, de l'essai...

   CompleteListeLoc(NewObj);

      if NewObj.IdProprietaire = 0 then
         NewObj.IdProprietaire := IdPropParcelle;

   end; //for i:=0 to ListeInfosSouhaitees2.count-1 do
end;

procedure TExpertLOC.CompleteListeLoc(aLoc : TCustCtnHecLoc50);
begin
      //suppléments infos Azote : ajoute 3 objets automatiquement
  if aLoc.Idinformation = IDInfoInterReliquatAzote then
     begin
        with CreeNouveauCtnObj(IdInfoMesureReliquat) do
        begin
          IdInformation :=IdInfoMesureReliquat;
          IdProprietaire := aLoc.IdProprietaire;
          IdLocalisation := aLoc.IdLocalisation; // idEssai;
          IdObjLoc := aLoc.IdObjLoc;
          Description := 'Interprétation bilan azote';
          IdAuteur := MadLogin.Param.IdUtilisateur;
        end;
        with CreeNouveauCtnObj(IdInfoReliquatAzote) do
        begin
          IdInformation := IdInfoReliquatAzote;
          IdProprietaire := aLoc.IdProprietaire;
          IdLocalisation := aLoc.IdLocalisation; // idEssai;
          IdObjLoc := aLoc.IdObjLoc;
          Description := 'Interprétation bilan azote';
          IdAuteur := MadLogin.Param.IdUtilisateur;
        end;
        with CreeNouveauCtnobj(IdInfoRensReliquat) do
        begin
          IdInformation :=IdInfoRensReliquat;
          IdProprietaire := aLoc.IdProprietaire;
          IdLocalisation := aLoc.IdLocalisation; // idEssai;
          IdObjLoc := aLoc.IdObjLoc;
          Description := 'Interprétation bilan azote';
          IdAuteur := MadLogin.Param.IdUtilisateur;
        end;
      end;

      //suppléments infos Bilan hydrique : ajoute 1 objets irrigation automatiquement
  if aLoc.Idinformation = IDInfoInfoMeteo then
     begin
        with CreeNouveauCtnObj(IDInfoIrrigation) do
        begin
          IdInformation :=IDInfoIrrigation;
          IdProprietaire := aLoc.IdProprietaire;
          IdLocalisation := aLoc.IdLocalisation; // idEssai;
          IdObjLoc := aLoc.IdObjLoc;
          Description := 'Irrigation bilan hydrique';
          IdAuteur := MadLogin.Param.IdUtilisateur;
        end;
     end;

end;


procedure TExpertLOC.PopulateListeLocCondtionsTraitement;
var
  Newobj:TcustCtnHecLOC50;
  i,k ,idInformation:integer;

begin
  Mad.Ess.LoadAll;
  for k := 1 to Mad.Ess.Description.FacteursControles do
    for i:=Mad.ESS.Description.NombreNiveauxFacteur[k] downto 1 do
    begin
     IdInformation := IDInfoConditionTraitement;

     NewObj:=CreeNouveauCtnobj(IdInformation);

     newObj.Identobj := Mad.Ess.Identobj;
     Newobj.IdInformation:=IdInformation;
     newObj.IdProprietaire := idPropEssai;
     newObj.Proprietaire:='Essai '+Copy(Mad.Ess.IdentObj,3,5);
     Newobj.IdAuteur := MadLogin.Param.IdUtilisateur;
     NewObj.IdLocalisation:=idNiveau;
     newObj.IdObjFacteur := Mad.Ess.FactEnCours;
     newObj.IdObjNiveau := i;

  //   NewObj.CreateColumns (grInfo.Columns,false);
         //NewObj.Proprietaire : Contient le nom de la parcelle, de l'essai...
     newObj.Description := 'Objet '+intToStr(i);

    end;
end;

procedure TExpertLOC.btn_nesteClick(Sender: TObject);
begin
  // inherited;
  if (pc.ActivePage=TSLOCEXP) then
     begin
       btn_neste.Enabled:=false;
       btn_forrige.Enabled:=false;
       pcChange(pc); //05.04.2012
       exit;
     end;

  if (rgOptionsCreation.ItemIndex=0) then //Créer une seule information
     begin
       //Option de départ fenêtre originelle
       if (pc.activePage=newPageDepart) then
					pc.activePage:=TSParametres;
       if (pc.activePage=TSParametres) then //Essais etc
          begin
            CreeNouveauCtnobj(LOCLocal.IdInformation);
            pcChange(pc); //05.04.2012
            btn_neste.Enabled:=false;
            btn_forrige.Enabled:=(loclocal.CtnParentList.CtnMaster is TctnHecBIB50);
            setidentObj(loctmp);
            exit;
          end;
     end
    else
  if (rgOptionsCreation.ItemIndex=1) then
     begin //Création multiple à partir du protocole.
       if (pc.activePage=newPageDepart) then
          pc.activePage:=newChoixInfosProtocole
        else
       if (pc.activePage=newChoixInfosProtocole) then
          pc.ActivePage:=newParametres2;
     end
    else
  if (rgOptionsCreation.ItemIndex=2) then
      begin //Création multiple de condition de traitement.

      end;

  if (pc.ActivePage = newChoixInfosProtocole) then
     begin
       //  LocTmp.ctnParentList:=LLOC;  désabled 3Mars
       RecupereListeInfosProtocole;
       btn_forrige.Enabled:=true;
       btn_Neste.Enabled:=(listeInfosSouhaitees.Items.Count>0);
       btn_ok.Enabled:=false;
       exit;
     end
   else
  if (pc.ActivePage=newParametres2) then
      begin
        ListeInfosSouhaitees2.Clear;
        ListeInfosSouhaitees2.Items.AddStrings(ListeInfosSouhaitees.items);
        //crée les objets LOC
        PopulateListeLoc; //Lance la création à partir de la liste.
        if LLOCTmp.Count>0 then
           btn_ok.Enabled := true;
      end
    else
  if (pc.ActivePage=TSParametres) then
      begin //Ancien départ. RéinitialiserLocTmp.
        LocTmp.CtnParentList.Clear;
        PopulateListeLoc; //Lance la création à partir de la liste.
      end;
   Btns;
end;




end.

