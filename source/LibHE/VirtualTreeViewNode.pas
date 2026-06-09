{ 13/11/2011 16:46:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 15/08/2010 16:32:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/06/2010 11:46:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2007 13:47:14 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 03/12/2003 14:22:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 29/04/2003 17:29:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 25/04/2003 19:22:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{.$i hectorlib.inc}
{ 16/04/2002 16:35:37 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
{   PROJET : Objets interface de VirtualTrees
    unité VirtualTreeViewNode.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit VirtualTreeViewNode;

interface

uses
{$if compilerversion > 30}
  system.UITypes,
{$else}
{$ifend}
  Classes,HeCtn,HeCtnSession,
{$ifndef UseSoapOnly}
  FIBDatabase, FIBQuery,
  FIB,FIBDataset,
{$ifdef UseFIBPlus}
  CtnFIbDB,
{$endif}
{$endif}
  CtnHecRam50Lib,CtnSysTools,CtnDbTools,VirtualTrees;

type
  TVTreeNodeCollection = class;
  TTreeNodeCollectionSortCompare = function(List: TVTreeNodeCollection; Index1, Index2: Integer): Integer;
  TVTreeNode = class (TCollectionItem)
  private
    FRacine : TVTreeNode;
    FTreeNodeProperties : TBitList;
    FVirtualTreeView : TVirtualStringTree;
    FChildNodes : TVTreeNodeCollection;
    FVirtualNode : PVirtualNode;
//    FIdUtilisateur : integer;
//    FEmailUtilisateur : string;
//    FUtilisateur : string;
    FImageIndex : integer;
    FSelectedIndex : integer;
    FNom : string;
    FIdAuteurDossier : integer;
    FDateCreation : TDateTime;
    FCle : string;
    FCleProprietaire : string;
    FIdOrdre : integer;
    FNumItems : integer;

    function GetIdUtilisateur : integer;
    function GetEmailUtilisateur : string;
    function GetUtilisateur : string;
    procedure SetCurrentUser (value : TCtnHecRam50);
    function GetCurrentUser : TCtnHecRam50;
    procedure SetDistantDatabaseAliasname (value : string);
    function GetDistantDatabaseAliasname : string;
    procedure SetInitTreeView (value : boolean);
    function GetInitTreeView : boolean;
    function GetChildLoaded : boolean;
    procedure SetChildLoaded (value : boolean);
    function GetSelected : TVTreeNode;
    procedure SetSelected (value : TVTreeNode);
    function GetParentnode : TVTreeNode;
    function GetVirtualTreeView : TVirtualStringTree;
    procedure SetVirtualTreeView (value : TVirtualStringTree);
    function GetChildcount : integer;
    function GetChilds (index : integer) : TVTreeNode;
    function GetRoot : TVTreeNode;
    procedure SetRoot (value : TVTreeNode);
//    procedure SetIdUtilisateur (value : integer);
    procedure SetCleDossier (Value : integer);
    function GetCleDossier : integer;
    procedure SetCleDossierStr (Value : string);
    function GetCleDossierStr : string;
    function GetCleProprietaireStr : string;
    procedure SetCleProprietaireStr (Value : string);
    procedure SetCleProprietaire (Value : integer);
    function GetCleProprietaire : integer;
    procedure setExpand (value : boolean);
    procedure ReInitVirtualNode;
  public
    constructor Create(Collection: TCollection); override;
    constructor CreateRoot(Collection: TCollection);
    destructor Destroy; override;
    procedure Clear;
    procedure Delete;
    procedure MoveTo (destination : TVTreeNode);
    procedure MoveUp;
    procedure MoveDown;
    property NumItems : integer read FNumItems write FNumItems;
    property VirtualTreeView : TVirtualStringTree read GetVirtualTreeView write SetVirtualTreeView ;
    property DistantDatabaseAliasName : string read GetDistantDatabaseAliasname write SetDistantDatabaseAliasname;
    property ChildNodes : TVTreeNodeCollection read FChildNodes write FChildNodes;
    property ParentNode : TVTreeNode read GetParentNode;
    property InitTreeView : boolean read GetInitTreeview write SetInitTreeView;
    procedure BeginUpdate;
    procedure EndUpdate;
    property Expand : boolean write setExpand;
{$ifdef ver185}
    procedure VSTNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; Text: WideString);
    procedure VSTGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var Text: WideString);
{$else}
    procedure VSTNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; Text: UnicodeString);
    procedure VSTGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType; var Text: UnicodeString);
{$endif}
    procedure VSTExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
    procedure VSTInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode; var InitialStates: TVirtualNodeInitStates);
{$if compilerversion > 30}
    procedure VSTGetImageIndex(Sender: TBaseVirtualTree; Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex; var Ghosted: Boolean; var Index: TImageIndex);
{$else}
    procedure VSTGetImageIndex(Sender: TBaseVirtualTree; Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex; var Ghosted: Boolean; var Index: Integer);
{$ifend}
    procedure LoadFromDatabase (Node : TVTreeNode; ASession : TCtnSession; const ADatabaseAliasName : string; const CleDebut : string); overload; virtual;
    procedure LoadFromDatabase (const CleDebut : string); overload; virtual;
    procedure LoadFromDatabase (Node : TVTreeNode; const CleDebut,CleEnCours : string); overload; virtual;
    procedure SetImageIndex; virtual;
    function SearchNodeNameStrInNode (const AName : string) : TVTreeNode;
    function SearchNodeStr (Cle : string) : TVTreeNode;
    function SearchNodeInt (Cle : integer) : TVTreeNode;
    function AddNode (IdOrdre : integer) : TVTreeNode;
    function InsertNode (index : integer) : TVTreeNode;
    function TreeViewAddNode (IdOrdre : integer): TVTreeNode;
    property Root : TVTreeNode read GetRoot;
    property ChildCount : integer read GetChildCount;
    property Childs [index : integer] : TVTreeNode read GetChilds;
    property VirtualNode : PVirtualNode read FVirtualNode write FVirtualNode;
    property Selected : TVTreeNode read GetSelected write SetSelected;
    property ImageIndex : integer read FImageIndex write FImageIndex;
    property SelectedIndex : integer read FSelectedIndex write FSelectedIndex;
    property CleDossier : integer read GetCleDossier write SetCleDossier;
    property CleDossierStr : string read GetCleDossierStr write SetCleDossierStr;
    property CleProprietaireStr : string read GetCleProprietaireStr write SetCleDossierStr;
    property CleProprietaire : integer read GetCleProprietaire write SetCleProprietaire;
    property NomDossier : string read FNom write FNom;
    property IdUtilisateur : integer read GetIdUtilisateur;
    property Utilisateur : string read GetUtilisateur;
    property IdAuteurDossier : integer read FIdAuteurDossier write FIdAuteurDossier;
    property DateCreation : TDateTime read FDateCreation write FDateCreation;
    property IdOrdre : integer read FIdOrdre write FIdOrdre;
    function IsProprietaireDossier : boolean;
    function IsCousin (DestinationNode : TVTreeNode) : boolean;
    property ChildLoaded : boolean read GetChildLoaded write SetChildLoaded;
    property CurrentUser : TCtnHecRam50 read GetCurrentUser write SetCurrentUser;
    procedure DoSort;
  end;

  TVTreeNodeCollection = class (TCollection)
  private
    FOwnernode : TVTreeNode;
    FSort : boolean;
    function IdOrdreToIndex (idordre : integer) : integer;
    procedure SetSort (value : boolean);
    procedure ExchangeItems(Index1, Index2: Integer);
    procedure QuickSort(L, R: Integer; SCompare: TTreeNodeCollectionSortCompare);
    procedure CustomSort(Compare: TTreeNodeCollectionSortCompare);
  public
    procedure DoSort;
    property Sort : boolean read FSort write SetSort;
  end;

