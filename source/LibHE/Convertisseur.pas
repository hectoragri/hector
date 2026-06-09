{ 08/05/2018 22:32:50 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 20:06:32 (GMT+2:00) > [sysdba] checked in   }
{ 17/05/2004 17:02:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/03/2002 14:13:30 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 04/03/2002 13:57:38 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit Convertisseur;

interface

uses
  Classes,
{$ifndef ConvertLib}
  Dialogs,
{$endif}
  Math;

type
  TConverter = class
  private
    FParcUnit:Longint;
    FParcSize:Double;
    FShowError : Boolean; //Si on ne veut pas de message d'alerte automatique
    FIgnoreZeros : Boolean;// Ne fait rien si les unités sont numlles ou vides
    {fonc° de base : Convertit les unités simples Entrée : "IdElement" de DIC }
    function InternalConvert(Idin,Idout:Longint;Value:double):Double;
    function GetPos(Id: Integer; Grp: array of Integer): integer;
    function IsIntheGroup(Id: Integer; Group: array of Integer): Boolean;
    function VerifyHomogeneity (idIn, Idout: Integer): Integer;
    procedure SetParcUnit(Value:Longint);
    procedure SetParcSize(Value:Double);
  public
    constructor create;
{$ifndef ConvertLib}
    function ConvertAllSt(Lin,Lout : string; Value:Double):Double;
    function ConvertAll(Lin,Lout:longint;Value:Double):Double;
{$endif}
    property UniteMesureParcelle:Longint read FParcunit write SetParcUnit;
    property TailleParcelle:Double read FparcSize write SetParcSize;
    Property ShowError : Boolean Read FShowError Write FShowError;
    Property IgnoreZeros : Boolean Read FIgnorezeros Write FignoreZeros;
    function Convert(UniteIn,UniteOut:longint; Value:Double):Double;
  end;


implementation

uses
  Constantes,
{$ifndef ConvertLib}
  Dictios,
{$endif}
  IdDictios;

const
  C_ECHEC=-1;
  Gr1=1;
  GR2=2;
  Gr3=3;
  Gr4=4;
  GrNote=5;
  Grpct=6;
  GrDivers=7;
  GrTemps=8;
  GrVariables=9;

  mu10=10;
  Mu100=100;
  Mu1000=1000;
  Mu60=60;
  tailleArray=6; //De 10 en 10
  Tailledbarray=2;//
  //Unités simples : groupes permettant des conversions automatiques
  Metrics:array [0..7] of longint=(Idhmi,Idmm,Idcm,Idecim,idm,idDecam,0,Idkm); //10
  Mass:   array [0..7] Of longint=(Idmg ,Idg ,Id10g,Idhecg,idkg,0,IdqX,idt);//*10
  pct:    array [0..1] of longint=(IdPourmille,IdpourCent);
  volumes:   array [0..2] of longint=(Idml ,idl,Idm3); //*1000
  Surfce: array [0..2] Of longint=(Idm2,Idare,Idha);//*100
  temps : array [0..2] Of Longint=(IdSeconde,IdMinute,IdHeure);//*60;
  Divers: array [0..4] of Longint=(IdNombre,IdNombre100g,IdNombre300g,Idplantes,IdRacines);
  Variables:array [0..1] Of longint=(IdParcelle,IdUnite);
  //notes
  notat:array[0..1] Of Longint=(IdNoteDecr,IdnoteCroi);
  //Unités composées : traitées au cas par cas pour le moment

{ TConverter }

function TConverter.IsIntheGroup (Id:Longint;Group : array of Longint):Boolean;
var
 i:integer;

begin
  result := false;
  for i:=0 to High(group) do
   if Id = Group[i] then
      begin
        result := true;
        exit;
      end;
end;

function TConverter.VerifyHomogeneity (idIn,Idout:longint):Integer;
begin
  Result:=C_ECHEC;

  if isInTheGroup (idIN,Metrics) and IsIntheGroup (Idout,Metrics) then result:=Gr1
    else
  if isInTheGroup(idIN,Mass) and IsIntheGroup(Idout,Mass) then result:=Gr2
    else
  if isInTheGroup(idIN,Volumes) and IsIntheGroup(Idout,Volumes) Then result:=Gr3
    else
  if isInTheGroup(idIN,Surfce) and IsIntheGroup(Idout,Surfce) Then result:=Gr4
    else
  if isInTheGroup(idIN,Notat) and IsIntheGroup(Idout,Notat) Then result:=GrNote
    else
  if isInTheGroup(idIN,Pct) and IsIntheGroup(Idout,Pct) Then result:=GrPct
    else
  if IsInTheGroup(idIN,Divers) and IsIntheGroup(Idout,Divers) Then result:=GrDivers
    else
  if IsInTheGroup(idIn,Temps) and IsinTheGroup(Idout,Temps) Then Result:=GrTemps
    else
  if IsInTheGroup(IdIn,Variables) and IsinThegroup(IdOut,Variables) then Result:=GrVariables;
end;

function TConverter.GetPos (Id:Longint; Grp : array of Longint):integer;
var
  i:integer;

begin
  result := 0;
  for i := 0 to High(Grp) do
  begin
    if Id = Grp[i] then
       begin
         result := i;
         exit;
       end;
  end;
end;

//Convertit des UNITES SIMPLES
function TConverter.InternalConvert(Idin,IdOut:Longint; Value:Double): Double;
var
 diff:integer;
 Multip:Integer;
 GroupNo:Integer;

begin
  //1° *************** Vérifie la validité des entrées
  result := C_ECHEC;
  if ((IdIn <= 0) or (Idout <= 0)) then
     begin
       Result := Value;
       exit;
     end;

  GroupNo := VerifyHomogeneity (idIn,IDOut);
  if (GroupNo=0) Or (GroupNo=C_ECHEC) Then
     begin
       exit;//renvoie -1 si anomalie
     end;
  if IdIn=Idout then
     begin
       result:=value;
       Exit;//renvoie la valeur d'entrée
     end;

  //2° *************  vérifications finies=>Conversion possible
  Case GroupNo of
   Gr1 :
     begin
       diff := getpos(IdIn,Metrics)-GetPos(IdOut,Metrics);
       Multip := Mu10;
     end;
   Gr2:
     begin
       diff:=getpos(IdIn,Mass)-GetPos(IdOut,Mass);
       Multip := Mu10;
     end;
   Gr3:
     begin
       diff := getpos(IdIn,Volumes)-GetPos(IdOut,volumes);
       Multip := Mu1000;
     end;
   Gr4:
     begin
       diff := getpos(IdIn,Surfce)-GetPos(IdOut,Surfce);
       Multip := Mu100;
     end;
   Grpct:
     begin
       diff := Getpos(IdIn,Pct)-GetPos(IdOut,Pct);
       Multip := Mu10;
     end;
   GrTemps:
     begin
       diff:=Getpos(IdIn,Temps)-GetPos(IdOut,Temps);
       Multip := Mu60;
     end;
   GrNote:
     begin //Cas particulier d'une note. Bon=>Mauvais en premier ds liste
       Diff:=GetPos(IdIn,Notat)-GetPos(Idout,Notat);
       if Diff > 0 then
          result := 10-Value//décroiss vers croiss
        else
          result := Abs(Value-10);
       exit;
     end;
   GrDivers:
     begin  //cas des nombres
       result := Value;
       exit;
     end;
   end;

   case (diff > 0) of
    True:
      begin
        result := Value*Power(Multip,Diff);
        exit;
      end;
    False:
      begin
        result := Value/(Power(Multip,Abs(diff)));
        Exit;
      end;
   end;//Case OF
end;


{$ifndef ConvertLib}
function TConverter.ConvertAllSt (Lin,Lout:String;Value:Double):Double;
var
  HCoeff,LCoeff,Numr,Denr:Double;
  L1,L2,H1,H2:Longint;


  //réduit des cas particuliers de coefficients ds les unités
  function GetNormalisedUnit(var Coeff:Double; st : string):string;
  var
    id:Longint;

  begin

    //Unité non standard et variable=>se ramener à 1 unité standard
    if st=Parcelle then
       begin
         if FparcUnit=0 then
            Result := ''
          else//rend la suite impossible : sortie pour unité indéfinie
            begin
              Coeff := InternalConvert(FparcUnit,IdHa,1);//réduit en unité standard : hectare
              result := Dictionnaires.IDToLibelle(idDic[DidicUniteMesure],cLangage,0,IdHa,'');
            end;
         exit;
       end;


    Id := Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,St,'');
    case Id of
    IdNombre100g :
      begin
        Coeff:=100;
        result:=Dictionnaires.IDToLibelle(IdDic[DiDicUniteMesure],cLangage,0,Idnombreg,'');
      end;
    IdNombre300g :
      begin
        Coeff:=300;
        result:=Dictionnaires.IDToLibelle(IdDic[DiDicUniteMesure],cLangage,0,Idnombreg,'');
      end;
     else
      begin
        Coeff:=1;
        Result:=St;
      end;
    end;
  end;

  function GetLow (st:string):Longint;
  begin
    if pos('/',St)<>0 then
       result:=Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,Copy(St,0,Pos('/',St)-1),'')
      else
       result:=Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,St,'');
  end;

  function GetHigh(St:String):Longint;
  begin
    if pos('/',St)<>0 then
       begin
         result:=Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,Copy(St,Pos('/',St)+1,255),'');
         if Result = idParcelle then
            Result := idm2;
         if Result = 0 then Result:=C_ECHEC;//Unité non homologuée en simple
       end
    else
      result:=0;//Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],St);
  end;

