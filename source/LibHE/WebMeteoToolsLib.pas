{ 08/07/2014 12:19:25 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 23/06/2014 16:54:22 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 29/04/2014 00:03:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/12/2013 23:19:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/11/2013 08:20:49 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 29/10/2013 17:58:20 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 28/10/2013 23:33:04 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 192.168.1.28)  }
{ 24/10/2013 00:07:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 03/08/2010 13:55:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/06/2010 20:54:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 27/06/2010 16:34:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 04/01/2007 12:11:31 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/06/2005 16:23:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/06/2005 18:44:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 25/02/2005 15:24:36 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit WebMeteoToolsLib;



interface

uses
	classes,
{$ifndef appliitbservices}
  pFibDataSet,
{$endif}
  Controls;


Function ITBMeteoSomme(station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
Function ITBMeteoSomme(CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
function ITBMeteoDateOccurence(Station : integer; DateDebut : TDate; Formule : string; base, seuil: integer;const aDatabaseName : string=''): double; overload;
function ITBMeteoDateOccurence(Codeinsee : string; DateDebut : TDate; Formule : string; base, seuil: integer;const aDatabaseName : string=''): double; overload;
function ITBMeteoStation (CoordX,CoordY : integer; const Variable : string;const aDatabaseName : string='') : longint; overload;
function ITBMeteoStation (CodeInsee : string; const Variable : string;const aDatabaseName : string='') : longint; overload;
function ITBMeteoStation (Lat,Long : double; const Variable : string;const aDatabaseName : string='') : longint; overload;
function ITBStressHydrique (station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
function ITBStressHydrique (CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;

type
  TWebMeteoTools = class(TObject)
	private
{$ifndef appliitbservices}
		fQuery : TpFibDataset;
    fDatabaseName : string;
{$endif}
    function InternalCalcul(AVariable : Ansistring) : double;
    function InternalValue (station : longint;Codeinsee : Ansistring; annee : longint;Mois: longint;jour : longint; formule : Ansistring): double;
    function InternalSommeValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): double;
    function InternalMoyenneValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): double;
    function InternalTableauValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): Ansistring;
		function InternalformuleValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring): double;
    function InternalNombreOccurence (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; SeuilMin,SeuilMax:longint): longint;
    function InternalDateOccurence (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD : longint; formule : Ansistring; Base,Seuil : double; desc : boolean): double;
    function InternalDateOccurenceDesc (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD : longint; formule : Ansistring; Base,Seuil : double): double;
    function InternalStationMeteo (CoordX,CoordY : integer; const Variable : Ansistring) : longint;
    function InternalStationMeteo2 (Codepostal : Ansistring; const Variable : Ansistring) : longint;
    function InternalStationMeteo3 (Lat,Long : double; const Variable : Ansistring) : longint;
    function InternalMSR (CoordX,CoordY : integer; DateSemis : TDate; SeuilLevee, Base : integer; ValeursLai  : array of double) : double;
    function InternalEauDisponible (Parametres : Ansistring) : Ansistring;
    function InternalMSRInitiale(LambertX, LambertY : double; DateSemis : TDateTime; SeuilLevee, Base : double; ValeursLAI: array of double): double;
    function InternalMSRAsXML(Parametres : Ansistring ): Ansistring;
    function InternalCumulStressHydrique (Parametres : Ansistring) : Ansistring;
    function InternalCumulETP (Parametres : Ansistring) : Ansistring;
    function InternalIndiceStressHydrique (Parametres : Ansistring) : Ansistring;
    function InternalLatitude ( CodeInsee : Ansistring) : double;
    function InternalLongitude ( CodeInsee : Ansistring) : double;
    function InternalPhotoPeriode(Annee, mois, jour : integer; lati, longi: double): double;
  protected
    constructor Create (aDatabaseName : string);
    destructor Destroy;
  end;

implementation

uses
  SysUtils,
  Constantes,
  Windows,Forms,
  CtnConsts,
  CtnSysTools,
  ctndbtools,
  Parser10,
  Registry,
  ConstantesMeteo,
  MeteoToolsClient,
  DB,SunTime;


Function ITBMeteoSomme(station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
var
  anneeD,MoisD,jourD,anneeF,MoisF,jourF  : word;
  s,s2 : string;

begin
  s := 'somme'+InttoStr(station)+DateToStr(DateDebut)+DateToStr(Datefin)+Formule+IntToStr(base);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := 0.0;

  with TWebMeteoTools.Create(aDatabaseName) do
  try
    DecodeDate(DateDebut, anneeD,MoisD,jourD);
    DecodeDate(DateFin, anneeF,MoisF,jourF);
    Result := InternalSommeValue (station,'', anneeD,MoisD,jourD,anneeF,MoisF,jourF, Formule,Base);
    MeteoCache.Values[s] := FloatToStr (Result);
  finally
    Free;
  end;
end;

Function ITBMeteoSomme(CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
var
anneeD,MoisD,jourD,anneeF,MoisF,jourF  : Word;
  s,s2 : string;

begin
  s := 'somme'+codeInsee+DateToStr(DateDebut)+DateToStr(Datefin)+Formule+IntToStr(base);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := 0.0;

  with TWebMeteoTools.Create(aDatabaseName) do
  try
    DecodeDate(DateDebut, anneeD,MoisD,jourD);
    DecodeDate(DateFin, anneeF,MoisF,jourF);
    Result := InternalSommeValue (0,CodeInsee, anneeD,MoisD,jourD,anneeF,MoisF,jourF, Formule,Base);
    MeteoCache.Values[s] := FloatToStr (Result);
  finally
    Free;
  end;
end;

function ITBMeteoDateOccurence(Station : integer; DateDebut : TDate; Formule : string; base, seuil: integer;const aDatabaseName : string=''): double; overload;
var
  anneeD,MoisD,jourD  : Word;
  s,s2 : string;

begin
  s := 'dateoccurence'+InttoStr(station)+DateToStr(DateDebut)+Formule+IntToStr(base)+IntToStr(seuil);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := Datedebut;

  with TWebMeteoTools.Create(aDatabaseName) do
  try
    DecodeDate(DateDebut, anneeD,MoisD,jourD);
    Result := InternalDateOccurence(station,'', anneeD,MoisD,jourD, formule, base,Seuil,false);
    if Result = 0 then exit;
    MeteoCache.Values[s] := FloatToStr(Result);
  finally
    Free;
  end;
end;

function ITBMeteoDateOccurence(Codeinsee : string; DateDebut : TDate; Formule : string; base, seuil: integer;const aDatabaseName : string=''): double; overload;
var
  anneeD,MoisD,jourD  : Word;
  s,s2 : string;

begin
  s := 'dateoccurence'+codeinsee+DateToStr(DateDebut)+Formule+IntToStr(base)+IntToStr(seuil);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := Datedebut;

  with TWebMeteoTools.Create(aDatabaseName) do
  try
    DecodeDate(DateDebut, anneeD,MoisD,jourD);
    Result := InternalDateOccurence(0,CodeInsee, anneeD,MoisD,jourD, formule, base,Seuil,false);
    if Result = 0 then exit;
    MeteoCache.Values[s] := FloatToStr(Result);
  finally
    Free;
  end;
end;

function ITBMeteoStation (CoordX,CoordY : integer; const Variable : string;const aDatabaseName : string='') : longint; overload;
begin
end;

function ITBMeteoStation (CodeInsee : string; const Variable : string;const aDatabaseName : string='') : longint; overload;
var
  s,s2 : string;

begin
  s := 'station'+CodeInsee+Variable;
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToInt(s2);
       exit;
     end;
  Result := 0;

  with TWebMeteoTools.Create(aDatabaseName) do
  try
    Result := InternalStationMeteo2(CodeInsee,Variable);
    if Result = 0 then exit;
    MeteoCache.Values[s] := IntToStr(Result);
  finally
    Free;
  end;
end;

function ITBMeteoStation (Lat,Long : double; const Variable : string;const aDatabaseName : string='') : longint; overload;
begin
end;

function ITBStressHydrique (station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
begin
end;

function ITBStressHydrique (CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const aDatabaseName : string='') : Double; overload;
begin
end;



function ValeurBase (valeur,base : double) : double;
begin
  if Valeur = valeurVide then
     begin
       valeur := ValeurVide;
       Exit;
     end;
  if valeur >= Base then
     Result := valeur-base
   else
     Result := 0;
end;

function IsValeurVide (Valeur : double) : boolean;
begin
  Result := Valeur = valeurVide;
end;

function CumuleValeur (Cumul,Valeur : double) : double;
begin
  if Valeur <> valeurVide then
     Result := Cumul+Valeur
   else
     Result := Cumul;
end;


type
  TParserMeteo = class (TCustomParser)
  private
    FQuery : TDataset;
  protected
    procedure BeforeCalculValue; override;
  public
    constructor Create (AOwner: TComponent); override;
    function InternalCalcul(AVariable : Ansistring) : double;
    function CurrentDate : TDateTime;
  end;

constructor TParserMeteo.Create (AOwner: TComponent);
var
  i : integer;

begin
  inherited create (AOwner);
  for i := 0 to length(VariablesMeteo)-1 do
  begin
    Variable[VariablesMeteo[i]] := 0;
  end;
  Variable[stjour] := 0;
  Variable[stmois] := 0;
  Variable[stannee] := 0;
end;

procedure TParserMeteo.BeforeCalculValue;
var
  i : integer;
  s : Ansistring;
begin
  for i := 0 to length(VariablesMeteo)-1 do
  begin
    s := VariablesMeteo[i];
    if pos (s,UpperCase(Expression)) <> 0 then
       begin
         case StringIndex(s,[stfldINST,stfldINS,stfldTEMP,stfldETP_P]) of
           0..1 :
             begin
               Variable[stfldINST] := InternalCalcul(stfldINST);
               Variable[stfldINS] := InternalCalcul(stfldINS);
             end;
           2 :
             begin
               Variable[stfldTN] := InternalCalcul(stfldTN);
               Variable[stfldTX] := InternalCalcul(stfldTX);
             end;
           3 :
             begin
               Variable[stfldRT] := InternalCalcul(stfldRT);
               Variable[stfldETP] := InternalCalcul(stfldETP);
             end;
         end;
         Variable[s] := InternalCalcul(s);
         if IsValeurVide(Variable[S]) then
            begin
              Expression := IntToStr(valeurVide);
              exit;
            end;
       end;
  end;

//  Variable[stjour] := Query.FieldByName(stjour).AsInteger;
//  Variable[stmois] := 0;
//  Variable[stannee] := 0;
end;

function TParserMeteo.CurrentDate : TDateTime;
begin
  try
    with FQuery do
      Result := EncodeDate (FieldByName(stannee).AsInteger,
                            FieldByName(stmois).AsInteger,
                            FieldByName(stjour).AsInteger);
  except
    Result := 0;
  end;
end;

function TParserMeteo.InternalCalcul(AVariable : Ansistring) : double;
var
  v1,v2 : double;

begin
  try
  case StringIndex(AVariable,[stfldINST,stfldINS,stfldTN,stfldTX,stfldRT,stfldHMN,stfldHMX,
                         stfldETP,stfldFFM,stfldGLOT,stfldTSVM,
                         stfldTEMP,stfldETP_P]) of
    0 :
       begin
         Result := CalculeVariable(stfldINS,FQuery.FieldByName(stfldINS).AsFloat);
       end;
    1..10 :
       begin
         Result := CalculeVariable(AVariable,FQuery.FieldByName(AVariable).AsFloat);
       end;
   11 :
       begin
         v1 := CalculeVariable(stfldTN,FQuery.FieldByName(stfldTN).AsFloat);
         v2 := CalculeVariable(stfldTX,FQuery.FieldByName(stfldTX).AsFloat);
         Result := CalculeTemperatureMoyenne (v1,v2);
       end;
   12 :
       begin
         v1 := CalculeVariable(stfldETP,FQuery.FieldByName(stfldETP).AsFloat);
         V2 := CalculeVariable(stfldRT,FQuery.FieldByName(stfldRT).AsFloat);
         Result := CalculeETP_p(v1,v2);
       end;
  end;
  except
    Result := ValeurVide;
  end;
end;

function GetNomVariables (const formule : Ansistring) : Ansistring;
var
  i : integer;
  selectClause : Ansistring;
  s : Ansistring;

begin
  Result := '';
  s := UpperCase (formule);
  for i := 0 to length(VariablesMeteo)-1 do
  begin
    if pos (VariablesMeteo[i],s) <> 0 then
       begin
         case StringIndex(VariablesMeteo[i],[stfldINST,stfldINS,stfldTEMP,stfldETP_P]) of
           0..1 : selectClause := stfldINS;
           2 : selectClause := stfldTX+' '+stfldTN;
           3 : selectClause := stfldETP+' '+stFldRT;
         else
           SelectClause := VariablesMeteo[i];
         end;

         if Result <> '' then
            Result := Result +' '+Selectclause
          else
            Result := SelectClause;
       end;
  end;

  Result := 'PLUVIO ETP';
end;

function GetSelectClause (const formule : Ansistring) : Ansistring;
var
  i : integer;
  selectClause : Ansistring;
  s : Ansistring;

begin
  Result := '';
  s := UpperCase (formule);
  for i := 0 to length(VariablesMeteo)-1 do
  begin
    if pos (VariablesMeteo[i],s) <> 0 then
       begin
         case StringIndex(VariablesMeteo[i],[stfldINST,stfldINS,stfldTEMP,stfldETP_P]) of
           0..1 : selectClause := stfldINS;
           2 : selectClause := stfldTX+','+stfldTN;
           3 : selectClause := stfldETP+','+stFldRT;
         else
           SelectClause := VariablesMeteo[i];
         end;

         if Result <> '' then
            Result := Result +','+Selectclause
          else
            Result := SelectClause;
       end;
  end;
end;

constructor TWebMeteoTools.Create (aDatabaseName : string);
var
  reg : TRegistry;

begin
  inherited Create;
{$ifndef appliitbservices}
  fQuery := TpFIBDataSet.Create(nil);

  fDatabaseName := aDatabaseName;
  if fDatabaseName = '' then
     begin
       Reg := TRegistry.Create;
       try
         Reg.RootKey := HKEY_CURRENT_USER;
         Reg.OpenKey(stKeySoftware+Application.Title, True);
       try
         fDatabaseName := Reg.ReadString (stAliasDistant);
       except
         fDatabaseName := stAliasHector_base;
       end;
       finally
         reg.Free;
       end;
     end;
  CreateQuery(nil,fQuery,fDatabaseName,nil);
{$endif}
end;

destructor TWebMeteoTools.destroy;
begin
{$ifndef appliitbservices}
  fQuery.Free;
{$endif}
  inherited;
end;

function TWebMeteoTools.InternalCalcul(AVariable : Ansistring) : double;
var
  v1,v2 : double;

begin
{$ifndef appliitbservices}
  case StringIndex(AVariable,[stfldINST,stfldINS,stfldTN,stfldTX,stfldRT,stfldHMN,stfldHMX,
                         stfldETP,stfldFFM,stfldGLOT,stfldTSVM,
                         stfldTEMP,stfldETP_P]) of
    0 :
       begin
         Result := CalculeVariable(stfldINS,FQuery.FieldByName(stfldINS).AsFloat);
       end;
    1..10 :
       begin
         Result := CalculeVariable(AVariable,FQuery.FieldByName(AVariable).AsFloat);
       end;
   11 :
       begin
         v1 := CalculeVariable(stfldTN,FQuery.FieldByName(stfldTN).AsFloat);
         v2 := CalculeVariable(stfldTX,FQuery.FieldByName(stfldTX).AsFloat);
         Result := CalculeTemperatureMoyenne (v1,v2);
       end;
   12 :
       begin
         v1 := CalculeVariable(stfldETP,FQuery.FieldByName(stfldETP).AsFloat);
         V2 := CalculeVariable(stfldRT,FQuery.FieldByName(stfldRT).AsFloat);
         Result := CalculeETP_p(v1,v2);
       end;
  end;
{$endif}
end;

function TWebMeteoTools.InternalValue (station : longint;Codeinsee : Ansistring; annee : longint;Mois: longint;jour : longint; formule : Ansistring): double;
var
  st : Ansistring;
  Parser : TParserMeteo;

begin
  result := 0;
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));

  try
    st := 'select '+Getselectclause (formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and annee='+IntToStr(annee)+
          ' and mois='+IntToStr(mois)+
          ' and jour='+IntToStr(jour);

    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.FQuery := FQuery;
      Parser.Expression := Formule;
      Result := Parser.Value;
    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalSommeValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): double;
var
  st : Ansistring;
  Parser : TParserMeteo;

begin
  result := 0.0;
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;

  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  try
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd))
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.FQuery := FQuery;
      Parser.Expression := Formule;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        Result := CumuleValeur(Result,ValeurBase(Parser.Value,base));
        FQuery.Next;
      end;
    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalMoyenneValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): double;