type
  PTVNodeData = ^TTVNodeData;
  TTVNodeData = packed record Node:TVTreeNode end;

const
   IMGOwnerSelected = 18;
   IMGOwnerNotSelected = 16;
   IMGSelected = 19;
   IMGNotSelected = 17;

implementation

uses
  CtnConsts,SysUtils;

 //CtnProperties 0 à 15 possibilités
const
    FChildLoaded =0;
    FModified =1;

var
  FDistantDatabaseAliasname : string;
  FInitTreeView : boolean;
  FOldInitTreeView : boolean;
  FUtilisateur : TCtnHecRam50;

procedure TVTreeNodeCollection.SetSort (value : boolean);
begin
  if Value and (not FSort) then
     begin
       DoSort;
     end;
  FSort := value;
end;

procedure TVTreeNodeCollection.QuickSort(L, R: Integer; SCompare: TTreeNodeCollectionSortCompare);
var
  I, J, P: Integer;
begin
  repeat
    I := L;
    J := R;
    P := (L + R) shr 1;
    repeat
      while SCompare(Self, I, P) < 0 do Inc(I);
      while SCompare(Self, J, P) > 0 do Dec(J);
      if I <= J then
      begin
        ExchangeItems(I, J);
        if P = I then
          P := J
        else if P = J then
          P := I;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if L < J then QuickSort(L, J, SCompare);
    L := I;
  until I >= R;