begin
  if IgnoreZeros then
     begin  //laisse passer les sans-unités
       if ((lin='') and (Lout='')) then
          begin
            Result:=Value;
            EXIT;
          end;
     end;

  Hcoeff:=1;
  LCoeff:=1;
  Result:=C_ECHEC; //renvoie -1 en cas d'échec quel qu'il soit
  Lin:=GetNormalisedUnit(LCoeff,lin);
  Lout:=getNormalisedUnit(HCoeff,Lout);
  L1:=GetLow(Lin);
  H1:=GetHigh(Lin);
  L2:=GetLow(Lout);
  H2:=GetHigh(Lout);
  NumR:=LCoeff*InternalConvert(L1,L2,Value);


  if (NumR=C_ECHEC) then
     begin
       if ShowError Then
          ShowMessage('Conversion impossible : Unités hétérogènes');
       exit;
     end;

  if ((H1<>0) or (H2<>0)) then  //présence Unité composée
      begin
        DenR := HCoeff*InternalConvert(H1,H2,1);
        if (denR = C_ECHEC) then
           begin
             if ShowError Then
                ShowMessage('Conversion impossible : Unités hétérogènes');
             exit;
           end;
        Result:=NumR/DenR;
      end
    else
      Result:=NumR;//unité simple
end;
{$endif}

