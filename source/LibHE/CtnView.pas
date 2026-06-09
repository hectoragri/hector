{$INCLUDE Directives.pas}
{   PROJET : Objets Containers
    unité CtnView.pas
    Mise à jour le 17/08/1998
    Copyright (c) 95,98 Hervé Escriou,  Ver 6.0   }

unit CtnView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls,CtnExecPanel,DbCtrls,ComCtrls,Db,DBGridVertPlus,HeCtn;

type
  TCtnView = class(TPanel)
  private
    { Déclarations privées }
    FTreeView: TTreeView;
    FCtnExec : TCtnExec;
    FPanel : TPanel;
    FSplitter: TSplitter;
    FNavigator : TDBNavigator;
    FGrid: TDBControlGridVert;
    FCtnDatasource : TDatasource;
    FCtnObject : TCustomCtnObject;
    FCtnDataset : TCtnDataset;
    FDatasource : TDatasource;
    FCurCtnDataset : TCustomCtnDataset;
    procedure SetCtnObject (value: TCustomCtnObject);
    procedure SetCtnDatasource (value: TDatasource);
    procedure ChangeCtnObject (AValue : TCustomCtnObject);
  protected
    { Déclarations protégées }
    procedure Notification (AComponent: TComponent; Operation: TOperation); override;
    property CtnObject : TCustomctnObject read FCtnObject write SetCtnObject;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure Loaded; override;
    procedure RefreshView (Node : TTreeNode; value: TCustomCtnObject);
    procedure TreeViewChange(Sender: TObject; Node: TTreeNode);
    procedure CtnLinkChange(Sender: TObject);
    procedure Refresh;
  published
    { Déclarations publiées }
    property Datasource : TDatasource read FCtnDatasource write SetCtnDatasource;
  end;


implementation

constructor TCtnView.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  Height := 250;
  Width := 450;
  FPanel := TPanel.Create (self);
  with FPanel do
  begin
    Parent := self;
    Align := alLeft;
  end;
  FCtnExec := TCtnExec.Create (self);
  with FCtnExec do
  begin
    Parent := FPanel;
    Align := alTop;
    Flat := true;
    VisibleButtons := [nbLoad, nbLoadCurrent, nbStore];
    ShowHint := true;
  end;
  FTreeView := TTreeView.Create (self);
  with FTreeView do
  begin
    Parent := FPanel;
    Align := alClient;
    OnChange := TreeViewChange;
  end;
  FSplitter:= TSplitter.Create (self);
  with FSplitter do
  begin
    Parent := self;
    Left := FPanel.Left + FPanel.Width + 1;
    Align := FPanel.Align;
  end;
  FPanel := TPanel.Create (self);
  with FPanel do
  begin
    Parent := self;
    Align := alClient;
  end;
  FNavigator := TDBNavigator.Create (FPanel);
  with FNavigator do
  begin
    Parent := FPanel;
    Align := alTop;
    Flat := true;
    VisibleButtons := [nbDelete, nbEdit, nbPost, nbCancel, nbRefresh];
    ShowHint := true;
  end;

  FGrid:= TDBControlGridVert.Create (FPanel);
  FGrid.Parent := FPanel;
  FGrid.Align := alClient;
  FGrid.Color := clWhite;
  FGrid.Defaultdrawing := false;
  FCtnDataset := TCtnDataset.Create (self);
  FCtnDataset.Active := true;
  FDatasource := TDatasource.Create (self);
  FCurCtnDataset := FCtnDataset;
  FDataSource.DataSet := FCurCtnDataSet;
  FGrid.DataSource := FDatasource;
  FNavigator.Datasource := FDataSource;
end;

destructor TCtnView.Destroy;
begin
  inherited Destroy;
end;

procedure TCtnView.Loaded;
begin
  inherited Loaded;
  FGrid.InitialiseDone := true;
  if not (csDesigning in ComponentState) then
     begin
       CtnObject := GetCtnObjectFromDatasource (FCtnDatasource);
       Refresh;
     end;  
end;

procedure TCtnView.Notification (AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove) then
     if (AComponent = CtnObject) then
     CtnObject := nil
   else
     if (AComponent = FCtnDatasource) then
     Datasource := nil;
end;

procedure TCtnView.SetCtnObject (value: TCustomCtnObject);
begin
  if FCtnObject <> Value then
     begin
       if Assigned (FCtnObject) then
          FCtnObject.OnCtnLinkChange := nil;
       FCtnObject := Value;
       if Value <> nil then Value.FreeNotification(Self);
       FCtnExec.CtnObject := Value;
       if Assigned (FCtnObject) then
          FCtnObject.OnCtnLinkChange := CtnLinkChange;
     end;