end;

procedure TVTreeNodeCollection.ExchangeItems(Index1, Index2: Integer);
var
  Node1,Node2 : TCollectionItem;

begin
  Node1 := Items [index1];
  Node2 := Items [index2];
  if index2 > index1 then
     begin
       Node1.Index := index2;
       Node2.Index := index1;
     end
   else
     begin
       Node2.Index := index1;
       Node1.Index := index2;
     end
end;

procedure TVTreeNodeCollection.CustomSort(Compare: TTreeNodeCollectionSortCompare);
begin
  BeginUpdate;
  try
    if (Count > 1) then
       QuickSort(0, Count - 1, Compare);
  finally
    EndUpdate;
  end;
end;

function TreeNodeCollectionAnsiCompare(List: TVTreeNodeCollection; Index1, Index2: Integer): Integer;
begin
(*
  Result := AnsiCompareText(TVTreeNode(List.Items[Index1]).IdOrdre,
                            TVTreeNode(List.Items[Index2]).IdOrdre);
*)
  Result := TVTreeNode(List.Items[Index1]).IdOrdre - TVTreeNode(List.Items[Index2]).IdOrdre;
end;

procedure TVTreeNodeCollection.DoSort;
begin
  CustomSort(TreeNodeCollectionAnsiCompare);
end;

function TVTreeNodeCollection.IdOrdreToIndex (idordre : integer) : integer;
var
  i : integer;
  obj : TVTreeNode;

begin
  Result := Count;
  if idOrdre = -1 then
     begin
       Result := Count;
       exit;
     end;
  for i := 0 to Count-1 do
  begin
    Obj := Items[i] as TVTreeNode;
    if Obj.IdOrdre >= IdOrdre then
       begin
         Result := i;
         Break;
       end;
  end;
end;

constructor TVTreeNode.CreateRoot(Collection: TCollection);
begin
  Create (Collection);
  FRacine := self;
end;

constructor TVTreeNode.Create(Collection: TCollection);
var
  ClassRef: TCollectionItemClass;

begin
  inherited Create (Collection);
  ClassRef := TCollectionItemClass(self.ClassType);
  FChildNodes := TVTreeNodeCollection.Create (ClassRef);
  FChildNodes.Sort := true;
  FChildNodes.FOwnernode := self;
  FIdAuteurDossier := IdUtilisateur;
  FDateCreation := Today;
  if Collection = nil then
     FRacine := self;
end;

destructor TVTreeNode.Destroy;
begin
  if FChildNodes <> nil then
     FChildNodes.Free;
  inherited Destroy;
end;

procedure TVTreeNode.Clear;
begin
  FChildNodes.Clear;
end;

procedure TVTreeNode.LoadFromDatabase (Node : TVTreeNode; ASession : TCtnSession; const ADatabaseAliasName : string; const CleDebut : string);
begin
end;

procedure TVTreeNode.SetImageIndex;
begin
  FImageIndex := IMGNotSelected;
  FSelectedIndex := IMGSelected;
end;

procedure TVTreeNode.LoadFromDatabase (const CleDebut : string);
begin
end;

procedure TVTreeNode.LoadFromDatabase (Node : TVTreeNode; const CleDebut,CleEnCours : string);
begin
end;

function TVTreeNode.InsertNode (index : integer) : TVTreeNode;
var
  ClassRef: TCollectionItemClass;