function TConverter.Convert(UniteIn,UniteOut:longint; Value:Double):Double;
var
  HCoeff,LCoeff,Numr,Denr:Double;
  L1,L2,H1,H2:Longint;


  //réduit des cas particuliers de coefficients ds les unités
  function GetNormalisedUnit(var Coeff:Double; Unite : longint):longint;
  begin

    //Unité non standard et variable=>se ramener à 1 unité standard
    if Unite=IdParcelle then
       begin
         if FparcUnit=0 then
            Result := 0
          else//rend la suite impossible : sortie pour unité indéfinie
            begin
              Coeff := InternalConvert(FparcUnit,IdHa,1);//réduit en unité standard : hectare
              result := IdHa;
            end;
         exit;
       end;

    case Unite of
    IdNombre100g :
      begin
        Coeff:=100;
        result:=Idnombreg;
      end;
    IdNombre300g :
      begin
        Coeff:=300;
        result:=Idnombreg;
      end;
     else
      begin
        Coeff:=1;
        Result:=Unite;
      end;
    end;
  end;

  function GetLow (Unite : longint):Longint;
  var
    st : string;

  begin
{$ifndef ConvertLib}
    st := Dictionnaires.IdToLibelle(IdDic[DiDicUniteMesure],cLangage,0,Unite,'');
    if pos('/',St)<>0 then
       Result := Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,Copy(St,0,Pos('/',St)-1),'')
      else
{$endif}
       Result := Unite;
  end;

  function GetHigh (Unite : longint):Longint;
  var
    st : string;

  begin
{$ifndef ConvertLib}
    st := Dictionnaires.IdToLibelle(IdDic[DiDicUniteMesure],cLangage,0,Unite,'');
    if pos('/',St)<>0 then
       begin
         Result := Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],cLangage,0,Copy(St,Pos('/',St)+1,255),'');
         if Result = idParcelle then
            Result := idm2;
         if Result = 0 then Result:=C_ECHEC;//Unité non homologuée en simple
       end
    else
{$endif}
      result:=0;//Dictionnaires.LibelleToID(IdDic[DiDicUniteMesure],St);
  end;

