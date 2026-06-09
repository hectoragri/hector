{ 01/12/2016 00:08:24 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 20/06/2010 16:05:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 06/03/2006 17:05:38 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 25/05/2005 10:19:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UStockageBilanHydrique;

interface

uses
  classes,Collection;

const
  sdbhETP = 1;
  sdbhP = 2;
  sdbhT = 3;
  sdbhStade = 4;
  sdbhOperation = 5;
  sdbhKc = 6;
  sdbhNombreLigne = 7;
  sdbhIrrigation = 8;
  sdbhRemplissageInitial = 9;
  sdbhSommeTemperature = 10;
  sdbhSommePluviometrie = 11;
  sdbhEauSol = 12;
  sdbhLessivage = 13;
  sdbhSommeLessivage = 14;
  sdbhSommeIrrigation = 15;
  sdbhRU = 16;
  sdbhRFU = 17;
  sdbhRS = 18;
  sdbhETM = 19;
  sdbhETR = 20;
  sdbhStressHydrique = 21;
  sdbhPlancherStressHydrique = 22;
  sdbhSeuilStressHydrique = 23;
  sdbhIrrigationPrevuAgriculteur = 24;
  sdbhMatiereSeche = 25;
  sdbhMatiereSecheJour = 26;
  sdbhPhotoperiode = 27;
  sdbhMatiereSeche_nostress = 28;
  sdbhMatiereSecheJour_nostress = 29;
  sdbhMatiereSecheQuartile1 = 30;
  sdbhMatiereSecheMediane = 31;
  sdbhMatiereSecheQuartile3 = 32;
  sdbhMatiereSecheMin = 33;
  sdbhMatiereSecheMax = 34;
  sdbhTMin = 35;
  sdbhTMax = 36;
  sdbhStressThermique = 37;
  sdbhPlancherStressThermique = 38;
	sdbhSeuilStressThermique = 39;
	sdbhJourDisponible = 40;

const
	stsbhType : array [1..40] of string =
  ('ETP',
   'P',
   'T',
   'STADE',
   'OPERATION',
   'KC',
   'LIGNES',
   'IRRIGATION',
   'INITIAL',
   'SOMMETEMPERATURE',
   'SOMMEPLUVIOMETRIE',
   'EAUSOL',
   'LESSIVAGE',
   'SOMMELESSIVAGE',
   'SOMMEIRRIGATION',
   'RU',
   'RFU',
   'RS',
   'ETM',
   'ETR',
   'STRESSHYDRIQUE',
   'PLANCHERSTRESSHYDRIQUE',
   'SEUILSTRESSHYDRIQUE',
   'IRRIGATIONPREVUAGRICULTEUR',
   'MATIERESECHE',
   'MATIERESECHEJOUR',
   'PHOTOPERIODE',
   'MATIERESECHENNOSTRESS',
   'MATIERESECHEJOURNOSTRESS',
   'MATIERESECHEQUARTILE1',
   'MATIERESECHEMEDIANE',
   'MATIERESECHEQUARTILE3',
   'MATIERESECHEMIN',
   'MATIERESECHEMAX',
   'TMIN',
   'TMAX',
   'STRESSTHERMIQUE',
   'PLANCHERSTRESSTHERMIQUE',
	 'SEUILSTRESSTHERMIQUE',
	 'JOURDISPONIBLE'
   );

Type
  TStockageDonnee = class (TObject)
  private
    fType : integer;
    fvaleur : double;
  public
    constructor Create (AType : integer; AValeur : double);
    property TypeDonnee : integer read fType write ftype;
    property Valeur : double read fvaleur write fvaleur;
    function Filtered (aActiveFilter : boolean; aFilter : integer) :boolean;
  end;

	TStockageDonneeDate = class (TObject)
  private
    fdate : TDateTime;
    fList : TObjectList;
    fActiveFilter : boolean;
    fFilter :integer;
    function GetAsXML : string;
		function GetAstext : string;
		function GetAsJson : string;
		function GetQuinzaine(aDate : TDate) : string;
	public
		constructor Create (ADate : TDateTime);
		destructor destroy; override;
		function Search (aType : integer) : TStockageDonnee; overload;
    function Search (aType : integer; AValeur : double) : TStockageDonnee; overload;
    procedure DetruitDonnee (AType : integer);
		function GetAsText2 (Id : string) : string;
    property DateDonnee : TDatetime read fdate write fdate;
    property AsXML : string read GetAsXML;
		property Astext : string read GetAsText;
		property AsJson : string read GetAsJson;
    property ActiveFilter : boolean read fActiveFilter write fActiveFilter;
    property Filter : integer read fFilter write fFilter;
  end;


  TStockageDonnees = class (TObjectList)
  private
    fStockeCommentaires : boolean;
    fru : double;
    fCommentTitre : TstringList;
    fCommentDate : TstringList;
    fCommentPlante : TstringList;
    fCommentSol : TstringList;
    fCommentPluviometrie : TstringList;
    fCommentEvapotranspiration : TstringList;
    fCommentTemperature : TstringList;
    fCommentConduite : TstringList;
    fCommentEvent : TstringList;
    fCommentPrevision : TstringList;
    fCommentInitialisation : TStringList;
    fCommentDansGraphique : TStringList;
    fCommentCroissance : TStringList;
    fFilter : integer;
    fActiveFilter : boolean;
    procedure DetruitDonnees (ADateDebut,ADateFin : TDateTime; AType : integer);
    function GetAsXML : string;
    function GetAstext : string;
		function GetAsString : string;
		function GetAsJson : string;
		procedure setStockeCommentaires(const Value: boolean);
  public
		constructor Create;
    destructor Destroy; override;
    procedure Reset;
    function ClearCommentaires : boolean;
//    procedure Add (ADonnee : TStockageDonnee); overload;
    procedure Add (ADate : TDateTime; AType : integer; AValeur : double); overload;
    function Valeur (ADate : TDateTime; aType : integer) : double;
    function DateValeur (aType : integer; aValeur : double) : TDateTime;
    function Search (ADate : TDateTime; aType : integer) : TStockageDonnee; overload;
    function Search (aType : integer; AValeur : double) : TStockageDonnee; overload;
    function Search (aDate : TDateTime) : TStockageDonneeDate; overload;
    procedure CalculeValeurCumul (ADateDebut,ADateFin : TDateTime; aType : integer);
    procedure DoSort;
    property StockeCommentaires : boolean read fStockeCommentaires write setStockeCommentaires;
    function GetAstext2 (Id : string) : string;
    property AsXML : string read GetAsXML;
    property AsText : string read GetAsText;
		property AsString : string read getAsString;
		property AsJson : string read GetAsJson;
    property ActiveFilter : boolean read fActiveFilter write fActiveFilter;
    property Filter : integer read fFilter write fFilter;
    property RU : double read fRu write FRu;
//    property CommentaireTitre : TstringList read fCommentTitre write fCommentTitre;
//    property CommentaireDate : TstringList read fCommentDate write fCommentDate;
//    property CommentairePlante : TstringList read fCommentPlante write fCommentPlante;
//    property CommentaireSol : TstringList read fCommentSol write fCommentSol;
//    property CommentairePluviometrie : TstringList read fCommentPluviometrie write fCommentPluviometrie;
//    property CommentaireEvapotranspiration : TstringList read fCommentEvapotranspiration write fCommentEvapotranspiration;
//    property CommentaireTemperature : TstringList read fCommentTemperature write fCommentTemperature;
//    property CommentaireConduite : TstringList read fCommentConduite write fCommentConduite;
//    property CommentaireEvent : TstringList read fCommentEvent write fCommentEvent;
//    property CommentairePrevision : TstringList read fCommentPrevision write fCommentPrevision;
//    property CommentaireInitialisation : TstringList read fCommentInitialisation write fCommentInitialisation;
    property CommentaireDansGraphique : TstringList read fCommentDansGraphique write fCommentDansGraphique;
//    property CommentaireCroissance : TstringList read fCommentCroissance write fCommentCroissance;
    procedure AddCommentaireCroissance (const value : string);
    procedure AddCommentairePlante (const value : string);
    procedure AddCommentairePrevision (const value : string);
    procedure AddCommentaireSol (const value : string);
    procedure AddCommentaireInitialisation (const value : string);
    procedure AddCommentaireDate (const value : string);
    procedure AddCommentaireEvent (const value : string);
    procedure AddCommentairePluviometrie (const value : string);
    procedure AddCommentaireEvapotranspiration (const value : string);
    procedure AddCommentaireTemperature (const value : string);
    procedure AddCommentaireConduite (const value : string);
    procedure AddCommentaireTitre (const value : string);
    procedure AddCommentaireDansGraphique (const value : string);
  end;

implementation

uses
  SysUtils,CtnSysTools,constantes;

constructor TStockageDonnee.Create (AType : integer; AValeur : double);
begin
  inherited create;
  fType := AType;
  fvaleur := AValeur;
end;

function TStockageDonnee.Filtered(aActiveFilter: boolean; aFilter: integer): boolean;
var
  filterArray :array of integer;

begin
  Result := true;
  if not aActiveFilter then
    begin
      result := false;
      exit;
    end;
  if self.fType = aFilter then
     Result := false;
end;

constructor TStockageDonneeDate.Create (ADate : TDateTime);
begin
  inherited create;
  fdate := ADate;
  fList := TObjectList.Create;
  flist.DestroyObjects := true;
end;

destructor TStockageDonneeDate.destroy;
begin
  inherited Destroy;
  flist.Free;
end;

function TStockageDonneeDate.Search (aType : integer) : TStockageDonnee;
var
  i : integer;
  t : TStockageDonnee;

begin
  result := nil;
  for i := 0 to flist.Count -1 do
  begin
    t :=  TStockageDonnee (self.flist.Items[i]);
    with T do
      if (TypeDonnee = aType) then
         begin
           result := t;
           exit;
         end;
  end;
end;

function TStockageDonneeDate.Search (aType : integer; AValeur : double) : TStockageDonnee;
var
  i : integer;
  t : TStockageDonnee;

begin
  result := nil;
  for i := 0 to flist.Count -1 do
  begin
    t :=  TStockageDonnee (self.flist.Items[i]);
    with T do
      if (TypeDonnee = aType) and
         (fvaleur = aValeur) then
         begin
           result := t;
           exit;
         end;
  end;
end;

procedure TStockageDonneeDate.DetruitDonnee (AType : integer);
var
  t : TStockageDonnee;

begin
  t := search(atype);
  if t <> nil then
     flist.FreeObject(t);
end;


constructor TStockageDonnees.Create;
begin
  inherited create;
  DestroyObjects := true;
  fStockeCommentaires := true;
  fCommentTitre := TstringList.Create;
  fCommentDate := TstringList.Create;
  fCommentPlante := TstringList.Create;
  fCommentSol := TstringList.Create;
  fCommentPluviometrie := TstringList.Create;
  fCommentEvapotranspiration := TstringList.Create;
  fCommentTemperature := TstringList.Create;
  fCommentConduite := TstringList.Create;
  fCommentEvent := TstringList.Create;
  fCommentPrevision := TstringList.Create;
  fCommentInitialisation := TStringList.Create;
  fCommentDansGraphique := TStringList.Create;
  fCommentCroissance := TStringList.Create;
end;

destructor TStockageDonnees.Destroy;
begin
  inherited Destroy;
  fCommentTitre.Free;
  fCommentDate.Free;
  fCommentPlante.Free;
  fCommentSol.Free;
  fCommentPluviometrie.Free;
  fCommentEvapotranspiration.Free;
  fCommentTemperature.Free;
  fCommentConduite.Free;
  fCommentEvent.Free;
  fCommentPrevision.Free;
  fCommentInitialisation.Free;
  fCommentDansGraphique.Free;
  fCommentCroissance.Free;
end;

procedure TStockageDonnees.Reset;
begin
  FreeAll;
  fRU := 0;
  ClearCommentaires;
end;

function TStockageDonnees.ClearCommentaires : boolean;
begin
  fCommentTitre.Clear;
  fCommentDate.Clear;
  fCommentPlante.Clear;
  fCommentSol.Clear;
  fCommentPluviometrie.Clear;
  fCommentEvapotranspiration.Clear;
  fCommentTemperature.Clear;
  fCommentConduite.Clear;
  fCommentEvent.Clear;
  fCommentPrevision.Clear;
  fCommentInitialisation.Clear;
  fCommentDansGraphique.Clear;
  fcommentCroissance.Clear;
end;

(*
procedure TStockageDonnees.Add (ADonnee : TStockageDonnee);
begin
  inherited Add (ADonnee);
end;
*)

procedure TStockageDonnees.Add (ADate : TDateTime; AType : integer; AValeur : double);
var
  t : TStockageDonneeDate;
  t2 : TStockageDonnee;

begin
   t := Search (aDate);
   if t = nil then
      begin
        t := TStockageDonneeDate.Create(aDate);
        add(t);
      end;

  if AType in [sdbhKc] then
     t2 := t.Search (aType)
   else
     t2 := nil;

  if t2 <> nil then
     t2.fvaleur := aValeur
   else
     t.flist.Add (TStockageDonnee.Create(AType, AValeur));
end;

function CompareDate(Item1, Item2: Pointer): Integer;
begin
  if trunc(TStockageDonneeDate(item1).DateDonnee) = trunc(TStockageDonneeDate(item2).DateDonnee) then
     result := 0
   else
  if trunc(TStockageDonneeDate(item1).DateDonnee) > trunc(TStockageDonneeDate(item2).DateDonnee) then
     result := 1
   else
     result := -1;
end;

procedure TStockageDonnees.DoSort;
begin
  Sort (CompareDate);
end;

function TStockageDonnees.Valeur (ADate : TDateTime; aType : integer) : double;
var
  t : TStockageDonnee;

begin
  result := 0;
  t := Search (ADate,Atype);
  if t <> nil then
     Result := t.fvaleur;
end;

function TStockageDonnees.DateValeur (aType : integer; aValeur : double) : TDateTime;
var
  t : TStockageDonneeDate;
  t2 : TStockageDonnee;
  i : integer;

begin
  result := 0;

  try
    for i := 0 to count -1 do
    begin
      t := TStockageDonneeDate(items[i]);
      t2 := t.Search (Atype,aValeur);
      if t2 <> nil then
        Result := t.fDate;
    end;
  except
  end;

end;

function TStockageDonnees.Search (aType : integer; AValeur : double) : TStockageDonnee;
var
  i : integer;
  t : TStockageDonneeDate;

begin
  result := nil;
  for i := 0 to Count -1 do
  begin
    t :=  TStockageDonneeDate (self.Items[i]);
    Result := t.Search(aType,aValeur);
    if Result <> nil then
       exit;
  end;
end;

function TStockageDonnees.Search (ADate : TDateTime) : TStockageDonneeDate;
var
  i : integer;
  t : TStockageDonneeDate;

begin
  result := nil;
  for i := 0 to Count -1 do
  begin
    t :=  TStockageDonneeDate (self.Items[i]);
    with T do
      if (trunc(DateDonnee) = trunc(ADate)) then
         begin
           result := t;
           exit;
         end;
  end;
end;

procedure TStockageDonnees.setStockeCommentaires(const Value: boolean);
begin
  fStockeCommentaires := Value;
end;

function TStockageDonnees.Search (ADate : TDateTime; aType : integer) : TStockageDonnee;
var
  t : TStockageDonneeDate;

begin
  result := nil;
  t := Search (ADate);
  if t <> nil then
     Result := t.search(atype);
end;

procedure TStockageDonnees.DetruitDonnees (ADateDebut,ADateFin : TDateTime; AType : integer);
var
  i : integer;
  t : TStockageDonneeDate;

begin
  i := 0;
  repeat
    t := TStockageDonneeDate (self.Items[i]);
    with T do
      if (trunc(DateDonnee) >= trunc(ADateDebut)) and
         (trunc(DateDonnee) <= trunc(ADateFin)) then
         begin
           t.detruitDonnee(aType);
         end;
      inc(i)
  until i >= count;

end;

procedure TStockageDonnees.AddCommentaireConduite(const value: string);
begin
 if fStockeCommentaires then
 fCommentConduite.add(value);
end;

procedure TStockageDonnees.AddCommentaireCroissance(const value: string);
begin
 if fStockeCommentaires then
 fCommentCroissance.add(value);
end;

procedure TStockageDonnees.AddCommentaireDansGraphique(const value: string);
begin
 if fStockeCommentaires then
 fCommentDansGraphique.add(value);
end;

procedure TStockageDonnees.AddCommentaireDate(const value: string);
begin
 if fStockeCommentaires then
 fCommentDate.add(value);
end;

procedure TStockageDonnees.AddCommentaireEvapotranspiration(const value: string);
begin
 if fStockeCommentaires then
 fCommentEvapotranspiration.add(value);
end;

procedure TStockageDonnees.AddCommentaireEvent(const value: string);
begin
 if fStockeCommentaires then
 fCommentEvent.add(value);
end;

procedure TStockageDonnees.AddCommentaireInitialisation(const value: string);
begin
 if fStockeCommentaires then
 fCommentInitialisation.add(value);
end;

procedure TStockageDonnees.AddCommentairePlante(const value: string);
begin
 if fStockeCommentaires then
 fCommentPlante.add(value);
end;

procedure TStockageDonnees.AddCommentairePluviometrie(const value: string);
begin
 if fStockeCommentaires then
 fCommentPluviometrie.add(value);
end;

procedure TStockageDonnees.AddCommentairePrevision(const value: string);
begin
 if fStockeCommentaires then
 fCommentPrevision.add(value);
end;

procedure TStockageDonnees.AddCommentaireSol(const value: string);
begin
 if fStockeCommentaires then
 fCommentSol.add(value);
end;

procedure TStockageDonnees.AddCommentaireTemperature(const value: string);
begin
 if fStockeCommentaires then
 fCommentTemperature.add(value);
end;

procedure TStockageDonnees.AddCommentaireTitre(const value: string);
begin
 if fStockeCommentaires then
 fCommentTitre.add(value);
end;

procedure TStockageDonnees.CalculeValeurCumul (ADateDebut,ADateFin : TDateTime; aType : integer);
var
  i : integer;
  t : TStockageDonnee;

begin

end;


function TStockageDonneeDate.GetAsXML: string;
var
  i : integer;
  t : TStockageDonnee;

begin
  Result := '';
  for i := 0 to flist.Count -1 do
  begin
    t := TStockageDonnee(flist.items[i]);
    if not t.Filtered (ActiveFilter,filter) then
       Result := Result + DateAsXmlTag ('item',self.fdate,['type','valeur'],[stsbhType[t.ftype],ValeurForm(4,t.fvaleur)]);
  end;
end;

function TStockageDonneeDate.GetAsText: string;
var
  i : integer;
  t : TStockageDonnee;

begin
  Result := '';
  for i := 0 to flist.Count -1 do
  begin
    t := TStockageDonnee(flist.items[i]);
    if not t.Filtered (ActiveFilter,filter) then
//       Result := Result + DateAsXmlTag ('item',self.fdate,['type','valeur'],[stsbhType[t.ftype],ValeurForm(4,t.fvaleur)]);
       Result := Result +
       DateToStr(self.fdate)+tab+stsbhType[t.ftype]+tab+ValeurForm(4,t.fvaleur)+crlf;
  end;
end;

function TStockageDonneeDate.GetAsText2 (Id : string) : string;
var
  i : integer;
  t : TStockageDonnee;

begin
  Result := '';
  for i := 0 to flist.Count -1 do
  begin
    t := TStockageDonnee(flist.items[i]);
    if not t.Filtered (ActiveFilter,filter) then
//       Result := Result + DateAsXmlTag ('item',self.fdate,['type','valeur'],[stsbhType[t.ftype],ValeurForm(4,t.fvaleur)]);
       Result := Result +
       Id+Tab+DateToStr(self.fdate)+tab+stsbhType[t.ftype]+tab+ValeurForm(4,t.fvaleur)+crlf;
  end;
end;

function TStockageDonneeDate.GetAsJson: string;
var
  i : integer;
	t : TStockageDonnee;

begin
  Result := '';
	for i := 0 to flist.Count -1 do
  begin
		t := TStockageDonnee(flist.items[i]);
		if not t.Filtered (ActiveFilter,filter) then
			 Result := Result + '{name:"'
			 + DateToStr(self.fdate)+'",'
			 + 'value:"' + ValeurForm(4,t.fvaleur) +'",'
			 + 'quinzaine:"' + GetQuinzaine(self.fdate)
			 +'"},';
	end;
end;

function  TStockageDonneeDate.GetQuinzaine(aDate: TDate): string;
var
 jour : Integer;
 mois : Integer;

begin
	 jour := Str2Int(formatDateTime('dd',aDate));
	 mois := Str2Int(formatDateTime('mm',aDate));
		if jour<=15 then
			Result :=  IntToStr((mois-1)+mois)
		 else
			Result := IntToStr(mois*2);
end;


function TStockageDonnees.GetAsXML: string;
var
  i : integer;
  j : integer;
  t : TStockageDonneeDate;

begin
  Result := '';
  j := 0;
  for i := 0 to Count -1 do
  begin
    t := TStockageDonneeDate(Items[i]);
    t.ActiveFilter := ActiveFilter;
    t.Filter := filter;
    Result := Result + T.AsXML;
    inc (j,t.flist.count);
  end;
  Result := TagStr('items',DateAsXmlTag ('item',0,['type','valeur'],[stsbhType[sdbhNombreLigne],IntToStr(j)])+Result);
end;

function TStockageDonnees.getAsText2 (id : string) : string;
var
  i : integer;
  t : TStockageDonneeDate;

begin
  result := '';
  for i := 0 to Count -1 do
  begin
    t := TStockageDonneeDate(Items[i]);
    t.ActiveFilter := ActiveFilter;
    t.Filter := filter;
    Result := Result + t.GetAsText2 (Id);
  end;
end;

function TStockageDonnees.GetAstext: string;
var
	i : integer;
	t : TStockageDonneeDate;

begin
	Result := '';
	for i := 0 to Count -1 do
	begin
		t := TStockageDonneeDate(Items[i]);
		t.ActiveFilter := ActiveFilter;
		t.Filter := filter;
		Result := Result + T.Astext;
	end;
end;

function TStockageDonnees.GetAsJson: string;
var
	i : integer;
	t : TStockageDonneeDate;

begin
	Result := '';
	for i := 0 to Count -1 do
	begin
		t := TStockageDonneeDate(Items[i]);
		t.ActiveFilter := ActiveFilter;
		t.Filter := filter;
		Result := Result + T.AsJson;
	end;
end;

function TStockageDonnees.GetAsString : string;
begin
	Result := fcommentDate.Text
     + fcommentPlante.text
     + fcommentInitialisation.text
     + fcommentSol.Text
     + fcommentPluviometrie.Text
     + fcommentEvapotranspiration.Text
     + fcommentEvent.Text
     + fcommentConduite.Text
     + fCommentPrevision.Text+
     fCommentCroissance.Text;
end;


end.