var
  st : Ansistring;
  Parser : TParserMeteo;
  Nb : integer;

begin
  result := 0.0;
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  try
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd))
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.FQuery := FQuery;
      Parser.Expression := Formule;
      Nb := 0;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        if not IsValeurVide (ValeurBase(Parser.Value,base)) then
          nb := nb+1;
        Result := CumuleValeur(Result,ValeurBase(Parser.Value,base));
        FQuery.Next;
      end;
      if nb <> 0 then
        Result := Result/nb;
    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalTableauValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; Base:longint): Ansistring;
var
  st : Ansistring;
  Parser : TParserMeteo;

begin
  result := '';
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  try
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd))
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st+ 'order by annee,mois,jour';
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.FQuery := FQuery;
      Parser.Expression := Formule;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        Result := Result + DateAsXmlTag (stItem,Parser.CurrentDate,FloatToStr(ValeurBase(Parser.Value,base)));

        FQuery.Next;
      end;
    finally
      Parser.Free;
      Parser := nil;
      result := TagStr(stitems,Result);
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalFormuleValue (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring): double;
var
  st : Ansistring;
  Parser : TParserMeteo;

begin
  result := 0.0;
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  try
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd))
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st+ 'order by annee,mois,jour';
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    Parser.FQuery := FQuery;
    Parser.Expression := formule;
    try
      Parser.FQuery := FQuery;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        Result := CumuleValeur(Result,Parser.Value);
        FQuery.Next;
      end;
    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalDateOccurence (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD : longint; formule : Ansistring; Base,Seuil : double; desc : boolean): double;
