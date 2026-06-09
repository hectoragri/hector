unit ParcellePanel;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls,Collection;

type
  TGraine = class (TObject)
  private
    FLevee : boolean;
    FEspacement : real;
    FLigne : word;
    FColonne : word;
    procedure CopyFrom (Source : TGraine);
    function IndiceLC : integer;
  public
    property isLevee : boolean read FLevee write FLevee;
    property Colonne : word read FColonne write FColonne;
    property Ligne : word read FLigne write FLigne;
    property Espacement : real read FEspacement write FEspacement;
  end;

  TRang = class (TObjectList)
  private
    FNbRangs : byte;
    FLongueur : real;
    FEcartement : real;
    FEspacement : real;
    FSTDEspacement : real;
    FLevee : real;
    FCalculRepartition : boolean;
    FNombreGrainesSemees : word;
    procedure SetGraines (index : integer;Value : TGraine);
    function GetGraines (index : integer) : TGraine;
    function GetEffectifObserve : real;
    procedure SetEffectifObserve (value : real);
    function GetNombreGrainesSemees : word;
  public
    constructor Create;
    property NombreRangs : byte read FNbRangs write FNbRangs;
    property Espacement : real read FEspacement write FEspacement;
    property StdEspacement : real read FStdEspacement write FStdEspacement;
    property Levee : real read FLevee write FLevee;
    property EffectifObserve : real read GetEffectifObserve write SetEffectifObserve;
    property Longueur : real read FLongueur write FLongueur;
    property Ecartement : real read FEcartement write FEcartement;
    property Graines [index : integer] : TGraine read GetGraines write SetGraines; default;
    property NombreGrainesSemees : word read GetNombreGrainesSemees write FNombreGrainesSemees;
    procedure Initialize (Effectif : integer);
    procedure Prepare;
    procedure RepartitionPlanteProp (Proportion : real);
    procedure RepartitionPlante;
    property CalculRepartition : boolean read FCalculRepartition write FCalculRepartition;
    procedure Tri;
  end;

type

  TParcellePanel = class(TCustomPanel)
  private
    { Déclarations privées }
    FRangs : TRang;
    FTaille : word;
    FCouleurGraine : TColor;
    FCouleurGraineNL : TColor;
    function GetCalculRepartition : boolean;
    procedure SetCalculRepartition (value : boolean);
  protected
    { Déclarations protégées }
    procedure Paint; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property Rangs : TRang read FRangs write FRangs;
    procedure Clear;
    procedure DrawRang;
  published
    { Déclarations publiées }
    property Taille : word read FTaille write FTaille;
    property CouleurGraine : TColor read FCouleurGraine write FCouleurGraine;
    property CouleurGraineNL : TColor read FCouleurGraineNL write FCouleurGraineNL;
    property CalculRepartition : boolean read GetCalculRepartition write SetCalculRepartition;
    property Align;
    property Canvas;
    property OnResize;
  end;

function EffectifTheorique (Effectif : integer; Distance : word; Moy,Std : double) : word;

procedure Register;

implementation

uses
  CtnMathTools,FMath,FSpec;

constructor TParcellePanel.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  Caption := '';
  BevelOuter := bvNone;
  Width := 40;
  Height := 120;
  Color := clWhite;
  FTaille := 4;
  FCouleurGraine := clGreen;
  FCouleurGraineNL := clWhite;
  FRangs := TRang.Create;
end;

destructor TParcellePanel.Destroy;
begin
  FRangs.Free;
  inherited Destroy;
end;

procedure TParcellePanel.Paint;
var
  Rect : TRect;

begin
  inherited Paint;
  DrawRang;
end;

procedure TParcellePanel.Clear;
begin
  if FRangs.Count <> 0 then
     FRangs.FreeAll;
  Paint;
end;

function TParcellePanel.GetCalculRepartition : boolean;
begin
  Result := Rangs.CalculRepartition;
end;

procedure TParcellePanel.SetCalculRepartition (value : boolean);
begin
  Rangs.CalculRepartition := value;
