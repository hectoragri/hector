
unit RecursDBTreeView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  Forms, Dialogs,db,CtnTreeView,ComCtrls;

type

  TTrinomePtr=^TTrinome;
  TTrinome=packed Record
               Obj:String;
               Prec:String;
               Lib:String;
           End;

  TRecursDBTreeView = class(TCtnTreeView)
  private
      { Déclarations privées }
  protected
    { Déclarations protégées }
     FDataSet:TDataSet;
     FNameIdField:String;
     FNamePrecField:String;
     FNameLibField:String;
    //
    Procedure SetDataSet(Value:TDataSet);
    Procedure SetNameIdField(Value:String);
    Procedure SetNamePrecField(Value:String);
    Procedure SetNameLibField(Value:String);
  public
    { Déclarations publiques }
    Procedure GetNodesFromRecursiveDataSet;
    Property NameLibField:String Read FNamelibField Write SetnameLibField;
    Property NameIdField:String Read FNameIdField Write SetNameidField;
    Property NamePrecField:String read FnamePrecField Write SetNamePrecField;
    Property RecursiveDataSet:TDataSet Read FdataSet Write SetdataSet;

    Constructor create(AOwner:Tcomponent);Override;
    destructor Destroy;Override;
  published
    { Déclarations publiées }

  end;

procedure Register;

implementation

   //IMPORTANT : Activer cette ligne 
  //si on a défini des ressources différentes de l'ancêtre
  {$R RecursDBTreeView.res}



procedure Register;
begin
  RegisterComponents('Supplément', [TRecursDBTreeView]);
end;

{ TRecursDBTreeView }

constructor TRecursDBTreeView.create(AOwner:tcomponent);
begin
  inherited create(AOwner);
end;

destructor TRecursDBTreeView.Destroy;
begin
   FdataSet:=Nil;
   inherited destroy;
end;



procedure TRecursDBTreeView.SetDataSet(Value: TDataSet);
begin
   FdataSet:=Value;
end;

procedure TRecursDBTreeView.SetNameIdField(Value: String);
begin
   FNameIdField:=Value;
end;

procedure TRecursDBTreeView.SetNamePrecField(Value: String);
begin
   FnamePrecField:=Value;
end;


procedure TRecursDBTreeView.SetNameLibField(Value: String);
begin
   FNameLibField:=Value;
end;

procedure TRecursDBTreeView.GetNodesFromrecurSiveDataSet;
VAR
    i:integer;
    Liste:TList;
    Trinome:TTrinome;
    TrinomePtr:TTrinomePtr;
    Cpt:integer;
    niveau:integer;
    NoeudAuNiveau:ARRAY [0..20] OF TTreeNode;

Procedure CreeNoeudEnfant(Maitre:String);
var
  j:Integer;
  Begin
    //Application.ProcessMessages;
    If (maitre='NULL') then
    Begin
      Dec(Niveau);
      Exit; //fin Totale
    End;
     Inc(Niveau);
      For j:=0 to Cpt-1 DO
      Begin
        Trinome:=TTrinomePtr(Liste[j])^;
        If (Trinome.Prec=Maitre) then
        Begin
          NoeudAuNiveau[Niveau]:=items.AddChild(NoeudAuNiveau[Niveau-1],Trinome.Lib);
          NoeudAuniveau[Niveau].data:=Pointer(Trinome.Obj);
          CreeNoeudEnfant(Trinome.Obj);
        End;
      End;
      dec(Niveau);
   End;



begin
   IF not assigned (FdataSet) Then Exit;
    IF FDataSet.FieldCount<2 then EXIT;
     IF NameIdField='' then exit;
      If NamePrecField='' then exit;

   Items.BeginUpdate;
   Items.Clear;
   FdataSet.DisableControls;
   Liste:=TList.Create;

  With FDataSet do
  Begin
     first;
     niveau:=0;
     cpt:=0;
     //Application.ProcessMessages;
     While Not FDataSet.Eof do
     Begin
       New(TrinomePtr);
       Liste.add(TrinomePtr);
       TTrinomePtr(Liste[Cpt])^.Prec:=(FieldByName(NamePrecField).AsString);
       TTrinomePtr(Liste[Cpt])^.obj:=(FieldByName(NameIdField).AsString);
       TTrinomePtr(Liste[Cpt])^.Lib:=(FieldByName(NameLibField).AsString);
       next;
       inc(Cpt);
     End;
  End;
      cpt:=Liste.count; //Nombre de noeuds en fait
    For i:=0 TO Cpt-1 DO  //Cherche
      Begin
         Trinome:=TTrinomePtr(Liste[i])^;
         If Trinome.Prec='NULL' then
         Begin
             NoeudAuNiveau[0]:=items.Add(nil,Trinome.lib);
             CreeNoeudEnfant(Trinome.Obj);
             Break;
         end;
      end;
   Items.EndUpdate;
   FDataSet.EnableControls;
   
  // instructions connexes pour libérer objets aux.
   For i:=0 To Liste.count-1 do
   Begin
     Dispose(Liste[i]);
     Liste[i]:=Nil;
   end;
   Liste.clear;
   Liste.Free;
   Liste:=Nil;
end;


end.