begin
  if FChildNodes <> nil then
     ClassRef := FChildNodes.ItemClass
   else
     ClassRef := TVTreeNode;

//  Result := ClassRef.Create (nil) as TVTreeNode;
//  Result.Index := Index;
//  FChildNodes.Insert (FChildNodes.IdOrdreToIndex (index));
  Result := FChildNodes.Insert (index) as TVTreeNode;
  Result.FRacine := FRacine;
end;

function TVTreeNode.AddNode (IdOrdre : integer) : TVTreeNode;
var
  ClassRef: TCollectionItemClass;
  i : integer;

begin
  if FChildNodes <> nil then
     ClassRef := FChildNodes.ItemClass
   else
     ClassRef := TVTreeNode;

  i := FChildNodes.IdOrdreToIndex (IdOrdre);
  Result := ClassRef.Create (FChildNodes) as TVTreeNode;
  Result.Index := I;
  Result.IdOrdre := IdOrdre;
  Result.FRacine := FRacine;
end;

(*
procedure TVTreeNode.SetIdUtilisateur (value : integer);
begin
  FIdUtilisateur := value;
  FIdAuteurDossier := FIdUtilisateur;
end;
*)

procedure TVTreeNode.SetCleDossier (Value : integer);
begin
  FCle := PadChLeftStr (IntToStr (Value),'0',8);
end;

procedure TVTreeNode.SetCleDossierStr (Value : string);
begin
  FCle := PadChLeftStr (Value,'0',8);
end;

function TVTreeNode.GetCleDossier : integer;
begin
  if Fcle = '' then
     Result := 0
   else
     Result := StrToInt (FCle);
end;

function TVTreeNode.GetCleDossierStr : string;
begin
  Result := PadChLeftStr (FCle,'0',8);
end;

function TVTreeNode.GetCleProprietaireStr : string;
begin
  Result := PadChLeftStr (FCleProprietaire,'0',8);
end;

procedure TVTreeNode.SetCleProprietaireStr  (value : string);
begin
  FCleProprietaire := PadChLeftStr (Value,'0',8);
end;

function TVTreeNode.GetCleProprietaire : integer;
begin
  if FCleProprietaire = '' then
     Result := 0
   else
     Result := StrToInt(FCleProprietaire);
end;

procedure TVTreeNode.SetCleProprietaire  (value : integer);
begin
  FCleProprietaire := PadChLeftStr (IntToStr (Value),'0',8);
end;

function TVTreeNode.TreeViewAddNode (IdOrdre : integer): TVTreeNode;
var
  i : integer;

begin
  if idOrdre = -1 then
     Result := AddNode (IdOrdre)
   else
     begin
       i := FChildNodes.IdOrdreToIndex (IdOrdre);
       Result := InsertNode (I)

     end;

  if VirtualNode <> nil then
     begin
       if IdOrdre = -1 then
          VirtualTreeView.AddChild (VirtualNode)
        else
          begin
            VirtualTreeView.AddChild (VirtualNode);
            VirtualTreeView.ReinitChildren(VirtualNode,true);

          end;
     end;
end;

function TVTreeNode.GetVirtualTreeView : TVirtualStringTree;
begin
  if FRacine <> nil then
     Result := FRacine.FVirtualTreeView
   else
     Result := nil;
end;

procedure TVTreeNode.SetVirtualTreeView (value : TVirtualStringTree);
begin
  if FRacine <> nil then
     begin
       FRacine.FVirtualTreeView := value;
       with FRacine.FVirtualTreeView do
       begin
         OnExpanding := VSTExpanding;
         onGetImageIndex := VSTGetImageIndex;
         onGetText := VSTGetText;
         onInitNode := VSTInitNode;
         onNewText := VSTNewText;
         NodeDataSize := SizeOf(TTVNodedata);
         RootNodeCount := self.ChildCount;
         fRacine.ReInitVirtualNode;
       end;
     end;
end;

procedure TVTreeNode.ReInitVirtualNode;
var
  i : integer;
  node : TVTreeNode;

begin
  VirtualNode :=nil;
  for i := 0 to ChildCount-1 do
  begin
    node := Childs[i];
    if node <> nil then
       Node.ReInitVirtualNode;
  end;
end;