end;

procedure TCtnView.SetCtnDatasource (value: TDatasource);
begin
  if FCtnDatasource <> Value then
     begin
       FCtnDatasource := Value;
       if Value <> nil then Value.FreeNotification(Self);
       if csDesigning in ComponentState then
          begin
            FCtnObject := GetCtnObjectFromDatasource (Value);
            CtnObject := FCtnObject;
            Refresh;
          end;
     end;
end;

procedure TCtnView.ChangeCtnObject (AValue : TCustomCtnObject);
begin
  FGrid.InplaceEditorsDestroy;
  if not Assigned (AValue) then
     begin
       FCurCtnDataset := FCtnDataset;
       FCurCtnDataset.CtnObject := AValue;
       FDatasource.Dataset := FCurCtnDataset;
       exit;
     end;

  if Assigned (AValue.CtnDataset) then
     begin
       FCurCtnDataset := AValue.CtnDataset;
     end
   else
     begin
       FCurCtnDataset := FCtnDataset;
     end;
  FCurCtnDataset.CtnObject := AValue;
  FDatasource.Dataset := FCurCtnDataset;
end;

procedure TCtnView.RefreshView(Node : TTreeNode; value: TCustomCtnObject);
var
  ilig : integer;
  ObjTemp : TCustomCtnObject;
  TreeN : TTreeNode;
  RootNode : TTreeNode;

  function ObjectExist (AName : string) : boolean;
  var
    i : integer;
  begin
    Result := false;
    for i := 0 to FTreeView.Items.Count -1 do
      if FTreeView.Items [i].Text = AName then
         begin
           Result := true;
           Break;
         end;
  end;

begin
  RootNode := Node;
  if Assigned (Value) then
     begin
       if not ObjectExist (Value.Name) then
          RootNode := FTreeView.Items.AddObject (Node,Value.Name,Value);
       if Assigned (Value.CtnList) then
          if csDesigning in ComponentState then
             begin
               ObjTemp := Value.CtnList.CtnDetail;
               if Assigned (ObjTemp) then
                  begin
                    TreeN := FTreeView.Items.AddChildObject (RootNode,ObjTemp.Name,ObjTemp);
                    RefreshView (TreeN,ObjTemp);
                  end;
             end
          else
          for ILIG := 0 to Value.CtnList.Count -1 do
          begin
            ObjTemp := Value.CtnList.ObjectItems [ILIG];
            TreeN := FTreeView.Items.AddChildObject (RootNode,ObjTemp.Name,ObjTemp);
            RefreshView (TreeN,ObjTemp);
          end;
       if Assigned (Value.CtnObjectNodes) then
          for ILIG := 0 to Value.CtnObjectNodes.Count -1 do
          begin
            ObjTemp := Value.CtnObjectNodes.ObjectItems [ILIG];
            TreeN := FTreeView.Items.AddObject (RootNode,ObjTemp.Name,ObjTemp);
            RefreshView (TreeN,ObjTemp);
          end;
     end;
end;

procedure TCtnView.TreeViewChange(Sender: TObject; Node: TTreeNode);
var
  Ctn : TCustomCtnObject;

begin
  Ctn := TCustomCtnObject (Node.Data);
  if FCurCtnDataset.CtnObject <> Ctn then
     begin
       if Assigned (Ctn) then
          begin
            if Assigned (Ctn.CtnParentList) then
               begin
                 if FCurCtnDataset.CtnObject <> Ctn.CtnParentList.CtnDetail then
                    begin
                      ChangeCtnObject (Ctn.CtnParentList.CtnDetail);
                    end;
                 FCurCtnDataset.RecNo := Ctn.CtnParentList.IndexOfObject (Ctn)+1;
                 FCurCtnDataset.CtnObject._CopyContentFrom (Ctn,true);
               end
             else
               if FCurCtnDataset.CtnObject <> Ctn then
                  begin
                    ChangeCtnObject (Ctn);
                  end;
          end;
     end;
end;

procedure TCtnView.CtnLinkChange(Sender: TObject);
begin
  Refresh;
end;

procedure TCtnView.Refresh;
begin
  FCurCtnDataset.DisableControls;
  FTreeView.Items.beginUpdate;
  FTreeView.Items.Clear;
  if Assigned (FCtnObject) then
     begin
       RefreshView (nil,FCtnObject);
     end
   else
     begin
       FGrid.InplaceEditorsDestroy;
       FCurCtnDataset.CtnObject := nil;
     end;

  with FTreeView do
  begin
    Selected := Items.GetFirstNode;
    FullExpand;
  end;
  FTreeView.Items.EndUpdate;
  FCurCtnDataset.EnableControls;
end;

end.
