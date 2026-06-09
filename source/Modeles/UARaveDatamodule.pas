{ 22/11/2011 22:28:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/11/2011 22:12:57 (GMT+1:00) > [escriou2] checked in   }
unit UARaveDatamodule;
 {Module Ancêtre (lettre uA<NomModule>) pour les nouveaux rapports RAVEREPORT 24.11.2011}

interface

uses
  SysUtils, Classes, RpRenderPrinter, RpRenderCanvas,forms,
  RpRenderPreview, RpRender, RpRenderRTF, RpDefine, RpRave,dialogs,
  IdDictios,Dictios, FIBDatabase, pFIBDatabase, DB, FIBDataSet, pFIBDataSet;

type

  TARaveDM = class(TDataModule)
    RvRenderRTF: TRvRenderRTF;
    RvRenderPreview: TRvRenderPreview;
    RvRenderPrinter: TRvRenderPrinter;
    RAPPORT: TRvProject;
  private
     { Déclarations privées }
  protected
     FMasterOne  : TpFibDataSet;//Table-Maître
     Ftransaction:TFIBTransaction;//(à préciser) - Récupérée normalement sur la connection.
     FlisteDatasets : TList; //Liste des requêtes du rapport.
     FReportFile : String;//Fichier .rav avec le modèle de rapport
     FNomRapport : string; //P. ex. RvBIB Doit être précisé dans les descendants
     FrequeteBrForm:string;//requête de la table-maître du browser.
     procedure PlaceRequetes;virtual;//Met les requêtes variables dans les datasets
     procedure SetrequeteBrForm(const Value: String);
     function  GetrequeteBrForm: String; virtual;
     procedure LibelleReduitToLibelle(var Value: String);
     function  GetTextFromID (value : integer;dico:dicIdType): string;
     procedure rafraichitDetails;
     procedure Connecte;Virtual;
     function  showReport:Boolean;virtual;
     property  requeteBrForm:String read GetrequeteBrForm write SetrequeteBrForm;//Requête contenue dans le brForm appelant
  public
    { Déclarations publiques }
    procedure preparerapport(nom:string=''); virtual; //Connecte, met les queries et effectue le reporting
  end;


implementation
{$R *.dfm}
uses
    UMad,
    CtnDbTools,
    CtnConsts,
    SqlTxtRtns,
    rvLDCompiler; //Ajouter le nom de l'unité du browser.


{ TRaveDM }


procedure TARaveDM.Connecte;
var
  i:Integer;
  aux:TpFibDataSet;
begin
      //FNomRapport:=RvADR //a mettre ds la desc
      if assigned(FlisteDatasets) then exit;//déjà connecté
      FlisteDatasets := TList.Create;
      FListeDataSets.Add(FmasterOne);//Table maître tj en premier)

      Ftransaction:=MAD.BBIB.transaction;//A changer : CreateQuery

      for i:=0 to ComponentCount - 1 do
      begin
         if (components[i] is TpFibDataSet) then
         begin
             if (Tpfibdataset(components[i]).Transaction=nil) then
             Tpfibdataset(components[i]).Transaction:=FTransaction;
             if (FlisteDataSets.IndexOf(Components[i])<0) then
             FlisteDatasets.Add(components[i]);
         end;
      end;
      //------ Suite connection ------------------------------------------------
      for i:=0 to FlisteDatasets.Count - 1 do
      begin
           aux:= TpFibDataSet(FlisteDatasets.items[i]);
           if (aux.Database=nil) then
           begin
              CreateQuery ( self,aux,stAliasHector_Base,nil);
              aux.Unidirectional := false; //Le contraire n'est pas gênant pour un rapport
           end;
      end;
end;



procedure TARaveDM.LibelleReduitToLibelle(var Value: String);
begin
  if Dictionnaires<>nil then
  Value := Dictionnaires.LibelleReduitToLibelle (iddic [diDicDelegation],Value,'');
end;