end;
  
procedure TParcellePanel.DrawRang;
var
  R : TRect;
  i : integer;
  G : TGraine;
  L,H : integer;
  E : integer;
  CumulEsp : integer;
  ColEnCours : integer;

begin
  if Rangs.Count = 0 then exit;
  R := GetClientRect;
  L := R.Right-R.Left;
  L := L div Rangs.NombreRangs;
  H := R.Bottom-R.Top;
  H := Round (H / (Rangs.Longueur /(Rangs.Espacement/100)));
  CumulEsp := 0;
  ColEnCours := 0;
  with Canvas do
  begin
    Rangs.Tri;
    for i := 0 to Rangs.Count -1 do
    begin
      G := Rangs.Graines[i];
      if G.isLevee then
         begin
           Pen.Color := FCouleurGraine;
           Brush.Color := FCouleurGraine;
           Brush.Style := bsSolid;
         end
       else
         begin
           Pen.Color := FCouleurGraineNL;
           Brush.Color := FCouleurGraineNL;
           Brush.Style := bsSolid;
         end;

      if G.Espacement <> 0 then
         E := Round ((R.Bottom-R.Top) / (Rangs.Longueur /(G.Espacement/100)))
       else
         E := H;

      if ColEnCours <> G.Colonne then
         begin
           CumulEsp := 0;
           ColEnCours := G.Colonne;
         end;

      CumulEsp := CumulEsp+ E;
      Ellipse(round(L*(G.Colonne-0.5)-(Taille div 2)), R.Bottom-CumulEsp-Taille-taille div 2 , round(L*(G.Colonne-0.5))+Taille div 2, R.Bottom-CumulEsp-taille div 2);
    end;
  end;
end;

constructor TRang.Create;
begin
  inherited Create;
end;

procedure TRang.Prepare;
var
  NbGraine : word;
  i,j : integer;

begin
  NbGraine := NombreGrainesSemees;
  if NbGraine = 0 then exit;
  Initialize (NbGraine);
end;

procedure TRang.Initialize (Effectif : integer);
var
  i : integer;

begin
  Clear;
  for i := 0 to Effectif-1 do
       Add (TGraine.Create);
end;

procedure TRang.SetGraines (index : integer; Value : TGraine);
begin
  if index >= Count then
     Add (value)
   else
     Items[index] := Value;
end;

function TRang.GetGraines (index : integer) : TGraine;
var
 i : integer;
 
begin
  Result := nil;
  if Index >= Count then
     for i := 0 to Index-Count+1 do
       Add (TGraine.Create);

  Result := TGraine (Items[index]);
end;

function TRang.GetEffectifObserve : real;
begin
 Result := (round(NombreGrainesSemees * (FLevee/100)));
end;

procedure TRang.SetEffectifObserve (value : real);
begin
end;

procedure TRang.RepartitionPlante;
var
  L : TListeTirage;
  L2 : TListeTirage;
  Rg : TRang;
  NbGraine : word;
  G : TGraine;
  i : integer;
  EffCumul : integer;
  Eff : integer;
  D : word;
  DMin,DMax : word;
  CumulGraine : word;
  CumulDistance : integer;
  lig,col : word;

begin

  if FCalculRepartition then
     begin
       L2 := nil;
       L2 := TirageSerie (NombreGrainesSemees*100,L2);
       Rg := TRang.Create;
       Rg.Initialize (NombreGrainesSemees*100);
       EffCumul := 0;
       DMin := Round (Espacement-(5*StdEspacement));
       DMax := Round (Espacement+(5*StdEspacement));
       for D := DMin to DMax do
       begin
         Eff := EffectifTheorique (NombreGrainesSemees*100,D,Espacement,StdEspacement);
         for i := 1 to Eff do
         begin
           EffCumul := EffCumul + 1;
           if EffCumul <= L2.Count then
              begin
                G := Rg.Graines[L2.AtVal(EffCumul)-1];
                G.Espacement := D;
              end;
         end;
       end;
       L2 := TirageSerie (NombreGrainesSemees*100,L2);
       CumulDistance := 0;
       CumulGraine := 0;
       for i := 0 to Count-1 do
       begin
         G := Graines[i];
         G.Espacement := Rg.Graines[L2.AtVal(i+1)-1].Espacement;
         CumulDistance := CumulDistance + Trunc(G.Espacement);
         if CumulDistance <= (FLongueur*FNbRangs)*100 then
            inc (CumulGraine);
       end;
       NombreGrainesSemees := CumulGraine;
       L2.Free;
