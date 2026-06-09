{Module d'accès aux données (définition des requêtes SQL)}
unit UObjFertibetDB;

interface

uses
  sysutils,
  pFIBDatabase,
  pFIBDataset,
  pFIBQuery,
  LibTools;

const
  AliasDatabaseName = 'hector_base';

function DbGet_GetDouble (const aSql : string; aFieldName : string; aK_valeur_vide : double) : double;

//v3
function DbGet_Fertibet_Exportation(const Culture : integer; residusIncorpore : boolean; version: integer; aK_valeur_vide : double) : string;
function DbGet_Fertibet_Exportation_For_Type(typeConseil: integer; const Culture : integer; residusIncorpore: boolean; version: integer; aK_valeur_vide : double) : double;
//v2
function DbGet_Exportation_P2O5 (const Culture : integer; Devresidus : boolean; version:integer ; aK_valeur_vide : double) : double;
function DbGet_Exportation_K2O (const Culture : integer; Devresidus : boolean; version:integer ;aK_valeur_vide : double) : double;

function DbGet_Coef (const aTypeConseil : integer; aPasseFertilisation : integer; aExigence : integer; aSS : integer; aDevRes : integer; version:integer; aK_valeur_vide : double) : double;
function DbGet_Coef_P2O5 (const aPasseFertilisation : integer; aExigence : integer; aSS : integer; version:integer; aK_valeur_vide : double) : double;
function DbGet_Coef_K2O (const aPasseFertilisation : integer; aExigence : integer; aSS : integer; aDevRes : integer; version:integer; aK_valeur_vide : double) : double;

function DbGet_PasseFertilisation (const aRegion : integer; aTypeSol : integer; aPF : integer; tTypeConseil: integer; tVersion:integer; aK_valeur_vide : double) : double;
function GetTypesol (const aCaCo3 : integer; aArgile : integer; aSable : integer; aK_valeur_vide : integer) : integer;
function tgettypesol(const CaCo3 : integer; Argile : integer; Sable : integer) : string;
function DbGet_Composition_P2O5 (const Amendement : integer; aK_valeur_vide : integer) : double;
function DbGet_Composition_K2O (const Amendement : integer; aK_valeur_vide : integer) : double;
function DbGet_Exigence_P2O5 (const Culture : integer; tVersion:integer; aK_valeur_vide : double) : integer;
function DbGet_Exigence_K2O (const Culture : integer; tVersion:integer; aK_valeur_vide : double) : integer;
function DbGet_TImp (const aRegion : integer; aCulture : integer; aTypeSol : integer; aTypeMethode : integer; aMethodeAnalyse : integer; aK_valeur_vide : double) : double;
function DbGet_TRenf (const aRegion : integer; aCulture : integer; aTypeSol : integer; aTypeMethode : integer; aMethodeAnalyse : integer; aK_valeur_vide : double) : double;

implementation

uses
  DebugTools,
  ctndbtools,
  UObjFertibetConstantes;

function DbGet_GetDouble (const aSql : string; aFieldName : string; aK_valeur_vide : double) : double;
var
//  fQuery : TFIBDataset;
  fQuery : TpFIBQuery;

begin
  result := 0;
//  fQuery := TFIBDataset.Create(nil);
  fQuery := TpFIBQuery.Create(nil);
  try
    fQuery.Transaction:= TpFIBTransaction.Create (fQuery);
    try
      if ConnectQuery (fQuery, AliasDatabaseName,{Createtransaction}false,'','0',false) then
       else
         begin
           ShowDebugError('DbGetDouble: ConnectQuery Failed');
	         Abort;
         end;
    except
      on E: Exception do
         begin
           ShowDebugError ('except: DbGetDouble ' +E.Message);
           Raise Exception.Create('DbGetDouble: no transaction');
         end;
    end;

    try
//      fQuery.SelectSQL.Text := aSql;
      fQuery.sql.Text := aSql;
      TransactionActive(fQuery.Transaction);
//      fQuery.Open;
      if fQuery.transaction.Active then
      	begin
          fQuery.ExecQuery;

          if FQuery.RecordCount <> 0 then
             Result := FQuery.FieldByName(aFieldName).Asfloat
          else
            begin
              ShowDebugInfo('DbGet_GetDouble: Warning! aucun resultat '+aSql);
              Result := aK_valeur_vide;
              raise Exception.Create('DbGetDouble: aucun resultats: '+aSql);
            end;
          fQuery.Close;
        end;
    except
    	Raise Exception.Create('DbGetDouble: execQuery Failed');
    end;
  finally
    DisconnectQuery(fQuery,false);
    fQuery.Free;
  end;
end;

function DbGet_Fertibet_Exportation(const Culture : integer; residusIncorpore : boolean; version: integer; aK_valeur_vide : double) : string;
var
  residus:integer;
begin

	if residusIncorpore then residus := K_DevRes_Incorpore
  else residus := K_DevRes_Exporte;
	result := 'select * from fertibet_exportation where culture = ' +inttostr(Culture)+ ' and devresidus = '+ intToStr(residus) + ' and version='+intToStr(version);
end;

function DbGet_Fertibet_Exportation_For_Type(typeConseil: integer; const Culture : integer; residusIncorpore : boolean; version: integer; aK_valeur_vide : double) : double;
var
	stSQL, stType:string;
  residus:integer;
begin
	stSQL := DbGet_Fertibet_Exportation( culture, residusIncorpore, version, aK_valeur_vide);
  if typeConseil = k_typeconseil_P2O5 then
  	stType := 'exportationp2o5'
  else
		stType := 'exportationk2o';
  try
    result := DbGet_GetDouble(stSQL, stType, aK_valeur_vide);
  except
    begin
     result := aK_valeur_vide;
     raise;
    end;
  end;
end;

function DbGet_Exportation_P2O5 (const culture : integer; devresidus : boolean; version: integer; aK_valeur_vide : double) : double;
var
  st : string;
begin
	st := DbGet_Fertibet_Exportation( culture, devResidus, version, aK_valeur_vide);
  try
    result := DbGet_GetDouble(st, 'exportationp2o5', aK_valeur_vide);
  except
    begin
     ShowDebugInfo('DbGet_Exportation_P2O5 Warning: valeur non trouvé');
     result := aK_valeur_vide;
    end;
  end;
end;

function DbGet_Exportation_K2O (const Culture : integer; Devresidus : boolean; version: integer; aK_valeur_vide : double) : double;
var
  st : string;
begin
	st := DbGet_Fertibet_Exportation( culture, devResidus, version, aK_valeur_vide);
  try
    result := DbGet_GetDouble(st, 'exportationk2o', aK_valeur_vide);
  except
    begin
    	ShowDebugInfo('DbGet_Exportation_K2O Warning: valeur non trouvé');
    	result := aK_valeur_vide;
    end;
  end;
end;

function DbGet_Coef (const aTypeConseil : integer; aPasseFertilisation : integer; aExigence : integer; aSS : integer; aDevRes : integer; version:integer; aK_valeur_vide : double) : double;
var
  st : string;
begin
	try
    if version = K_VERSION2 then
      begin
        if ( aTypeConseil = k_typeconseil_P2O5 ) then
          begin
            st := 'select coefp2o5 from fertibet_coef  where version ='+intToStr(K_VERSION2)+' and exigence = ' +inttostr(aExigence)+ '   and passefert = ' +inttostr(aPasseFertilisation)+ ' and devresidu = ' +inttostr(aDevRes) + ' and tclass = ' +inttostr(aSS) + ' and coefp2o5 <> -999' ;
            result := DbGet_GetDouble(st, 'coefp2o5', aK_valeur_vide);
          end;

        if ( aTypeConseil = k_typeconseil_K2O ) then
          begin
            st := 'select coefk2o from fertibet_coef  where version ='+intToStr(K_VERSION2)+' and exigence = ' +inttostr(aExigence)+ '   and passefert = ' +inttostr(aPasseFertilisation)+ ' and devresidu = ' +inttostr(aDevRes) + ' and tclass = ' +inttostr(aSS) + ' and coefk2o <> -999' ;
            result := DbGet_GetDouble(st, 'coefk2o', aK_valeur_vide);
          end;
      end
    else
      begin
        if ( aTypeConseil = k_typeconseil_P2O5 ) then
          begin
            st := 'select coefp2o5 from fertibet_coef  where version ='+intToStr(K_VERSION3)+' and exigence = ' +inttostr(aExigence)+ '   and passefert = ' +inttostr(aPasseFertilisation)+ ' and tclass = ' +inttostr(aSS) + ' and coefp2o5 <> -999' ;
            result := DbGet_GetDouble(st, 'coefp2o5', aK_valeur_vide);
          end;

        if ( aTypeConseil = k_typeconseil_K2O ) then
          begin
            st := 'select coefk2o from fertibet_coef  where version ='+intToStr(K_VERSION3)+' and exigence = ' +inttostr(aExigence)+ '   and passefert = ' +inttostr(aPasseFertilisation)+ ' and tclass = ' +inttostr(aSS) + ' and coefk2o <> -999' ;
            result := DbGet_GetDouble(st, 'coefk2o', aK_valeur_vide);
          end;
      end;
  except
    begin
      result := aK_valeur_vide;
    end;
  end;
end;

function DbGet_Coef_P2O5 (const aPasseFertilisation : integer; aExigence : integer; aSS : integer; version:integer; aK_valeur_vide : double) : double;
// Tableau 6 : Taux d'exportation
  // - dépend du Passé de fertilisation
  // - des exigences de la culture
  // - du SS
  // (- Devenir Précédents n-1) seulement pour K2O
var
  st : string;

begin
    // Le devenir des résidus n'intervient pas dans cette relation
    // Le coef p2o5 est def pour la modalité "incorporé"
    result := DbGet_Coef(k_typeconseil_P2O5, aPasseFertilisation, aExigence, aSS, K_DevRes_Incorpore, version, aK_valeur_vide);
end;

function DbGet_Coef_K2O (const aPasseFertilisation : integer; aExigence : integer; aSS : integer; aDevRes : integer; version:integer; aK_valeur_vide : double) : double;
var
  st : string;

begin
    // Transmission du devenir des résidus
    result := DbGet_Coef(k_typeconseil_K2O, aPasseFertilisation, aExigence, aSS, aDevRes, version, aK_valeur_vide);
end;

function DbGet_PasseFertilisation (const aRegion : integer; aTypeSol : integer; aPF : integer; tTypeConseil: integer; tVersion:integer; aK_valeur_vide : double) : double;
var
    st : string;
    idElementConseil: integer;
begin
  	idElementConseil := -999;
    // Tableau 4.2 : Passefert
    if tVersion = K_VERSION2 then
    	idElementConseil := 0
    else
      begin
        if tTypeConseil = k_typeconseil_P2O5 then	//P2O5
          idElementConseil := k_TypeMethode_P2O5
        else if tTypeConseil = k_typeconseil_K2O then
          idElementConseil := k_TypeMethode_K2O
        else
          exit;
      end;

    st := 'select passefert from fertibet_passefert where region = '+intToStr(aRegion)+
    		 ' and typesol = ' +intToStr(aTypeSol)+
         ' and pf = ' +intToStr(aPF)+
         ' and version = '+intToStr(tVersion)+
         ' and typeferti = '+intToStr(idElementConseil);
    result := DbGet_GetDouble(st, 'passefert', aK_valeur_vide);
end;

function GetTypesol (const aCaCo3 : integer; aArgile : integer; aSable : integer; aK_valeur_vide : integer) : integer;
var
  CaCo3 : real;
  Sable : real;
  Argile : real;
begin
// Rêgles de décision de RD pour déduire le type de sol (dictionnaire 23)
// de la composition  en  CaCo3 / Argile / Sable
// On fait abstraction des limons qui sont déductibles de ces compositions
// car  CaCo3 / Argile / Sable + limon = 100

  result := aK_valeur_vide;

  // arrivée des paramètres en pour mille, transformation en % :
  CaCo3  := aCaCo3 /10;
  Sable  := aSable / 10;
  Argile := aArgile / 10;

        // A
        if ( (CaCo3 >= 0) and (CaCo3 < 5) ) then
          begin
            // a
            if ( (Argile >= 0) and (Argile < 18) ) then
              begin
                if ( (Sable >= 0) and (Sable < 20) ) then
                  //Result := 'LIMON'
                  result := 2301237
                else if ( (Sable >= 20) and (Sable < 50) ) then
                     // Result := 'LIMON SABLEUX'
                     result := 2301238
                     else if ( (Sable >= 50) and (Sable <= 100) ) then
                          // Result := 'SABLE LIMONEUX';
                          result := 2324606;
              end
            // b
            else if ( (Argile >= 18) and (Argile < 28) ) then
              begin
                if ( (Sable >= 0) and (Sable < 20) ) then
                  // Result := 'LIMON ARGILEUX'
                  result := 2301239
                else if ( (Sable >= 20) and (Sable < 50) ) then
                     // Result := 'LIMON ARGILO SABLEUX'
                     result := 2324594
                     else if ( (Sable >= 50) and (Sable <= 100) ) then
                          //Result := 'SABLE ARGILEUX';
                          result := 2324609;
              end
            // c
            else if ( (Argile >= 28) and (Argile <= 100) ) then
              begin
                if ( (Sable >= 0) and (Sable < 20) ) then
                  // Result := 'ARGILE'
                  result := 2301241
                else if ( (Sable >= 20) and (Sable < 50) ) then
                     // Result := 'ARGILO SABLEUX'
                     result := 2324595
                     else if ( (Sable >= 50) and (Sable <= 100) ) then
                          // Result := 'SABLE ARGILEUX';
                          result := 2324609;

              end
          end
        // B
        else if ( (CaCo3 >= 5) and (CaCo3 < 20) ) then
          begin
           if ( (Argile >= 0) and (Argile < 18) ) then
              // Result := 'LIMON CALCAIRE'
              result := 2301240
            else if ( (Argile >= 18) and (Argile < 28) ) then
                 // Result := 'LIMON ARGILO CALCAIRE'
                 result := 2324593
                 else if ( (Argile >= 28) and (Argile <= 100) ) then
                      // Result := 'ARGILO CALCAIRE';
                      result := 2301243;
          end
        // C
        else if ( (CaCo3 >= 20) and (CaCo3 < 50) ) then
          begin
            if ( (Argile >= 0) and (Argile < 18) ) then
                 //Result := 'CALCARO LIMONEUX'
                 result := 2324610  
               else if ( (Argile >= 18) and (Argile < 28) ) then
                    //Result := 'CALCARO LIMONO ARGILEUX'
                    result := 2324608  
                    else if ( (Argile >= 28) and (Argile <= 100) ) then
                         //Result := 'CALCARO ARGILEUX';
                         result := 2324607;  
          end
        // D
        else if ((CaCo3 >= 50) and (CaCo3 <= 100) ) then
               //Result := 'CRAIE';
               result := 2324596;  

 end;

function tgettypesol(const CaCo3 : integer; Argile : integer; Sable : integer) : string;
begin
  // Pour test génération chaîne de description ...
  result := 'C=' +inttostr(CaCo3)+ ' A=' +inttostr(Argile)+ ' S=' +inttostr(Sable)+ ' ' + inttostr(gettypesol(CaCo3, Argile, Sable, -999));
end;


function DbGet_Composition_P2O5 (const Amendement : integer; aK_valeur_vide : integer) : double;
var
  st : string;
begin
  st := 'select compositionp2o5 from fertibet_compoorga where amendement = '+inttostr(Amendement);
  result := DbGet_GetDouble(st, 'compositionp2o5', aK_valeur_vide);
end;

function DbGet_Composition_K2O (const Amendement : integer; aK_valeur_vide : integer) : double;
var
  st : string;
begin
  st := 'select compositionk2o from fertibet_compoorga where amendement = '+inttostr(Amendement);
  result := DbGet_GetDouble(st, 'compositionk2o', aK_valeur_vide);
end;


function DbGet_Exigence_P2O5 (const Culture : integer; tVersion:integer; aK_valeur_vide : double) : integer;
var
  st : string;
begin
  st := 'select exigencep2o5 from fertibet_exigence where culture = '+inttostr(Culture)+' and numversion='+intToStr(tVersion);
  result := trunc(DbGet_GetDouble(st, 'exigencep2o5', aK_valeur_vide));
end;

function DbGet_Exigence_K2O (const Culture : integer; tVersion:integer; aK_valeur_vide : double) : integer;
var
  st : string;
begin
  st := 'select exigencek2o from fertibet_exigence where culture = '+inttostr(Culture)+' and numversion='+intToStr(tVersion);
  result := trunc(DbGet_GetDouble(st, 'exigencek2o', aK_valeur_vide));
end;


function DbGet_TImp (const aRegion : integer; aCulture : integer; aTypeSol : integer; aTypeMethode : integer; aMethodeAnalyse : integer; aK_valeur_vide : double) : double;
var
  st : string;
begin
  st := 'select TImp from fertibet_tseuil where region = ' +inttostr(aRegion)+ ' and culture =' +inttostr(aCulture)+ ' and typesol =' +inttostr(aTypeSol)+ ' and typemethode =' +inttostr(aTypeMethode)+ ' and methodeanalyse =' +inttostr(aMethodeAnalyse);
  result := DbGet_GetDouble(st, 'TImp', aK_valeur_vide);
end;

function DbGet_TRenf (const aRegion : integer; aCulture : integer; aTypeSol : integer; aTypeMethode : integer; aMethodeAnalyse : integer; aK_valeur_vide : double) : double;
var
  st : string;
begin
  st := 'select Trenf from fertibet_tseuil where region = ' +inttostr(aRegion)+ ' and culture =' +inttostr(aCulture)+ ' and typesol =' +inttostr(aTypeSol)+ ' and typemethode =' +inttostr(aTypeMethode)+ ' and methodeanalyse =' +inttostr(aMethodeAnalyse);
  result := DbGet_GetDouble(st, 'Trenf', aK_valeur_vide);
end;



end.