//Instancié dans la descendance : Récupère la requête initiale du BrForm ou place une requête donnée.
function TARaveDM.GetrequeteBrForm: String;
begin
   //Va chercher la requête du browser dans le module de départ.
   //FibBRdataset.selectSql.text;
end;



function TARaveDM.GetTextFromID (value : integer;dico:dicIdType): string;
begin
   if value=0 then
   begin
     result:='NEANT';
     exit;
   end;
 try
    Result:='';
    Result := Dictionnaires.IDToLibelle (IDDic [dico],Value,'')
  Except
    Result:='ERREUR';
  end;
end;

//Met les requêtes dans les datasets. Cas spéciaux : préciser ds la descendance
procedure TARaveDM.PlaceRequetes;
begin
    //Cas général : on prend la requête du browser et rien d'autre de spécial
    if (FMasterOne.SelectSQL.Text<>GetrequeteBrForm) then
        begin
            FMasterOne.Close; //Tablessecondaires
            FMasterOne.SelectSQL.Text:=GetrequeteBrForm; //Source table maître
            FMasterOne.Open; //Tablessecondaires
        end;
end;


//Procédure appelée de l'extérieur.
procedure TARaveDM.preparerapport(nom:string='');
var
  aux:TpFibDataSet;
  i:integer;
begin
       Connecte;//a voir si on met plutôt dans le create
     //  TransactionActive (FTransaction);
       aux:=TpFibDataSet(FListeDataSets.items[0]); //Table-maître
//------------ Partie susceptible de varier ------------------------------------
       PlaceRequetes;
//------------ fin Partie susceptible de varier --------------------------------
    //Secondes. En fait le SQL est déjà placé dans les composants
    for i:=1 to FListeDataSets.Count-1 do
    begin
         aux:=TpFibDataSet(FListeDataSets.items[i]);
         aux.Close;
    end;
    for i:=0 to FListeDataSets.Count-1 do
    begin
         aux:=TpFibDataSet(FListeDataSets.items[i]);
         aux.Open;
    end;

    showReport; //affiche le rapport
   // TransactionCommit(FTransaction); //fini
end;

(*Rafraîchit les tables détails pour affichage rapports maître-détails
  La table-maître est supposée déjà rafaîchie. On commence à 1 car la table
  maître est en première position dans la liste.
  Appelée par évènement du connecteur RaveReport de la table-maître 'onValidateRow'  *)
procedure TARaveDM.rafraichitDetails;
var
  aux:TpFibDataSet;
  i:integer;
begin
    for i:=1 to FListeDataSets.Count-1 do
    begin
         aux:=TpFibDataSet(FListeDataSets.items[i]);
         if aux.DataSource=nil then continue;
         aux.close;
    end;
    for i:=1 to FListeDataSets.Count-1 do
    begin
         aux:=TpFibDataSet(FListeDataSets.items[i]);
         if aux.DataSource=nil then continue;
         aux.Open;
    end;
end;

//Simple mémoire
procedure TARaveDM.SetrequeteBrForm(const Value: String);
begin
  FrequeteBrForm := Value;
end;

//Appelée en dernier. Les tables doivent être connectées et prêtes.
function TARaveDM.showReport: Boolean;
begin
    result:=false;
    if FNomRapport='' then exit;

    if not FmasterOne.Active then
    Fmasterone.Open;

    if (FmasterOne.RecordCount=0) then
    begin
       ShowMessage('Aucune donnée n''est sélectionnée.');
       exit;
    end;
    // else
    //showmessage(intTostr(FmasterOne.RecordCount));
    if Trim(FnomRapport)='' then
    begin
      showmessage('Erreur : Le nom du rapport n''est pas défini.');
      exit;
    end;
    try
       Rapport.Open;
       Rapport.selectReport(FNomRapport,false); //Attention : sort toutes les pages....
       Rapport.ExecuteReport(FNomRapport);
      // Rapport.execute;
       rapport.Close;
       //TransactionCommit(Ftransaction);
    except;
       //TransactionCommit(Ftransaction);
       exit;
    end;
    result:=true;
end;



end.