function TVTreeNode.GetParentNode : TVTreeNode;
begin
  if collection = nil then
     Result := nil
   else
     Result := (Collection as TVTreeNodeCollection).FOwnernode;
end;

function TVTreeNode.GetSelected : TVTreeNode;
var
  data : PTVNodeData;
  Node : PVirtualNode;

begin
  Result := nil;
  if VirtualTreeView <> nil then
     begin
       Node := VirtualTreeView.FocusedNode;
       if node <> nil then
          begin
            Data := VirtualTreeview.GetNodeData (Node);
            Result := Data.Node;
          end
        else
          begin
            node := VirtualTreeView.GetFirstSelected;
            if node <> nil then
               begin
                 Data := VirtualTreeview.GetNodeData (Node);
                 Result := Data.Node;
               end;
          end;
     end;
end;

procedure TVTreeNode.SetSelected (value : TVTreeNode);
var
  OldInitTreeView : boolean;

procedure ExpandSelected (ANode : TVTreeNode);
begin
  if ANode.Parentnode <> nil then
     begin
       ExpandSelected (ANode.ParentNode);
       ANode.VirtualTreeView.Expanded [Anode.VirtualNode] := true;
       ANode.VirtualTreeView.Expanded [Anode.VirtualNode] := false;
     end
   else
     begin
//       Node.VirtualTreeView.FullExpand (node.VirtualNode);
//       Node.VirtualTreeView.FullCollapse (node.VirtualNode);
     end;
  if ANode.Parentnode <> nil then
  ANode.VirtualTreeView.Expanded [ANode.ParentNode.VirtualNode] := true;
//  ANode.VirtualTreeView.Expanded [Anode.VirtualNode] := true;
end;

begin
  if VirtualTreeView <> nil then
     begin
       if value <> nil then
          begin
            OldInitTreeView := InitTreeView;
            InitTreeView := false;
            try
              ExpandSelected (value);
            finally
              InitTreeView := OldinitTreeView;
            end;
            VirtualTreeView.FocusedNode := value.VirtualNode;
            VirtualTreeView.ClearSelection;
            if value.VirtualNode = nil then
               VirtualTreeview.Selected[value.ParentNode.VirtualNode] := true
             else
               VirtualTreeview.Selected[value.VirtualNode] := true;
          end
        else
          VirtualTreeView.FocusedNode := nil;
     end;
end;

procedure TVTreeNode.BeginUpdate;
begin
  FOldInitTreeView := InitTreeview;
  InitTreeView := false;
  if VirtualTreeView <> nil then
     VirtualTreeView.BeginUpdate;
end;

procedure TVTreeNode.EndUpdate;
begin
  InitTreeView := FoldInitTreeView;
  if VirtualTreeView <> nil then
     VirtualTreeView.EndUpdate;
end;

(*
procedure TVTreeNode.SetSelected (value : TVTreeNode);

procedure ExpandSelected (Node : TVTreeNode);
begin
  if (Node.Parentnode <> nil) and (Node.ParentNode.VirtualNode <> nil) then
     begin
       ExpandSelected (Node.ParentNode);
       Node.VirtualTreeView.Expanded [node.VirtualNode] := true;
     end
   else
     begin
       Node.VirtualTreeView.FullExpand (node.VirtualNode);
       Node.VirtualTreeView.FullCollapse (node.VirtualNode);
     end;
end;

procedure ExpandSelectedOnly (Node : TVTreeNode);
begin
  if (Node.Parentnode <> nil) and (Node.ParentNode.VirtualNode <> nil) then
     begin
       ExpandSelectedOnly (Node.ParentNode);
       Node.VirtualTreeView.Expanded [node.VirtualNode] := true;
     end
   else
     Node.VirtualTreeView.Expanded [node.VirtualNode] := true;

end;

begin
  if VirtualTreeView <> nil then
     try
       BeginUpdate;
       if value <> nil then
          begin
            ExpandSelected (value);
            if value.VirtualNode <> nil then
               begin
                 VirtualTreeView.FocusedNode := value.VirtualNode;
                 VirtualTreeView.ClearSelection;
                 VirtualTreeView.FullCollapse (nil);
                 VirtualTreeview.Expanded[value.VirtualNode] := true;
                 ExpandSelectedOnly (Value);
                 VirtualTreeview.Selected[value.VirtualNode] := true;
               end;
            if Assigned (VirtualTreeView.OnChange) then
               VirtualTreeView.OnChange (VirtualTreeView,Value.VirtualNode);

          end
        else
          VirtualTreeView.FocusedNode := nil
     finally
       EndUpdate;
     end;
end;

procedure TVTreeNode.BeginUpdate;
begin
  if VirtualTreeView <> nil then
     VirtualTreeView.BeginUpdate;
end;

procedure TVTreeNode.EndUpdate;
begin
  if VirtualTreeView <> nil then
     VirtualTreeView.EndUpdate;
end;
*)

