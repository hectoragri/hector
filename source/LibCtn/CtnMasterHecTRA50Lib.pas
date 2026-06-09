{ 17/01/2011 23:08:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 12/09/2006 16:14:58 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 01/06/2004 17:44:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnMasterHecTRA50Lib;

interface
uses
  SysUtils,Classes,
{$ifndef Android}
  Informations,
  WPToolsInterface,
{$else}
{$endif}
  HeCtn;

type
  TMasterCtnHECTRA50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value : String);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
{$else}
{$endif}
  public
    procedure DoReport (Report : TComponent); override;
  end;

procedure Register;

implementation

uses
  CtnConsts,
  IDDictios,
  Dictios,
  Constantes,
{$ifndef Android}
  CtnSysTools,
  CtnHECLOC50Lib,
{$else}
{$endif}
  CtnHecTra50Lib,
  CtnHecenn50Lib,
  CtnHecPro50Lib,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnMasterHecEnn50Lib,
  CtnMasterHecPro50Lib;

procedure TMasterCtnHECTRA50.Doreport(Report:TComponent);
var
  AuxListe : TStringList;//pour stocker temporairement
{$ifdef UseWpTools}
  tabulation:TTabCollection;
{$endif}
  i,j:integer;
  Ligne1,Ligne2:String;
  AuxTra : TCustCtnhecTRA50;//Simple Ptr
  AuxMENN : TMasterCtnHecENN50;//Ptr
  AuxMPRO : TMasterCtnHecPRO50;//Ptr
  AuxEnn : TCustCtnHecENN50;//Ptr
  AuxPRO : TCustCtnHecPRO50;//Ptr
  NbCols : Integer;
  //
  MaxPRO : Integer;
  MaxENN : Integer;

begin
{$ifdef UseWpTools}
 AuxListe := TStringList.Create;
 AuxListe.Clear;
 MaxPRo:=0;
 MaxEnn:=0;
 if not LoadResult then exit;
  Nbcols:=self.CountElement;  //ou countelement si fiche existe pas???
  if (CtnMasterSource is TCustCtnHecLoc50) then
  (CtnMasterSource as TCustctnHecLOC50).DoReport(Report);
  With (Report as TAfficheur),Dictionnaires do
  Begin
  Tabulation:=TTabCollection.create;

  With Tabulation do
  begin
     InsertTAB(3,Tkleft);
     For i:=1 TO NbCols-1  Do
     InsertTab(3+4.5*i,TKLeft); //but:Faire des tabulations pour colonnes
  End;
  EcritTabulation(Tabulation); //pose des taquets
  sautLigne;
  EcritBordure(65);
  //Etape I : Affichage des objets TRA
     With auxListe Do
     Begin
         Add('Traitement T');
         Add('Matériel');
         add('Date');
         add('Heure');
         add('Stade Betteraves');
         add('Température');
         add('Vent');
         add('Nébulosité');
         add('Humidité du Sol');
         add('Hygrométrie');
        //----------
       FOR i:=0 TO NbCols-1 DO  //NbCols=CountDetails
       Begin
        AuxTra:=(ObjectItems[i] as TCustCtnHecTra50);
        AuxMPRO:=AuxTra.Produits;
        AuxMEnn:=AuxTra.Ennemis;
        //-----------
        If AuxMpro.CountElement>MaxPRO then MaxPRO:=AuxMpro.CountElement;
        If AuxMenn.CountElement>MaxENN then MaxENN:=AuxMENN.CountElement;
        //-----------
        strings[0]:=Strings[0]+TAB+'Trt '+intToStr(i);
        Strings[1]:=Strings[1]+TAB+AuxTra.AttributeByName('IdMateriel').AsDictioItem;
        Strings[2]:=Strings[2]+TAB+DateToDateString ('dd/mm',AuxTRA.DateRealisation);
        Strings[3]:=Strings[3]+TAB+TimeToTimeString ('hh:mm',AuxTRA.Heure);
        Strings[4]:=Strings[4]+TAB+ AuxTra.AttributeByName('IdStadeBetterave').AsDictioItem;
        Strings[5]:=Strings[5]+TAB+ValeurForm (0,AuxTRA.Temperature)+'°C';
        Strings[6]:=Strings[6]+TAB+AuxTra.AttributeByName ('idvent').AsDictioItem;
        Strings[7]:=Strings[7]+TAB+AuxTra.AttributeByName('IdNebulosite').AsDictioItem;
        Strings[8]:=Strings[8]+TAB+AuxTra.AttributeByName('IdHumidite').AsDictioItem;
        Strings[9]:=Strings[9]+TAB+AuxTra.AttributeByName('IdHygrometrie').AsDictioItem;
       End;
       //------------
     For i:=0 TO Count-1 Do  //Commence à 1:On laisse de côté T100 T200 (Inutile)
     Ecrit(Strings[i]);
     Clear;
    end;
    SAUTLIGNE;
    SAUTLIGNE;

   //**********************************************************
   //   ETAPE II : Les objets TRA ont des détails PRO et ENN
   //**********************************************************

    For j:=0 To MaxPRO-1 do
    begin
      Ligne1:=TAB;
      For i:=0 to NbCols-1 DO
      With dictionnaires DO
      begin
        AuxTra:=(ObjectItems[i] as TCustCtnHecTra50);  //traitement i
        AuxMPRO:=AuxTra.Produits;  //MasterCtnObject correspondant
        AuxPRO:=(AuxMPRO.ObjectItems[j] as TCustCtnHecPRO50);//Objet j du ie trt
        IF Assigned(AuxPRO) Then
           Begin
             ligne1:=ligne1+
               AuxPro.AttributeByName ('IdProduit').AsDictioItem+