var
  st : Ansistring;
  svar : Ansistring;
  selectClause : Ansistring;
  Parser : TParserMeteo;
  Calcul : double;

begin
  result := EncodeDate (AnneeD,Moisd,JourD);
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  Calcul := 0.0;
  try
    if desc then
    begin
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd));
    fQuery.SelectSQL.Text := st+ 'order by annee desc ,mois desc,jour desc';
    end
    else
    begin
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd));
//          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st+ 'order by annee,mois,jour';
    end;

    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.Expression := Formule;
      Parser.FQuery := FQuery;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        Calcul := CumuleValeur(Calcul,ValeurBase(Parser.Value,base));
        if Calcul >= seuil then
           begin
             with FQuery do
               result := EncodeDate (FieldByName (stAnnee).AsInteger,FieldByName (stmois).AsInteger,FieldByName (stjour).AsInteger);
             Break;
           end;
        FQuery.Next;
      end;

    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalDateOccurenceDesc (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD : longint; formule : Ansistring; Base,Seuil : double): double;
 var
  st : Ansistring;
  svar : Ansistring;
  selectClause : Ansistring;
  Parser : TParserMeteo;
  Calcul : double;

begin
  result := EncodeDate (AnneeD,Moisd,JourD);
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  Calcul := 0.0;
  try
    st := 'select '+GetSelectClause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd));
    fQuery.SelectSQL.Text := st+ 'order by annee desc ,mois desc,jour desc';
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.Expression := Formule;
      Parser.FQuery := FQuery;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        Calcul := CumuleValeur(Calcul,ValeurBase(Parser.Value,base));
        if Calcul >= seuil then
           begin
             with FQuery do
               result := EncodeDate (FieldByName (stAnnee).AsInteger,FieldByName (stmois).AsInteger,FieldByName (stjour).AsInteger);
             Break;
           end;
        FQuery.Next;
      end;

    finally
      Parser.Free;
      Parser := nil;
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;