procedure TVTreeNode.Delete;
var
  NodeTmp : TVTreeNode;

begin
  BeginUpdate;
  NodeTmp := nil;
  try
    if VirtualTreeView <> nil then
       begin
         VirtualTreeView.DeleteNode(VirtualNode);
         if ParentNode.ChildCount = 1 then
            NodeTmp := ParentNode
          else
            begin
              if index+1 < ParentNode.ChildCount then
                 NodeTmp := ParentNode.ChildNodes.Items [self.index+1] as TVTreeNode
               else
                 NodeTmp := ParentNode.ChildNodes.Items [Index-1] as TVTreeNode;
            end;

       end;
    ParentNode.ChildNodes.Delete (index);
  finally
    EndUpdate;
    Selected := NodeTmp;
  end;
end;

procedure TVTreeNode.MoveUp;
var
 ns : TVTreeNode;

begin
  if self.Index > 0 then
     begin
       BeginUpdate;
       try
         ns := self.ParentNode.Childs[self.index-1];
         VirtualTreeView.DeleteNode(self.VirtualNode);
         self.VirtualNode := nil;
         self.Index := self.Index-1;
         if ParentNode.VirtualNode <> nil then
            VirtualTreeView.InsertNode(ns.VirtualNode,amInsertBefore);
         selected := nil;
       finally
         EndUpdate;
       end;
       selected := self;
     end;
end;

procedure TVTreeNode.MoveDown;
var
 ns : TVTreeNode;

begin
  if self.Index < ParentNode.ChildCount-1 then
     begin
       BeginUpdate;
       try
         ns := self.ParentNode.Childs[self.index+1];
         VirtualTreeView.DeleteNode(self.VirtualNode);
         self.VirtualNode := nil;
         self.Index := self.Index+1;
         if ParentNode.VirtualNode <> nil then
            VirtualTreeView.InsertNode(ns.VirtualNode,amInsertAfter);
         selected := nil;
       finally
         EndUpdate;
       end;
       selected := self;
     end;
end;

procedure TVTreeNode.MoveTo (destination : TVTreeNode);
begin
  Collection := destination.ChildNodes;
  VirtualTreeView.MoveTo(VirtualNode, Destination.VirtualNode,amAddChildLast,false);
end;

function TVTreeNode.GetChildCount : integer;
begin
  if ChildLoaded then
     Result := FChildNodes.Count
   else
     Result := FNumItems;
end;

function TVTreeNode.GetRoot : TVTreeNode;
begin
  if FRacine = nil then
     Result := self
   else
     Result := FRacine;
end;

procedure TVTreeNode.SetRoot (value : TVTreeNode);
begin
  FRacine := value;
end;

function TVTreeNode.GetChilds (index : integer) : TVTreeNode;
begin
  if index < FChildNodes.Count then
     Result := FChildNodes.Items[index] as TVTreeNode
   else
     Result := nil;
end;

function TVTreeNode.SearchNodeNameStrInNode (const AName : string) : TVTreeNode;
var
  i : integer;
  nds,nd : TVTreeNode;

  function CompareCle (const Cle1,Cle2 : string) : boolean;
  begin
    Result := (Cle1 = cle2);
  end;

begin
  Result := nil;
  if CompareCle (FNom,AName) then
     Result := self
   else
     begin
       for i := 0 to ChildCount-1 do
       begin
         nd := Childs[i];
         if nd <> nil then
            begin
              if CompareCle (nd.NomDossier,AName) then
                 begin
                   Result := nd;
                   Break;
                 end;
            end;
       end;
     end;
