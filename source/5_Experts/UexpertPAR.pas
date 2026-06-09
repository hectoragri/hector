{ 11/12/2013 22:58:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 09/09/2013 21:40:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2013 00:05:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/06/2013 00:15:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/06/2013 22:59:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/06/2013 23:26:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 23:51:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/07/2010 17:49:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 13/06/2010 00:43:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2003 13:22:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 18:21:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:22:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UexpertPAR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnHecPar50lib, Grids, dbgridsVert, dbGridVertPlus, CtnHecExp50Lib,CtnHecIAR50Lib,
  DBCtrls, StdCtrls,CtnDBTools, IniManager, uFrrameGoogleMap;

type
  TExpertPAR = class(TAexpert)
    Gr: TDBControlGridVert;
    PAR: TCtnHECPAR50;
    setPAR: TCtnDataSet;
    SPar: TDataSource;
    chez: TLabel;
    DBText1: TDBText;
    setPARIdentObjEx: TStringField;
    setPARIdObj: TWordField;
    setPARIdRecord: TIntegerField;
    setPARCleDate: TDateField;
    setPARNom: TStringField;
    setPARIdTopologie: TIntegerField;
    setPARCadastre: TStringField;
    setPARDescription: TStringField;
    setPARCommune: TStringField;
    setPARSurface: TFloatField;
    setPARIdOrientation: TIntegerField;
    setPARIdPente: TIntegerField;
    setPARProfondeurSol: TIntegerField;
    setPARProfondeurArable: TIntegerField;
    setPARReserveUtile: TIntegerField;
    setPARAnnee: TStringField;
    setPARLatitude: TFloatField;
    setPARLongitude: TFloatField;
    setPARCodeInsee: TStringField;
    setPARAltitude: TFloatField;
    setPARIdStationPluvio: TIntegerField;
    setPARIdStationEtp: TIntegerField;
    setPARIdOrdre: TIntegerField;
    setPARIdTypedeSol: TIntegerField;
    setPARIdUsage: TIntegerField;
    TSGoogleMap: TTabSheet;
    frmGoogleMap: TframeGoogleMap;
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure PCChange(Sender: TObject);
    procedure GrCloseUp(Sender: TObject; FieldName: string);
    procedure btn_nesteClick(Sender: TObject);
  PROTECTED
    Procedure InterpreteMessage(Wparam,Lparam:Longint);Override;
  private
    { Déclarations privées}
    FIdentObjEx: String;
    FNumParcelleIAR : Integer;
    FIarTmp : TCtnHECIAR50;
		FUsageQuestor: Integer;
		FIdAuteur : Integer;
		function getIdAuteur: integer;
    function getIdentObjPAREnqueteSite(br:string): string;
    procedure AdapteGrilleAffichee(AGridColumns : TCollection);//faire une méthode virtuelle
    function isHector : Boolean;
    procedure ChargeGoogleMap;
  public
		{ Déclarations publiques}
    commune : ansistring;
    codeinsee : string;
		Property IdentObjEx:string read FIdentObjEx write FidentObjEx;
		Property NumParcelleIAR : Integer read FNumParcelleIAR write FNumParcelleIAR;
		Property IARTmp : TCtnHECIAR50 read FIARtmp write FIarTmp;
		Property UsageQuestor : Integer read FUsageQuestor write FUsageQuestor;
		Property IdAuteur : integer read getIdAuteur write FIdAuteur;
  end;


implementation

{$R *.DFM}

 uses
   uMadLookup,CtnSysTools,
	 CtnCommunesLib,UMadLogin, Constantes;

procedure TExpertPAR.InterpreteMessage(Wparam,Lparam:Longint);
begin
  if Lparam <> 0 then Par.IdentObjPar := string(LParam);
  if WParam <> 0 then Par.Load;
end;

//Adaptation Questor ou on a moins d'infos à renseigner
procedure TExpertPAR.adapteGrilleAffichee(AGridColumns: TCollection);
var
  ACol : TColumn;
  i : Integer;
  S : AnsiString;

begin
  //Etape 1 : Il faut lancer avant le OnShow.
  with AGridColumns as DbGridsVert.TDBGridColumns do
   begin
     BeginUpdate;
     try
       for i := Count-1  downto 0 do
        begin
          ACol := Items [i];
          ACol.Visible := false;
        end;
  //Etape 2 : Visualize les champs spécifiques
        for i := Count-1 downto 0 do
         begin
          ACol := Items [i];
          with ACol do
           begin
             if AnsiCompareText (FieldName,'IDENTOBJEX') = 0 then
              begin
                ReadOnly := true;
                Visible := true;
              end else
              if AnsiCompareText (FieldName,'IDENTOBJPAR') = 0 then
               begin
                 ReadOnly := true;
                 Visible := true;
               end else
              if AnsiCompareText (FieldName,'ANNEE') = 0 then
               begin
                 Visible := true;
               end else
              if AnsiCompareText (FieldName,'NOM') = 0 then
               begin
                 Visible := true;
               end else
              if AnsiCompareText (FieldName,'DESCRIPTION') = 0 then
               begin
                 Visible := true;
               end else
              if AnsiCompareText (FieldName,'CODEINSEE') = 0 then
               begin
               Visible := false;
               end else
              if AnsiCompareText (FieldName,'COMMUNE') = 0 then
               begin
                 Visible := false;
               end else
              if AnsiCompareText (FieldName,'IDTYPEDESOL') = 0 then
               begin
                 Visible := true;
               end else
              if AnsiCompareText (FieldName,'IDUSAGE') = 0 then
               begin
                 Visible := false;
               end else
              if AnsiCompareText (FieldName,'SURFACE') = 0 then
               begin
                 Visible := true;
               end;
           end;
      end;

      for i := Count-1  downto 0 do
       begin
         ACol := Items [i];
         S := ACol.FieldName;
         ACol.FieldName := '';
         ACol.FieldName := S;
       end;
     finally
       EndUpdate;
     end;
   end;
end;


procedure TExpertPAR.btn_nesteClick(Sender: TObject);
begin
  inherited;
  ChargeGoogleMap;
end;

procedure TExpertPAR.btn_okClick(Sender: TObject);
var
  OkObj:TCustCtnHecPAR50;

begin
  frmGoogleMap.ChangeLatLongParcelle(setPar);
  sendMessage(self.Handle,WM_NEXTDLGCTL,0,0);
  Gr.EndEdit;
	if ishector then
      begin
			 okObj := IARTmp.CtnList.CreateAndInsertCtnObject(0) As TcustCtnHecPAR50;
			 PAR.IdObj := OkObj.IdObj;
			 OkObj.copyContentFrom(PAR);  //Objet sur la fiche
			 OkObj.modified:=TRUE;
			 IARTmp.StoreWithoutMasterSource;
      end
   else
     begin
			 okObj := IARTmp.CtnList.CreateAndAddCtnObject As TcustCtnHecPAR50;
       PAR.IdObj := OkObj.IdObj;
			 OkObj.copyContentFrom(PAR);  //Objet sur la fiche
       OkObj.modified:=TRUE;
			 IARTmp.CtnMasterSource.StoreWithoutMasterSource;
     end;
   inherited;
end;


procedure TExpertPAR.ChargeGoogleMap;
begin
  frmGoogleMap.ChargeGoogleMap(setPar,par.Latitude,
                               par.Longitude,
                               13,
                               par.Commune,
                               par.CodeInsee,
                               par.Nom);

end;

function TExpertPAR.isHector: Boolean;
begin
	 result:=(upperCase(Application.Title)= 'HECTOR');
end;


procedure TExpertPAR.PCChange(Sender: TObject);
begin
  inherited;
(*
  if PC.ActivePage = TSGoogleMap then
     begin
       ChargeGoogleMap;
     end;
*)
end;

procedure TExpertPAR.FormCreate(Sender: TObject);
begin
  inherited;
  if not isHector then
     adapteGrilleAffichee(gr.Columns);
end;


procedure TExpertPAR.FormDestroy(Sender: TObject);
begin
  FIarTmp:=nil;
  inherited;
end;


procedure TExpertPAR.FormShow(Sender: TObject);
Var
  st : string;
  objCommune : TCtnCommunes;

begin
  inherited;
	if codeinsee <> '' then
     begin
        objCommune := TCtnCommunes.CreateWithDataset(self);
				try
          objCommune.CodeInsee :=StrToInt(codeinsee);
          objCommune.Load;
          PAR.IdStationPluvio := objCommune.idStation_pluvio;
          PAR.IdStationEtp := objCommune.idStation_etp;
        finally
          objCommune.Free;
        end;
     end;

	IARTmp.IdentObj := IdentObjEx;
	//IARTmp.Load;
	IARTmp.NumParcelle := IARTmp.NumParcelle+1;


  if isHector then
		 begin
			 PAR.IdentObjEx := self.IdentObjEx;
			 if (codeinsee <> '') then
				begin
					PAR.commune := Commune;
					PAR.CodeInsee := CodeInsee;
        end;
			 PAR.nom := 'Parcelle '+IntTostr(IARTmp.NumParcelle);
			 PAR.IdUsage := IdUsageExperimentateur;
     end
     else //Questor.
			begin
				PAR.identObjex := self.IdentObjEx;
        gr.Columns.ColByName('commune').Visible := false;
        Par.nom := IntTostr(IARTmp.NumParcelle)+'- ';
        Par.Commune := Commune;
				Par.CodeInsee := CodeInsee;
				Par.IdUsage := UsageQuestor; //Doit être renseigné au lancement
			end;

  // Creation du code parcelle unique
  repeat
//    st := IntToStr(CreateIdCtnObject(Par));
    st := CreateUniqueID8Digit;
    st := getIdentObjPAREnqueteSite(st);
    st := CompleteCodeHuitLettres(st);
    Par.IdentobjPar := st;
  until not Madlookup.GetPARExist(st);
  if par.Annee='' then
     Par.annee := YearToString(Now);
  Par.cledate := now;
	Par.ReserveUtile := 150;
	PAR.IdAuteur := IdAuteur;
	PAR.IdTypeAcces := idTypeAccesGroupe;
end;


//Numérotation spéciale: commence par 'P' pour enquête-site.
function TExpertPAR.getIdentObjPAREnqueteSite (br:string):string;
begin
   result := br;
end;


procedure TExpertPAR.GrCloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if (PAR.CodeInsee <> '') and (par.commune <> '') then
     Btn_Neste.Enabled := true
   else
     Btn_Neste.Enabled := false;

end;

function TExpertPAR.getIdAuteur: integer;
begin
	if fIdAuteur=0  then
		 if uMadLogin.MADLogin <> nil then
				fIdAuteur := uMadLogin.MADLogin.IdUtilisateur;
  Result := fIdAuteur;
end;


end.
