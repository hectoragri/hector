{ 17/05/2004 15:04:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/05/2004 15:02:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/12/2003 12:36:23 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/09/2003 11:38:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2003 17:05:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2003 15:34:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 21/05/2003 18:40:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 21/05/2003 16:49:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{   PROJET : HECTOR
    unité CtnReg.pas
    Mise à jour le 05/01/1996
    Copyright (c) 95,98 Hervé Escriou, I.T.B.  Ver 6.0   }

unit CtnCtrlsreg;

interface

uses
   Windows,Classes;

procedure Register;


implementation

uses
   DesignIntf,DesignEditors,
   DB,DbGridPlus,DictiosCtrls,CtnDBTools,CtnDbCtrls,
{$if compilerversion > 30}
//   QRDBDicText,
{$else}
   QRDBDicText,
{$ifend}
   DbGridsVert,DBGridVertPlus,
   CtnDBRadioGroup,DBDateTime,HeCtn;


type
  TCtnDatasourceProperty = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

type
  TCtnDatafieldProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

(*
  TDBJPEGScaleDatafieldProperty = class(TCtnDatafieldProperty)
  public
    procedure GetValues(Proc: TGetStrProc); override;
  end;
*)

function TCtnDatasourceProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnDatasourceProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TComponent;

begin
  try
    for I := 0 to Designer.root.ComponentCount - 1 do
    begin
      C := Designer.root.Components [i];
      if C is TDatasource then
         if IsDatasetCtnDataset (TDatasource (C)) then
         Proc(C.Name);
    end;
  finally
  end;
end;

function TCtnDatafieldProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnDatafieldProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TPersistent;
  L : TStringList;
  SetTmp : TDataset;
  ds : TDatasource;

begin
  L := TStringList.Create;
  try
    C := GetComponent (0);
    if C is DbGridsVert.TColumn then
       with DbGridsVert.TColumn (C) do
       begin
         if Assigned (Grid) then
            begin
              ds := TDBGridVert (Grid).Datasource;
              if Assigned (ds) then
                 Settmp := Ds.Dataset;
              if Assigned (SetTmp) then
               begin
                 SetTmp.GetFieldNames (L);
                 for I := 0 to L.Count - 1 do
                   Proc(L[i]);
               end;
            end;
       end;
  finally
    L.Free;
  end;
end;
(*
procedure TDBJPEGScaleDatafieldProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TPersistent;
  L : TStringList;
  SetTmp : TDataset;
  ds : TDatasource;

begin
  L := TStringList.Create;
  try
    C := GetComponent (0);
    if C is TDBJPEGImage then
       with TDBJPEGImage (C) do
       begin
         ds := Datasource;
         if Assigned (ds) then
            Settmp := Ds.Dataset;
         if Assigned (SetTmp) then
            begin
              SetTmp.GetFieldNames (L);
              for I := 0 to L.Count - 1 do
                Proc(L[i]);
            end;
       end;
  finally
    L.Free;
  end;
end;
*)
type
  TCtnChildComboBoxProperty = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TCtnChildComboBoxProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnChildComboBoxProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TComponent;
  S : TPersistent;

begin
  try
    S := GetComponent (0);
    for I := 0 to Designer.Root.ComponentCount - 1 do
    begin
      C := Designer.Root.Components [i];
      if C is TCustomDicComboBox then
         if C <> S then
            Proc(C.Name);
    end;
  finally
  end;
end;

type
  TCtnChildListBoxProperty = class(TComponentProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TCtnChildListBoxProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnChildListBoxProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TComponent;
  S : TPersistent;

begin
  try
    S := GetComponent (0);
    for I := 0 to Designer.Root.ComponentCount - 1 do
    begin
      C := Designer.Root.Components [i];
      if C is TCustomDicListBox then
         if C <> S then
            Proc(C.Name);
    end;
  finally
  end;
end;

procedure Register;
begin
 {Objets Containers}
{$ifdef ver185}
  RegisterComponents ('ContrôleHE',[TDicListBox,TDicComboBox,TLookup,TQRDBDicText,TRXDBCalcEdit]);
{$else}
  RegisterComponents ('ContrôleHE',[TDicListBox,TDicComboBox,TLookup,TRXDBCalcEdit]);
{$endif}
  RegisterComponents ('ContrôleHE',[TDBDicListBox,TDBDicComboBox,TDBControlGrid,
                     TDBCtnRadioGroup,TDBCtnBooleanRadioGroup,TDBLookup,TDBDateTimePicker,TDBBoolComboBox{TDBCtnLookupComboBox}]);
  RegisterComponents ('ContrôleHE',[TDicCheckListBox]);
  RegisterComponents('ContrôleHE', [{TQRDBDicText,}TDBGridVert,TDBControlGridVert]);
(*
  RegisterComponents('ContrôleHE', [TCtnView,TCtnExec]);
  RegisterPropertyEditor(TypeInfo(TDatasource),TCtnView,
                         'Datasource',TCtnDatasourceProperty);
*)
  RegisterPropertyEditor(TypeInfo(string),DbGridsVert.TColumn,
                         'FieldName',TCtnDatafieldProperty);
  RegisterPropertyEditor(TypeInfo(TCustomDicComboBox),TCustomDicComboBox,
                         'ChildComboBox',TCtnChildComboBoxProperty);
  RegisterPropertyEditor(TypeInfo(TCustomDicListBox),TCustomDicListBox,
                         'ChildListBox',TCtnChildListBoxProperty);
(*
  RegisterComponents('ContrôleBD',[TDBJPEGImage]);
  RegisterPropertyEditor(TypeInfo(string),TDBJPEGImage,
                         'ScaleFieldName',TDBJPEGScaleDatafieldProperty);
  RegisterPropertyEditor(TypeInfo(string),TDBJPEGImage,
                         'FormatFieldName',TDBJPEGScaleDatafieldProperty);
*)
end;


end.
