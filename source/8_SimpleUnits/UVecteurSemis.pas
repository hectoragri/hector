unit UVecteurSemis;

interface
uses
   SysUtils,Constantes,Classes,Windows,Collection,HeCtn
   {$ifdef AppliHector}
   ,SDL_vector
   {$endif};


{$ifdef AppliHector}
type

  //Données de semis, remplies de l'extérieur dans TObservationsParcelle
  TVectorSemis = class (TVector)
  private
    FValDM     : Double;
    FValuesOri : TVector;//Données de départ
    FNbLignes  : Integer;
    FNbRepet   : Integer;
    FNbMesures : Integer;
  protected
    function EspacementCp3 (ValDM : double)    : double;
    function EspacementMoyen (ValDM : double)  : double;
    function EspacementDouble (ValDM : double) : double;
    function PourcentageLevee(ValDM : Double)  : double;
    function ProfondeurSemis(valDM : Double)   : Double;
    //--------- Ajt ------------------------------------
    procedure litDonneesFromVector(v:TVector;ValDM:Double=-99);
    Procedure litDonneesFromFile(FileName:String;NbLignes,nbRepet:Integer;ValDM:Double=-99);
  public

  end;
{$endif}


implementation

{ TVectorSemis }



function gettoken(chaine,sep:string;num:integer):string;
begin



end;



procedure TVectorSemis.litDonneesFromFile(FileName:String;NbLignes,nbRepet:Integer;ValDM:Double=-99);
var
 tableau:TstringList;//pour lire un csv
begin
   FValDM:=ValDm;
   FNbLignes:=nbLignes;
   FNbRepet:=nbRepet;
   tableau:=TstringList.Create;
   tableau.LoadFromFile(filename);
   //vérifications
   tableau.Text:=stringReplace( tableau.Text,';',Chr(VK_TAB),[rfReplaceAll]);



end;



procedure TVectorSemis.litDonneesFromVector(v: TVector; ValDM: Double);
begin
   if not assigned(FValuesOri) then FValuesOri:=TVector.Create(self);
   FValuesOri.Add(v);
   FValDM:=ValDm;
end;



function TVectorSemis.EspacementCp3(ValDM: double): double;
begin

end;

function TVectorSemis.EspacementDouble(ValDM: double): double;
begin

end;

function TVectorSemis.EspacementMoyen(ValDM: double): double;
begin

end;


function TVectorSemis.PourcentageLevee(ValDM: Double): double;
begin

end;

function TVectorSemis.ProfondeurSemis(valDM: Double): Double;
begin

end;




end.