function TWebMeteoTools.InternalNombreOccurence (station : longint;Codeinsee : Ansistring; anneeD,MoisD,jourD,anneeF,MoisF,jourF : longint; formule : Ansistring; SeuilMin,SeuilMax:longint): longint;
var
  st : Ansistring;
  v : double;
  v1,v2 : double;
  Parser : TParserMeteo;

begin
  result := 0;
{$ifndef appliitbservices}
  if (Station = 0) and (Codeinsee = '') then Exit;
  if (Station = 0) and (Codeinsee <> '') then
     Station := InternalStationMeteo2 (CodeInsee, GetNomVariables (formule));
  try
    st := 'select '+Getselectclause(formule)+',annee,mois,jour from hecteo50 where idstation='+IntToStr(Station)+
          ' and Heure = 0 '
          +' and ((annee*10000)+(mois*100)+jour) >='+IntToStr(Trunc((anneed*10000)+(moisd*100)+jourd))
          +' and ((annee*10000)+(mois*100)+jour) <='+IntToStr(Trunc((anneef*10000)+(moisf*100)+jourf));
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    Parser := TParserMeteo.Create (nil);
    try
      Parser.Expression := Formule;
      Parser.FQuery := FQuery;
      while not FQuery.Eof do
      begin
        Parser.Expression := Formule;
        v := Parser.Value;
        if (v>= SeuilMin) and
           (v<= SeuilMax) then
           Result := Result +1;
        FQuery.Next;
      end;

    finally
      Parser.Free;
      Parser := nil;
    end;

    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalPhotoPeriode(Annee, mois, jour: integer;lati, longi: double): double;