end;

function TVTreeNode.SearchNodeInt (Cle : integer) : TVTreeNode;
begin
  Result := SearchNodeStr(PadChLeftStr (IntToStr (cle),'0',8));
end;

function TVTreeNode.SearchNodeStr (Cle : string) : TVTreeNode;
var
  i : integer;
  nds,nd : TVTreeNode;

  function CompareCle (const Cle1,Cle2 : string) : boolean;
  begin
    Result := (Cle1 = cle2);
  end;

begin
  Result := nil;
  if CompareCle (FCle,cle) then
     Result := self
   else
     begin
       for i := 0 to ChildCount-1 do
       begin
         nd := Childs[i];
         if nd <> nil then
            nds := nd.SearchNodeStr (cle)
          else
            nds := nil;
         if nds <> nil then
            begin
              Result := nds;
              Break;
            end;
       end;
     end;
end;


{$ifdef ver185}
procedure TVTreeNode.VSTNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; Text: WideString);
{$else}
procedure TVTreeNode.VSTNewText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; Text: UnicodeString);
{$endif}
var
  Data: PTVNodeData;

begin
  inherited;
  Data := Sender.GetNodeData(Node);
  if Assigned(Data) then
     Data.Node.NomDossier := Text;
end;

{$ifdef ver185}
procedure TVTreeNode.VSTGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var Text: WideString);
{$else}
procedure TVTreeNode.VSTGetText(Sender: TBaseVirtualTree; Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var Text: UnicodeString);
{$endif}
var
  Data: PTVNodeData;

begin
  Data := Sender.GetNodeData(Node);
  if Assigned(Data) then
     if Data.Node <> nil then
        Text := Data.Node.NomDossier;
end;

procedure TVTreeNode.VSTExpanding(Sender: TBaseVirtualTree; Node: PVirtualNode; var Allowed: Boolean);
var
  Data : PTVNodeData;
  i : integer;

begin
  if InitTreeView then
     begin
       Data := Sender.GetNodeData(Node);
       if Data.Node <> nil then
          if not Data.Node.ChildLoaded then
             begin
               Data.Node.ChildNodes.Clear;
               Sender.DeleteChildren(Node);
               Data.Node.LoadFromDatabase ('');
               Data.Node.DoSort;
               if Data.Node.ChildCount = 0 then
                  Allowed := false;
               if not Data.Node.ChildLoaded then
                  begin
                    Allowed := false;
                    exit;
                  end;
             end;
     end;
  if not Sender.ChildrenInitialized[Node] then
     begin
       Data := Sender.GetNodeData(Node);
       if InitTreeView and (not Data.Node.ChildLoaded) then
          begin
            Allowed := false;
            exit;
          end;
       for i := 0 to Data.Node.ChildCount-1 do
         Sender.AddChild(Node);
     end


(*
  if not Sender.ChildrenInitialized[Node] then
     begin
       Data := Sender.GetNodeData(Node);
       for i := 0 to Data.Node.ChildCount-1 do
         Sender.AddChild(Node);
     end;
*)
end;

procedure TVTreeNode.VSTInitNode(Sender: TBaseVirtualTree; ParentNode, Node: PVirtualNode;
  var InitialStates: TVirtualNodeInitStates);
var
  Data: PTVNodeData;
  P,I : TVTreeNode;

begin
  if (ParentNode = sender.RootNode) or (ParentNode = nil) then
     P := Root
   else
     begin
       Data := sender.GetNodeData (ParentNode);
       P := Data.Node;
     end;

  I := P.Childs[node.Index];
  if i = nil then exit;

  { Now set all the data the Treeview needs plus our link to the node }
  Data := sender.GetNodeData (Node);
  Data.Node := I;
  I.VirtualNode := Node;

  if I.ChildCount > 0 then
     Include(InitialStates,ivsHasChildren)
   else
     Exclude(InitialStates,ivsHasChildren);
//      CheckState:=I.CheckState;
end;

{$if compilerversion > 30}
procedure TVTreeNode.VSTGetImageIndex(Sender: TBaseVirtualTree; Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  var Ghosted: Boolean;var Index: TImageIndex);
{$else}
procedure TVTreeNode.VSTGetImageIndex(Sender: TBaseVirtualTree; Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  var Ghosted: Boolean;var Index: Integer);
{$ifend}