//      IDToLibelle (IDToIdSousDictio (IDDic[DiDicTypeTraitement],AuxPRO.IDTypeProduit,stAliasHector_base),AuxPRO.IDProduit,stAliasHector_base)+
             ValeurForm (2,AuxPRO.Dose)+
               AuxPro.AttributeByName ('idunite').AsDictioItem+tab;
//      IdToLibelle (IDDic[DiDicUniteMesure],AuxPRO.IdUnite,stAliasHector_base)+TAB;
           end
         else  //cas liste plus courte que  MaxPRO=Nb max de produits
           begin
             Ligne1:=Ligne1+TAB;
           end;
      end;
      Ecrit(Ligne1);
    end;
    SAUTLIGNE;
    sautLigne;

    For j:=0 To MaxENN-1 do
    begin
      Ligne1:='Ennemi '+valeurForm(0,j)+TAB;
      Ligne2:='Caractéristiques '+TAB;
      For i:=0 to NbCols-1 DO
     With dictionnaires DO
     begin
      AuxTra:=(ObjectItems[i] as TCustCtnHecTra50);  //traitement i
      AuxMEnn:=AuxTra.Ennemis;  //MasterCtnObject correspondant
      AuxEnn:=(AuxMenn.ObjectItems[j] as TCustCtnHecENN50);//Objet j du ie trt
         IF Assigned(AuxEnn) Then
         Begin
          ligne1:=ligne1+
            AuxEnn.AttributeByName('IDTypeEnnemi').AsDictioItem+TAB;
          Ligne2:=Ligne2+
            AuxEnn.AttributeByName('IDStade').AsDictioItem +
            ValeurForm (2,AuxEnn.Infestation)+
            AuxEnn.AttributeByName('IDUnite').AsDictioItem+Tab;
         end
       else
         begin //Cas où la liste est < MaxEnn (Long maxi des listes)
            Ligne1:=Ligne1+TAB; //on passe
            Ligne2:=Ligne2+TAB;
         end;
      end;
        Ecrit(Ligne1);
        Ecrit(Ligne2);//puis repart boucle suivte
    end;
    //pas de Inherited
  end;
  AuxListe.Clear;
  AuxListe.Free;
{$endif}
end;

class function TMasterCtnHECTRA50.GetCtnClassID: string;
begin
  Result := '{FEB60CBA-3752-4DEA-8B57-A38CC15C684C}';
end;

{$ifndef android}
function TMasterCtnHECTRA50.GetInternalAsEdiXML: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
  (*
  for I := 0 to self.AttributesCount-1 do
  begin
  	if self.Attributes[i].Name = 'DateRealisation' then
    begin
      result := result + tagStr('DateRealisation', self.Attributes[i].AsString);
      specific := true;
    end;

    if not specific then
	  	Result := Result + TagStr (Attributes[i].FieldInfo.FieldName, Attributes[I].AsString);
  end;
  *)
  result := result + tagStr('DateRealisation', self.AttributeByName('DateRealisation').AsString);
  (*
    result := TagStr('intrant', TagStr('type_intrant',UTF8Encode('Variété'))
    														+TagStr('nom_intrant',UTF8Encode(sNomVariete))
                                +TagStr('dateSemis', UTF8Encode(self.AttributeByName('dateRealisation').AsString)));
    result := TagStr('type_intervention', 'Traitement')+result;
  *)
end;
{$endif}

procedure TMasterCtnHecTRA50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecTra50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


constructor TMasterCtnHECTRA50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TMasterCtnHECTRA50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := true;
   end;
end;

 procedure TMasterCtnHECTRA50.SetIdentobj (value : String);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECTRA50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHECTRA50]);
  except
  end;
{$ifndef Android}
  RegisterInformationForm(IDInfoConditionTraitement,nil,tfGrand,'',TMasterCtnHECTRA50);
{$else}
{$endif}
finalization
{$ifndef Android}
  UnRegisterInformationForm (IDInfoConditionTraitement);
{$else}
{$endif}
end.