begin
  Result := 0;

  try
  with TSunTime.Create (nil) do
  begin
    try
      UseSysTimeZone := true;
      Date := EncodeDate(Annee,Mois,Jour);
        //90°50'  	   	Sunrise & Sunset (default)
        //96° 	  	Beginning Morning & End Evening Civil Twilight
        ZenithDistance.Value := 96;
        Latitude.Value := Lati;
        Longitude.Value := Longi;
        // Resultat
        Result := CivilTwilightSunSet-CivilTwilightSunrise;
    finally
      Free;
    end
  end;
  except

  end;
end;

function TWebMeteoTools.InternalStationMeteo (CoordX,CoordY : integer; const Variable : Ansistring) : longint;
var
  st : Ansistring;

begin
  result := 0;
{$ifndef appliitbservices}
  try
    st := 'select * from meteo_get_station ('+IntToStr(coordX)+','+IntToStr(CoordY)+','''+Variable+''')';
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('station').AsInteger;
    except
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalStationMeteo2 (Codepostal : Ansistring; const Variable : Ansistring) : longint;
var
  st : Ansistring;

begin
  result := 0;
  if Codepostal = '' then Exit;
{$ifndef appliitbservices}

  try
    st := 'select * from meteo_getstation_from_cpt ('''+Codepostal+''','''+Variable+''')';
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('station').AsInteger;
    except
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalStationMeteo3 (Lat,Long : double; const Variable : Ansistring) : longint;
var
  st : Ansistring;

begin
  result := 0;
{$ifndef appliitbservices}
  try
    st := 'select * from meteo_getstation_from_latlong ('+FloatToStr(lat)+','+FloatToStr(long)+','''+Variable+''')';
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('station').AsInteger;
    except
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalLatitude ( CodeInsee : Ansistring) : double;
var
  st : Ansistring;

begin
  result := 0;
{$ifndef appliitbservices}
  try
    st := 'select latitude from communes where codeinsee='+CodeInsee;//+' or codepostal='''+codeInsee+'';
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('latitude').AsFloat;
    except
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalLongitude ( CodeInsee : Ansistring) : double;
var
  st : Ansistring;

