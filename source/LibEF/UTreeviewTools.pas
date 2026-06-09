{ 24/05/2015 18:06:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 23/05/2015 22:08:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
unit UTreeviewTools;

interface

uses comctrls;

Procedure AddNode(tv : TTreeview; const ParentNodeName : string; const NodeName : string; const SelectedIndex : integer; const ImageIndex : integer);
Procedure SelectNode(tv : TTreeview; const NodeName : string);
Procedure DeleteChildNodes(tv : TTreeview; const ParentNodeName : string);
Procedure DeleteOneChildNode(tv : TTreeview; const ParentNodeName, NodeName : string);
Procedure RenameOneChildNode(tv : TTreeview; const ParentNodeName, OldNodeName, NewNodeName : string);

implementation


Procedure AddNode(tv : TTreeview; const ParentNodeName : string; const NodeName : string; const SelectedIndex : integer; const ImageIndex : integer);
var
 i : integer;
 aTreenode : Ttreenode;
begin
  if (ParentNodeName = '') then
    begin
      // Ajout au noeud racine
      aTreenode := tv.Items.add(nil, NodeName); { Ajoute un noeud à la racine }
      aTreenode.SelectedIndex := SelectedIndex;
      aTreenode.ImageIndex := ImageIndex;
    end
  else
    // recherche du noeud parent dans le treeview :
    for i:= 0 to tv.Items.Count-1 do
    begin
      if (tv.Items[I].Text = ParentNodeName) then
        begin
          aTreenode :=  TTreenode(tv.Items[I]);
          // ajout
          tv.Items.AddChild(aTreenode, NodeName);
          aTreenode.GetLastChild.SelectedIndex := SelectedIndex;
          aTreenode.GetLastChild.ImageIndex := ImageIndex;
          break;
        end;
    end;
end;

Procedure SelectNode(tv : TTreeview; const NodeName : string);
var
 i : integer;
begin
    for i:= 0 to tv.Items.Count-1 do
    begin
      if (tv.Items[I].Text = NodeName) then
        begin
          TTreenode(tv.Items[I]).Selected := true;
          break;
        end;
    end;
end;

Procedure DeleteChildNodes(tv : TTreeview; const ParentNodeName : string);
var
 I : integer;
 J : integer;
 aNode : TTreenode;
begin
  for i:= 0 to tv.Items.Count-1 do
  begin
    if (tv.Items[I].Text = ParentNodeName) then
       begin
         while (tv.items[I].count <> 0) do
          tv.items.delete(tv.Items[I].Item[0]);

         break;
       end;
  end;
end;

Procedure DeleteOneChildNode(tv : TTreeview; const ParentNodeName, NodeName : string);
var
 I : integer;
 J : integer;
begin
    for i:= 0 to tv.Items.Count-1 do
    begin
      if (tv.Items[I].Text = ParentNodeName) then
        begin

          for j := 0 to tv.items[I].count-1 do
            begin
              if (tv.Items[I].Item[J].Text = NodeName) then
                begin
                  TTreenode(tv.Items[I].Item[J]).Delete;
                  exit;
                end
            end;
        end;
    end;
end;

Procedure DeleteOneNode(tv : TTreeview; const NodeName : string);
var
  i : integer;
begin
    // Supprime le premier noued recontré portant le nom "NodeName"
    for i:= 0 to tv.Items.Count-1 do
    begin
      if (tv.Items[I].Text = NodeName) then
          begin
            TTreenode(tv.Items[I]).Delete;
            break;
          end;

    end;
end;


Procedure RenameOneChildNode(tv : TTreeview; const ParentNodeName, OldNodeName, NewNodeName : string);
var
 I : integer;
 J : integer;
begin
    if ( OldNodeName = NewNodeName ) then Exit;
    for i:= 0 to tv.Items.Count-1 do
    begin
      if (tv.Items[I].Text = ParentNodeName) then
        begin

          for j := 0 to tv.items[I].count-1 do
            begin
              if (tv.Items[I].Item[J].Text = OldNodeName) then
                begin
                  TTreenode(tv.Items[I].Item[J]).Text := NewNodeName;
                  Break;
                end;
            end;

          break;
        end;
    end;

end;

end.
