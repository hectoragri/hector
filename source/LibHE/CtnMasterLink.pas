{ 26/03/2012 20:27:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{$INCLUDE Directives.pas}
{   PROJET : Objets Containers
    unité CtnMasterLink.pas
    Mise à jour le 17/08/1998
    Copyright (c) 95,98 Hervé Escriou,  Ver 6.0   }

unit CtnMasterLink;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,DB,
{$if compilerversion > 30}
{$else}
  DBTables,
{$ifend}
  CtnSysTools,HeCtn;

type
  TMasterLink = class(TForm)
    ListBoxMaster: TListBox;
    ComboBoxDetailIndex: TComboBox;
    ListBoxDetail: TListBox;
    ListBoxMasterFields: TListBox;
    SpeedButton1: TSpeedButton;
    BitBtnOk: TBitBtn;
    BitBtnCancel: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure ComboBoxDetailIndexChange(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure ListBoxMasterClick(Sender: TObject);
    procedure ListBoxMasterFieldsKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BitBtnOkClick(Sender: TObject);
  private
    { Déclarations privées }
{$if compilerversion > 30}
{$else}
    procedure ChangeDetailComboBox (ATable : TTable);
{$ifend}
  public
    { Déclarations publiques }
    FCtnObject : TCustomCtnObject;
    FMasterFields : string;
  end;

var
  MasterLink: TMasterLink;

implementation

{$R *.DFM}

{$if compilerversion > 30}
{$else}
procedure TMasterLink.ChangeDetailComboBox (ATable : TTable);
var
  j : integer;
  S : string;

begin
  with ATable do
  begin
    ListBoxDetail.Items.Clear;
    if ComboBoxDetailIndex.Text = 'Primaire'then
       S := ''
     else
       S := ComboBoxDetailIndex.Text;

// Restaure les liaisons existantes
    for j := 0 to IndexDefs.Count - 1 do
      if IndexDefs.Items [J].Name = S then
         begin
           ListBoxMasterFields.Items.Clear;
           GetDelimitedText(ListBoxDetail.Items,IndexDefs[j].Fields);
         end;
  end;

  if Assigned (FCtnObject.CtnMasterSource) then
     begin
       if Assigned (FCtnObject.CtnMasterSource.Model) then
          FCtnObject.CtnMasterSource.Model.Dataset.GetFieldNames (ListBoxMaster.Items);
     end
   else
     begin
     end;
end;
{$ifend}

procedure TMasterLink.FormShow(Sender: TObject);
var
  i : integer;
  L : TStringList;
  IdName : string;
  s1,s2 : string;
  
begin
  if not Assigned (FCtnObject) then exit;
  FMasterFields := FCtnObject.CtnMasterFields;

  if Assigned (FCtnObject.Model) then
{$if compilerversion > 30}
{$else}
     if FCtnObject.Model.Dataset is TTable then
        with FCtnObject.Model.Dataset as TTable do
        begin
          ComboBoxDetailIndex.Items.Clear;
          IndexDefs.Update;
          for I := 0 to IndexDefs.Count - 1 do
          if (ixPrimary in IndexDefs.Items[i].Options) then
              begin
                IdName := 'Primaire';
                ComboBoxDetailIndex.Items.Add (IdName);
              end
            else
              if (Copy (IndexDefs.Items[i].Name,1,7) = 'PRIMARY') then
                 begin
                   IdName := IndexDefs.Items[i].Name;
                   ComboBoxDetailIndex.Items.Add (IdName);
                 end
              else
                ComboBoxDetailIndex.Items.Add (IndexDefs.Items[i].Name);

          if IndexName ='' then
             ComBoBoxDetailIndex.Text := IdName
           else
             ComBoBoxDetailIndex.Text := IndexName;

          ChangeDetailComboBox (FCtnObject.Model.Dataset as TTable);
        end
      else
{$ifend}
        begin
          FCtnObject.GetFieldNames (ListBoxDetail.Items);
        end;

  if not Assigned (FCtnObject.Model) then
     FCtnObject.GetFieldNames (ListBoxDetail.Items);

  if Assigned (FCtnObject.CtnMasterSource) then
     begin
       if Assigned (FCtnObject.CtnMasterSource.Model) then
          begin
            FCtnObject.CtnMasterSource.Model.Dataset.GetFieldNames (ListBoxMaster.Items);
          end
        else
          begin
            FCtnObject.CtnMasterSource.GetFieldNames (ListBoxMaster.Items);
          end;
     end;

  L := nil;

  // Restaure les laisons existantes
  if FMasterFields <> '' then
     try
       L := TStringList.create;
       GetDelimitedText (L,FMasterFields);
       if (L.Count > 0) and (ListBoxDetail.Items.Count > 0) then
          begin
            for i := 0 to L.Count-1 do
            begin
               s1 := leftPart(l[i]);
               s2 := RightPart(l[i]);
              if S2 = '' then
                 s2 := s1;
//               ListBoxMasterFields.Items.Add (L [i]+';'+ListBoxDetail.Items[i]);
               ListBoxMasterFields.Items.Add (s1+':'+s2);
              ListBoxDetail.Items.Delete (ListBoxDetail.Items.IndexOf (s2));
              ListBoxMaster.Items.Delete (ListBoxMaster.Items.IndexOf (s1));
            end;

(*
            for i := 0 to L.Count-1 do
            begin
              s1 := leftPart(l[i]);
              s2 := RightPart(l[i]);
              if S2 = '' then
                 s2 := s1;
              ListBoxDetail.Items.Delete (ListBoxDetail.Items.IndexOf (s2));
              ListBoxMaster.Items.Delete (ListBoxMaster.Items.IndexOf (s1));
            end;
*)
          end;
     finally
       L.free;
     end;
end;

procedure TMasterLink.ComboBoxDetailIndexChange(Sender: TObject);
begin
  if not Assigned (FCtnObject) then exit;
  if Assigned (FCtnObject.Model) then
{$if compilerversion > 30}
{$else}
     if FCtnObject.Model.Dataset is TTable then
        ChangeDetailComboBox (FCtnObject.Model.Dataset as TTable);
{$ifend}
end;

procedure TMasterLink.SpeedButton1Click(Sender: TObject);
var
  S1,S2 : string;

begin
  if (ListBoxMaster.ItemIndex > -1) and
     (ListBoxDetail.ItemIndex > -1) then
     begin
       with ListBoxMaster do
       begin
         S1 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       with ListBoxDetail do
       begin
         S2 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       ListBoxMasterFields.Items.Add (S1+':'+S2);
     end
   else
  if (ListBoxMaster.Items.Count =0) and
     (ListBoxDetail.ItemIndex > -1) then
     begin
       with ListBoxDetail do
       begin
         S2 := Items [ItemIndex];
         Items.Delete (ItemIndex);
       end;
       ListBoxMasterFields.Items.Add (S2+':'+S2);
     end;
end;

procedure TMasterLink.ListBoxMasterClick(Sender: TObject);
var
  S : string;

begin
  if (ListBoxMaster.ItemIndex > -1) then
     begin
       with ListBoxMaster do
         S := Items [ItemIndex];
       ListBoxDetail.ItemIndex := ListBoxDetail.Items.IndexOf (S);
     end;
end;

procedure TMasterLink.ListBoxMasterFieldsKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  s : string;

begin
  if not Assigned (FCtnObject) then exit;
  if (Key = VK_DELETE) and (ListBoxMasterFields.ItemIndex<> -1) then
     begin
       S := ListBoxMasterFields.Items [ListBoxMasterFields.ItemIndex];
       ListBoxMasterFields.Items.Delete (ListBoxMasterFields.ItemIndex);
{$if compilerversion > 30}
{$else}
       if Assigned (FCtnObject.Model) then
          if FCtnObject.Model.Dataset is TTable then
             ChangeDetailComboBox (FCtnObject.Model.Dataset as TTable);
{$ifend}
     end;
end;

procedure TMasterLink.BitBtnOkClick(Sender: TObject);
var
  i : integer;
  p : integer;
  s : string;

begin
  FMasterFields := '';
  P :=1;
  with ListBoxMasterFields do
  for i := 0 to Items.Count -1 do
  begin
    P :=1;
    s := Items [i];
    if leftPart(s) = rightPart(s) then
       FMasterFields := FMasterFields+leftPart(s)+';'
     else
       FMasterFields := FMasterFields+s+';';

//    FMasterFields := FMasterFields+ctnsystools.ExtractFieldName (s,p,';')+';';
  end;
  FCtnObject.CtnMasterFields := FMasterFields;
end;

end.
