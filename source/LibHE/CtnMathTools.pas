{ 11/05/2014 13:42:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/05/2014 10:58:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit CtnMathTools;

interface

uses
  Collection,classes;

type TCombinaison = array of integer;
    TListeCombinaisons = array of TCombinaison;

function Combinaisons(Combinaison: TCombinaison; NbElements: integer): TListeCombinaisons;

type
  TElemtTirage = class (TObject)
  public
    No : word;
    constructor Create (UnNumero : word);
    function Numero : word;
    procedure SetNumero (UnNumero : word);
  end;

  TListeTirage = class (TObjectList)
  private
    FLimit : integer;
  public
    constructor Create(ALimit : integer);
    function AtN (Index : integer) : TElemtTirage;
    function AtVal (Index : integer) : word;
    procedure FreeVal (Aval : integer);
    procedure Prepare;
    procedure AddElement(AVal : integer);
    procedure CopyFrom(ASource : TListeTirage);
  end;

function TirageSerie (NbElement : word; var Liste : TListeTirage) : TListeTirage;
  {-Effectue un tirage aléatoite et renvoir le résultat}

function PermutationCirculaireSerie (var Liste : TListeTirage) : TListeTirage;
  {-Effectue une permutation circulaire aléatoite et renvoir le résultat}
function Ran (Range:integer):integer;
function RandomStr (len : integer) : string;
function Randomstring(strLen: Integer): string;
function Randomstring2(strLen: Integer): string;

procedure LoadRandomSeed;
procedure StoreRandomSeed;
procedure LoadPrivateRandomSeed;
procedure StorePrivateRandomSeed;

implementation

uses
{$ifndef Android}
  Windows,Registry,
{$endif}
  //  MTRandom,
  math,sysutils;

type
  Tseedtype = record
    seed1,seed2,seed3:word
  end;

var
  randomseed : Tseedtype;

function _RanAscii : char;
begin
  repeat
    Result := char(Ran (123));
//    Result := char(Random (123));
  until ord(Result) in [48..57,65..90,97..122];
end;

(*
function RanAscii (ID: TMTID) : char;
var
  Q: LongWord;

begin
//  repeat
    Repeat
      Q := MT_SecureRandNext(ID);
    until Q mod 123 in [48..57,65..90,97..122];
    Result := char(Q mod 123);
//    Result := char(Random (123));
//  until ord(Result) in [48..57,65..90,97..122];
end;
*)


function _RandomStr (len : integer;Boucle : integer) : String;
var
  i : integer;

begin
  Result := '';
//  Randomize;
  for i := 1 to len do
  begin
    Result := Result +_RanAscii;
  end;
end;

function RandomStr (len : integer) : String;
(*
var
  i : integer;
  ID: TMTID;
*)

begin
  Result := '';
  Result := RandomString(Len);

(*
  MT_RandInit(ID,RandomSeed.Seed1);
  MT_RandUpdate(ID,IntToStr(MT_TimeStamp));
  try
    for i := 1 to len do
      Result := Result +RanAscii(ID);
  finally
    MT_RandDone(ID);
  end;
*)
end;

function Randomstring(strLen: Integer): string;
var
  str: string;

begin
  Randomize;

  str := 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_0123456789';
  Result := '';
  repeat
    Result := Result + str[Random(Length(str)) + 1];
  until (Length(Result) = strLen)
end;

function Randomstring2(strLen: Integer): string;
var
  str: string;

begin
  Randomize;

  str := 'ABCDEFGHIJKLMNOPQRSTUVWXYZ_0123456789';
  Result := '';
  repeat
    Result := Result + str[Random(Length(str)) + 1];
  until (Length(Result) = strLen)
end;

function Ran (Range : integer):integer;
begin
  with randomseed do
  begin
    seed1:=seed1*179 mod 32771;
    seed2:=seed2*183 mod 32779;
    seed3:=seed3*182 mod 32783
  end;
  Result := 0;
  if Range >1 then
     Result := (randomseed.seed1+randomseed.seed2+randomseed.seed3) mod range
end;

procedure StorePrivateRandomSeed;
begin
  try

{$ifndef Android}
  with TRegistry.Create do
  try
    RootKey := HKEY_CURRENT_USER;
    OpenKey('\Software\Randomseed', True);
    WriteInteger('seed1',Randomseed.seed1);
    WriteInteger('seed2',Randomseed.seed2);
    WriteInteger('seed3',Randomseed.seed3);
  finally
    Free;
  end;
{$endif}
(*
    RegWriteInteger(RegistryKey,'\Software\Randomseed', 'seed1', Randomseed.seed1);
    RegWriteInteger(RegistryKey,'\Software\Randomseed', 'seed2', Randomseed.seed2);
    RegWriteInteger(RegistryKey,'\Software\Randomseed', 'seed3', Randomseed.seed3);
*)
  except
  end;
end;

procedure LoadPrivateRandomSeed;
begin
  try
{$ifndef Android}
  with TRegistry.Create do
  try
    RootKey := HKEY_CURRENT_USER;
    OpenKey('\Software\Randomseed', True);
    Randomseed.seed1 := ReadInteger('seed1');
    if Randomseed.seed1 = 0 then
       Randomseed.seed1 := 1;
    Randomseed.seed2 := ReadInteger('seed2');
    if Randomseed.seed2 = 0 then
       Randomseed.seed2 := 1;
    Randomseed.seed3 := ReadInteger('seed3');
    if Randomseed.seed3 = 0 then
       Randomseed.seed3 := 1;
  finally
    Free;
  end;
{$endif}
(*
    Randomseed.seed1 := RegReadIntegerDef(RegistryKey, '\Software\Randomseed', 'seed1', 1);
    Randomseed.seed2 := RegReadIntegerDef(RegistryKey, '\Software\Randomseed', 'seed2', 1);
    Randomseed.seed3 := RegReadIntegerDef(RegistryKey, '\Software\Randomseed', 'seed3', 1);
*)
  except
  end;
end;

procedure StoreRandomSeed;
begin
  try

{$ifndef Android}
  with TRegistry.Create do
  try
    RootKey := HKEY_LOCAL_MACHINE;
    OpenKey('\Software\Randomseed', True);
    WriteInteger('seed1',Randomseed.seed1);
    WriteInteger('seed2',Randomseed.seed2);
    WriteInteger('seed3',Randomseed.seed3);
  finally
    Free;
  end;
{$endif}
(*
    RegWriteInteger(HKEY_LOCAL_MACHINE,'\Software\Randomseed', 'seed1', Randomseed.seed1);
    RegWriteInteger(HKEY_LOCAL_MACHINE,'\Software\Randomseed', 'seed2', Randomseed.seed2);
    RegWriteInteger(HKEY_LOCAL_MACHINE,'\Software\Randomseed', 'seed3', Randomseed.seed3);
*)
  except
  end;
end;

procedure LoadRandomSeed;
begin
  try

{$ifndef Android}
  with TRegistry.Create do
  try
    RootKey := HKEY_LOCAL_MACHINE;
    OpenKey('\Software\Randomseed', True);
    Randomseed.seed1 := ReadInteger('seed1');
    if Randomseed.seed1 = 0 then
       Randomseed.seed1 := 1;
    Randomseed.seed2 := ReadInteger('seed2');
    if Randomseed.seed2 = 0 then
       Randomseed.seed2 := 1;
    Randomseed.seed3 := ReadInteger('seed3');
    if Randomseed.seed3 = 0 then
       Randomseed.seed3 := 1;
  finally
    Free;
  end;
{$endif}
(*
    Randomseed.seed1 := RegReadIntegerDef(HKEY_LOCAL_MACHINE, '\Software\Randomseed', 'seed1', 1);
    Randomseed.seed2 := RegReadIntegerDef(HKEY_LOCAL_MACHINE, '\Software\Randomseed', 'seed2', 1);
    Randomseed.seed3 := RegReadIntegerDef(HKEY_LOCAL_MACHINE, '\Software\Randomseed', 'seed3', 1);
*)
  except
  end;
end;

constructor TElemtTirage.Create (UnNumero : word);
begin
  Inherited Create;
  No := UnNumero;
end;

function TElemtTirage.Numero : word;
begin
  Result := No;
end;

procedure TElemtTirage.SetNumero (UnNumero : word);
begin
  No := UnNumero;
end;

constructor TListeTirage.Create(ALimit : integer);
begin
  inherited Create;
  FLimit := ALimit;
end;

function TListeTirage.AtVal (index : integer) : word;
begin
  Result := 0;
  if (index > count) or (index < 1) then exit;
  Result := TElemtTirage (Items [index-1]).No
end;

procedure TListeTirage.FreeVal (Aval : integer);
var
  P : TObject;
  i : integer;

  function ChercheVal (item : TElemtTirage) : boolean; far;
  begin
    with Item do
      if No = AVal then
         ChercheVal := true
       else
         ChercheVal := false;
  end;

begin
  P := nil;
  for i := 0 to Count-1 do
    if ChercheVal (TElemtTirage(Items [i])) then
       begin
         P := Items [i];
         Break;
       end;
  if P <> nil then
     FreeObject (P);
end;

procedure TListeTirage.CopyFrom(ASource : TListeTirage);
var
  i : integer;

begin
  for i := 1  to ASource.Count do
  begin
    self.AddElement(ASource.AtVal(i));
  end;
end;
function TListeTirage.AtN (index : integer) : TElemtTirage;
begin
  Result := TElemtTirage (Items[index-1]);
end;

procedure TListeTirage.Prepare;
var
  ILIG : integer;

  procedure Rempli (Item : pointer); far;
  begin
    TElemtTirage (Item).No := IndexOf (Item) +1;
  end;

begin
  for ILIG := 1 to FLimit do
   Add (TElemtTirage.Create(ILIG));
end;

procedure TListeTirage.AddElement (AVal : integer);
begin
  Add (TElemtTirage.Create(AVal));
end;


function TirageSerie (NbElement : word; var Liste : TListeTirage) : TListeTirage;
  {-Effectue un tirage aléatoite et renvoir le résultat}
var
  ListeTemp     : TListeTirage;
  NbElementTemp : word;
  ILIG          : integer;
  Tirage        : word;

begin
  Result := nil;
  if NbElement <= 0 then exit;

  if Liste = nil then
     Liste := TListeTirage.Create (NbElement);
  if Liste = nil then exit;

  ListeTemp := TListeTirage.Create (NbElement);

  if liste.count <> 0 then
      ListeTemp.CopyFrom(Liste)
    else
      ListeTemp.Prepare;

  Liste.FreeAll;

  NbElementTemp := NbElement;
  for ILIG := 1 to NbElement-1 do
  begin
    if (NbElementTemp <> 0) and
       (NbElementTemp <= ListeTemp.Count) then
       begin
(*
         Tirage := Random (NbElementTemp) + 1;
*)
         Tirage := Ran (NbElementTemp) + 1;

         Liste.Add (TElemtTirage.Create (ListeTemp.AtVal (Tirage)));
         ListeTemp.FreeAt (Tirage-1);
         NbElementTemp := ListeTemp.Count;

       end;
  end;

  Liste.Add (TElemtTirage.Create (ListeTemp.AtVal (1)));
  ListeTemp.FreeAt (0);

  ListeTemp.FreeAll;
  ListeTemp.Free;

  Result := Liste;
end;

function PermutationCirculaireSerie (var Liste : TListeTirage) : TListeTirage;
  {-Effectue une permutation circulaire aléatoite et renvoir le résultat}
var
  ListeTemp     : TListeTirage;
  ILIG          : integer;
  Tirage        : word;
  i : integer;

  procedure Copie (item : TElemtTirage); far;
  begin
    ListeTemp.Add (item);
  end;

begin
  Result := nil;

  if Liste = nil then exit;

  ListeTemp := TListeTirage.Create (Liste.Count);
  for i := 0 to liste.count-1 do
    Copie (TElemtTirage(Liste.Items[i]));

  Tirage := Ran (Liste.Count-1);

  for ILIG := 1 to Liste.Count do
  begin
    Liste.AtN (Tirage-1).SetNumero (ListeTemp.AtVal (ilig));
    inc (Tirage);
    if Tirage > Liste.Count then
       Tirage := 1;
  end;

  ListeTemp.Clear;
  ListeTemp.Free;

  Result := Liste;
end;


// Enumère sous forme de tableaux de tableaux d'entiers, la liste des combinaisons de NbElements pris dans une liste d'entiers.
function Combinaisons(Combinaison: TCombinaison; NbElements: integer): TListeCombinaisons;
var r: array of integer;
    z, p: integer;
begin
    Setlength(result, 0);
    if length(Combinaison)=0 then exit;
    Setlength(r, length(Combinaison)+1);
    p:=1; r[1]:=1;
    if (NbElements>0) and (NbElements<=length(Combinaison)) then
    while p>0 do
    begin
          if p=NbElements then
          begin
              Setlength(result, length(result)+1);
              Setlength(result[length(result)-1], NbElements);
              for z:=1 to NbElements do result[length(result)-1][z-1]:=Combinaison[r[z]-1];
              r[p]:=r[p]+1;
              while (r[p]>length(Combinaison)-NbElements+p) and (p<>0) do
              begin
                    p:=p-1;
                    r[p]:=r[p]+1;
              end;
          end
          else
          begin
              p:=p+1;
              r[p]:=r[p-1]+1;
          end;
    end;
    Setlength(r,0);
end;

(*
procedure TForm1.Button1Click(Sender: TObject);
var ListeCombinaisons: TListeCombinaisons;
    Combinaison: TCombinaison;
    i, j: integer;
    Temp: string;
begin
    (Sender as TButton).Enabled:=false;

    // Création de la combinaison initiale
    Setlength(Combinaison, 8);
    Combinaison[0]:=8; Combinaison[1]:=15; Combinaison[2]:=16; Combinaison[3]:=23;
    Combinaison[4]:=14; Combinaison[5]:=7; Combinaison[6]:=2; Combinaison[7]:=1;

    // Recherche des combinaisons
    ListeCombinaisons:=Combinaisons(Combinaison, 3); // 3 détermine le nombre d'éléments à combiner parmi ceux de la combinaison initiale

    // Affichage
    for i:=0 to length(ListeCombinaisons)-1 do
    begin
          Temp:='';
          for j:=0 to length(ListeCombinaisons[ i])-1 do Temp:=Temp+inttostr(ListeCombinaisons[ i][j])+' ';
          ListBox1.Items.Add(Temp);
    end;

    // Libération de la mémoire
    for i:=0 to length(ListeCombinaisons)-1 do Setlength(ListeCombinaisons[ i],0);
    Setlength(ListeCombinaisons,0);
    Setlength(Combinaison, 0);

    (Sender as TButton).Enabled:=true;
end;
*)

initialization

  RandomSeed.Seed1 := 1;
  RandomSeed.Seed2 := 1;
  RandomSeed.Seed3 := 1;

end.