// Répartition des rangs
      CumulDistance := 0;
      Col := 1;
      lig := 1;
      for i := 1 to Count do
      begin
        G := Graines [i-1];
        G.Ligne := lig;
        G.Colonne := col;
        CumulDistance := CumulDistance + Trunc(G.Espacement);
        if CumulDistance > (FLongueur)*100 then
           begin
             Lig := 1;
             inc (Col);
             CumulDistance := 0;
           end;
      end;
     end;

//Calcul répartion manques
  L := nil;
  L := TirageSerie (NombreGrainesSemees,L);
  for i := 1 to L.Count do
  begin
    G := Graines [i-1];
    if L.AtVal (i) > EffectifObserve then
       G.IsLevee := false
     else
       G.IsLevee := true;
  end;
  L.Free;
end;

procedure TRang.RepartitionPlanteProp (Proportion : real);
begin
  FLevee := Proportion;
  RepartitionPlante;
end;

function TRang.GetNombreGrainesSemees : word;
begin
  Result := FNombreGrainesSemees;
  if Result <> 0 then exit;
  if FLongueur*FNbRangs*FEspacement = 0 then exit;
  Result := round(FLongueur /(FEspacement/100))*FNbRangs;
end;

procedure TRang.Tri;
label
  SortieBoucle1,
  SortieBoucle2;
var
  Indx, Jndx, Inc : integer;
  Val : integer;
  FVal : TGraine;
  Descendant : boolean;

begin
  Descendant := false;
  FVal := TGraine.Create;
  Inc := 1;
  repeat
    Inc := 3 * Inc + 1
  until Inc > count;

  repeat
    Inc := Inc div 3;
    for Indx := Inc + 1 to count do
    begin
      Val := Graines [Indx-1].IndiceLC;
      FVal.CopyFrom (Graines [Indx-1]);
      Jndx := Indx;
      if Descendant then
         begin
           while Graines [Jndx-Inc-1].IndiceLC < Val do
           begin
              Graines [Jndx-1].CopyFrom (Graines [Jndx-Inc-1]);
              Jndx := Jndx - Inc;
              if Jndx <= Inc then goto SortieBoucle1
           end;
           SortieBoucle1 : Graines [Jndx-1].CopyFrom (FVal);
         end
       else
         begin
           while Graines [Jndx-Inc-1].IndiceLC > Val do
           begin
             Graines [Jndx-1].CopyFrom (Graines [Jndx-Inc-1]);
             Jndx := Jndx - Inc;
             if Jndx <= Inc then goto SortieBoucle2
           end;
           SortieBoucle2 : Graines [Jndx-1].CopyFrom (FVal);
         end;
    end;
  until Inc = 1;
  FVal.Free;
end;

procedure TGraine.CopyFrom (Source : TGraine);
begin
  if Source = nil then exit;
  FLevee := Source.isLevee;
  FEspacement := Source.Espacement;
  FLigne := Source.Ligne;
  FColonne := Source.Colonne;
end;

function TGraine.IndiceLC : integer;
begin
  Result := (Colonne*1000)+Ligne;
end;

function EffectifTheorique (Effectif : integer; Distance : word; Moy,Std : double) : word;
var
  a,b : double;

begin
  a := FNorm((Distance-Moy)/std);
  b := FNorm((Distance+1-Moy)/std);
  Result := Trunc(effectif*(b-a));
end;

procedure Register;
begin
  RegisterComponents('ContrôleHE', [TParcellePanel]);
end;

end.
