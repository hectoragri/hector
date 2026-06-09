{ 08/12/2005 18:09:34 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit ClusterNodes;

interface

uses
  classes,Collection;

type
TClustNode = class;
TClustNodeList = class (TObjectList)
private
  fRacine : TClustNode;
  function search (ANom : string) : TClustNode;
  procedure SwapNode (ANode : TClustNode);
public
  constructor Create;
  destructor Destroy; override;
//  function AddNode (ANomParent,Anom : string; APoids : integer; AValeur : double): TClustNode;
  function AddNode(ANom, AnomComp1,aNomComp2: string; APoids: integer; AValeur: double): TClustNode;
  property Racine : TClustNode read fRacine;
  function AsText : string;
end;

TClustNode = class (TObject)
private
  fParent : tclustNode;
  fbenjamin : tclustNode;
  faine : tclustNode;
  fNom : string;
  fPoids : integer;
  fvaleur : double;
  function GetBenjamin : TClustNode;
  function GetAine : TClustNode;
public
  constructor Create (aParent : TClustNode);
  property Parent : TClustNode read fParent;
  property Benjamin : TClustNode read GetBenjamin;
  property Aine : TClustNode read GetAine;
  property Nom : string read fnom write fnom;
  property Poids : integer read fPoids write fPoids;
  property Valeur : double read fValeur write fValeur;
end;

implementation

uses
  sysUtils;

{ TClustNodeList }
function TClustNodeList.AsText : string;
var
  i : integer;
  node : TClustNode;

begin
  Result := '';
  for i := count -1 downto 0 do
  begin
    node := TClustNode(self.Items[i]);
    if node.Valeur = 0 then
       Result := Result +'+'+node.Nom;
    if node.Parent <> nil then
       Result := Result+':'+FloatToStr(node.parent.Valeur);
  end;
end;

function TClustNodeList.AddNode(ANom, AnomComp1,aNomComp2: string; APoids: integer; AValeur: double): TClustNode;
var
  node,n1,n2 : TClustNode;

begin
  if self.count = 0 then
     begin
       fRacine := TClustNode.Create (nil);
       fracine.fNom := Anom;
       Add(fRacine);
     end;

  node := search (ANom);
  if node <> nil then
     begin
       if node.Parent = nil then
          begin
            node.fPoids := APoids;
            node.fValeur := aValeur;
          end
        else
          begin
            node.fPoids := APoids;
            node.fValeur := aValeur;

            n1 := node.Parent.Aine;
            n2 := node.Parent.Benjamin;
            if n1.Valeur < n2.Valeur then
               swapNode (node.Parent);
          end;

       n1 := node.Benjamin;
       if n1 = nil then
          begin
            n1 := TClustNode.Create(node);
            self.Add(n1);
            n1.Nom := ANomComp1;
            node.fBenjamin := n1;
          end;
       n2 := node.Aine;
       if n2 = nil then
          begin
            n2 := TClustNode.Create(node);
            self.Add(n2);
            n2.Nom := ANomComp2;
            node.fAine := n2;
          end;
     end;
  Result := node;
end;

procedure TClustNodeList.SwapNode (ANode : TClustNode);
var
  n1,n2 : TClustNode;
begin
  n1 := ANode.Aine;
  n2 := ANode.Benjamin;
  ANode.fAine := n2;
  ANode.fBenjamin := n1;
end;

(*
function TClustNodeList.AddNode(ANomParent, Anom: string; APoids: integer; AValeur: double): TClustNode;
var
  node,n1,n2 : TClustNode;

begin
  node := search (ANomParent);
  if node <> nil then
     begin
       n1 := node.Benjamin;
       if n1 = nil then
          begin
            n1 := TClustNode.Create;
            self.Add(n1);
            n1.Nom := ANom;
            n1.fPoids := APoids;
            n1.fValeur := aValeur;
          end
        else
          begin
            if n1.Valeur > AValeur then
               begin
                 n2 := n1;
                 n1 := TClustNode.Create;
                 self.Add(n1);
                 n1.Nom := ANom;
                 n1.fPoids := APoids;
                 n1.fValeur := aValeur;
               end
             else
               begin
                 n2 := TClustNode.Create;
                 self.Add(n2);
                 n2.Nom := ANom;
                 n2.fPoids := APoids;
                 n2.fValeur := aValeur;
               end;
          end;
     end;
end;
*)

constructor TClustNodeList.Create;
begin
  inherited Create;
  DestroyObjects:= true;
(*
  fRacine := TClustNode.Create;
  fracine.fNom := 'racine';
  Add(fRacine);
*)
end;

destructor TClustNodeList.Destroy;
begin
  inherited;
end;

function TClustNodeList.search(ANom: string): TClustNode;
var
  i : integer;

begin
  for i := 0 to count-1 do
  begin
    Result := TClustNode(self.Items[i]);
    if compareText (ANom, Result.fnom) = 0 then
       exit;
    result := nil;
  end;
end;

{ TClustNode }

constructor TClustNode.Create (aParent : TClustNode);
begin
  inherited Create;
  fParent := aParent;
end;
  
function TClustNode.GetAine: TClustNode;
begin
  Result := fAine;
end;

function TClustNode.GetBenjamin: TClustNode;
begin
  Result := fBenjamin;
end;

end.
 