begin
  result := 0;
{$ifndef appliitbservices}
  try
    st := 'select longitude from communes where codeinsee='+CodeInsee;//+' or codepostal='''+codeInsee+'';
    fQuery.SelectSQL.Text := st;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('longitude').AsFloat;
    except
    end;
    fQuery.Close;
  except
  end;
{$endif}
end;

function TWebMeteoTools.InternalMSR (CoordX,CoordY : integer; DateSemis : TDate; SeuilLevee, Base : integer; ValeursLai  : array of double) : double;
begin
  Result := 0.0;
end;

function TWebMeteoTools.InternalMSRAsXML(Parametres : Ansistring ): Ansistring;
begin
  Result := '';
end;

function TWebMeteoTools.InternalCumulStressHydrique (Parametres : Ansistring) : Ansistring;
begin
  Result := '';
end;

function TWebMeteoTools.InternalCumulETP (Parametres : Ansistring) : Ansistring;
begin
  Result := '';
end;

function TWebMeteoTools.InternalIndiceStressHydrique (Parametres : Ansistring) : Ansistring;
begin
  Result := '';
end;

function TWebMeteoTools.InternalEauDisponible (Parametres : Ansistring) : Ansistring;
begin
  Result := '';
end;

function TWebMeteoTools.InternalMSRInitiale(LambertX, LambertY : double; DateSemis : TDateTime; SeuilLevee, Base : double; ValeursLAI: array of double): double;
begin
  Result := 0.0;
end;


initialization
end.