begin
  if IgnoreZeros then
     begin  //laisse passer les sans-unités
       if ((UniteIn=0) and (UniteOut=0)) then
          begin
            Result := Value;
            exit;
          end;
     end;

  Hcoeff:=1;
  LCoeff:=1;
  Result := C_ECHEC; //renvoie -1 en cas d'échec quel qu'il soit
  UniteIn := GetNormalisedUnit(LCoeff,UniteIn);
  UniteOut := getNormalisedUnit (HCoeff,UniteOut);
  L1 := GetLow (UniteIn);
  H1 := GetHigh (UniteIn);
  L2 := GetLow (UniteOut);
  H2 := GetHigh (UniteOut);
  NumR := LCoeff*InternalConvert(L1,L2,Value);


  if (NumR=C_ECHEC) then
     begin
{$ifndef ConvertLib}
       if ShowError Then
          ShowMessage('Conversion impossible : Unités hétérogènes');
{$endif}
       exit;
     end;

  if ((H1<>0) or (H2<>0)) then  //présence Unité composée
      begin
        DenR := HCoeff*InternalConvert(H1,H2,1);
        if (denR = C_ECHEC) then
           begin
{$ifndef ConvertLib}
             if ShowError Then
                ShowMessage('Conversion impossible : Unités hétérogènes');
{$endif}
             exit;
           end;
        Result:=NumR/DenR;
      end
    else
      Result:=NumR;//unité simple
end;

{$ifndef ConvertLib}
function TConverter.ConvertAll(Lin,Lout:longint;Value:Double):Double;
var
  L1,L2:string;

begin
  if IgnoreZeros Then
     begin
       if ((lin = 0) and (Lout = 0)) then
          begin
            Result:=Value;
            exit;
          end;
     end;

  L1 := Dictionnaires.IDToLibelle(IdDic[DiDicUniteMesure],clangage,0,Lin,'');
  L2 := Dictionnaires.IDToLibelle(IdDic[DiDicUniteMesure],clangage,0,Lout,'');

  Result := ConvertAllSt (L1,L2,value)
end;
{$endif}

procedure TConverter.SetParcSize(Value: Double);
begin
  if FparcUnit = 0 then Exit //unité mesure parcelle indéfinie
   else
    FparcSize:=Value;//exprimée ds l'unité de départ
end;

procedure TConverter.SetParcUnit(Value:Longint);
var
  id:longint;
begin
  //id:=Dictionnaires.LibelleToId(idDic[DiDicUniteMesure],Value);
  if not IsInTheGroup(id,Surfce) then FParcUnit:=0 //surface, sinon annule tout
    else
     FParcUnit:=Value;
end;

constructor TConverter.create;
begin
  inherited create;
  FShowError := false;
  FIgnoreZeros := false;
end;

end.