var
  Data: PTVNodeData;

begin
  Data := Sender.GetNodeData(Node);
  if Assigned(Data) then
(*
    ikNormal,
    ikSelected,
    ikState,
    ikOverlay
*)
  if Assigned (Data.Node) then
  case Kind of
   ikNormal : Index := Data.Node.ImageIndex;
   ikSelected : Index := Data.Node.SelectedIndex;
  end;
end;

function TVTreeNode.IsProprietaireDossier : boolean;
begin
  if FIdAuteurDossier = 0 then
     Result := true
   else
//     Result := (FIdAuteurDossier = FIdUtilisateur);
     begin
       if FUtilisateur = nil then
          Result := false
        else
          Result := (FUtilisateur.IsMemberOfGroup (FIdAuteurDossier));
     end;
end;

function TVTreeNode.IsCousin (DestinationNode : TVTreeNode) : boolean;
var
  i : integer;
  n : TVTreeNode;

begin
  Result := false;
  for i := 0 to ChildCount -1 do
  begin
    n := Childs [i];
    if n = DestinationNode then
       begin
         Result := true;
         exit;
       end;
    if n <> nil then
       Result := n.IsCousin (DestinationNode);
    if Result then exit;
  end;
end;

function TVTreeNode.GetChildLoaded: boolean;
begin
  Result :=  wBitIsSet (FTreeNodeProperties,FChildLoaded);
end;

procedure TVTreeNode.SetChildLoaded(value: boolean);
begin
  SetBitValue (FTreeNodeProperties,FChildLoaded,value);
end;

procedure TVTreeNode.setExpand (value : boolean);
begin
  if VirtualNode <> nil then
     VirtualTreeView.Expanded [VirtualNode] := value;
end;

procedure TVTreeNode.SetInitTreeView (value : boolean);
begin
  FinitTreeView := value;
end;

function TVTreeNode.GetInitTreeView : boolean;
begin
  Result := fInitTreeView;
end;

procedure TVTreeNode.DoSort;
var
  i : integer;
  Node : TVTreeNode;

begin
  FChildNodes.DoSort;
  for i := 0 to FChildNodes.Count -1 do
  begin
    Node := FChildNodes.Items[i] as TVTreeNode;
    if Node <> nil then
       Node.DoSort;
  end;
end;

procedure TVTreeNode.SetDistantDatabaseAliasname (value : string);
begin
  FDistantDatabaseAliasName := value;
end;

function TVTreeNode.GetDistantDatabaseAliasname : string;
begin
  Result := fDistantDatabaseAliasName;
end;

procedure TVTreeNode.SetCurrentUser (value : TCtnHecRam50);
begin
  FUtilisateur := value;
end;

function TVTreeNode.GetCurrentUser : TCtnHecRam50;
begin
  Result := FUtilisateur;
end;

function TVTreeNode.GetIdUtilisateur : integer;
begin
  if FUtilisateur = nil then
     Result := 0
   else
     Result := FUtilisateur.IdUser;
end;

function TVTreeNode.GetEmailUtilisateur : string;
begin
  if FUtilisateur = nil then
     Result := ''
   else
     Result := FUtilisateur.EMail;
end;

function TVTreeNode.GetUtilisateur : string;
begin
  if FUtilisateur = nil then
     Result := ''
   else
     Result := FUtilisateur.Utilisateur;
end;


Initialization
  FDistantDatabaseAliasName := stAliasInternet_base;
  FInitTreeView := false;
  FOldInitTreeView := false;
  FUtilisateur := nil;
end.

function CaptureNodeLevel (Tree: TBaseVirtualTree; Node: PVirtualNode): string;
var
   ParentNode : PVirtualNode;

 begin
   if (Node <> nil) and (Node <> Tree.RootNode) then
   begin
     Result := IntToStr (Node^.Index);

     ParentNode := Node^.Parent;
     while (ParentNode <> Tree.RootNode) and (ParentNode <> nil) do
     begin
       Node := ParentNode;
       Result := IntToStr (Node^.Index) + '.' + Result;

       ParentNode := Node^.Parent;
     end;
   end
   else
     Result := '';
 end;



